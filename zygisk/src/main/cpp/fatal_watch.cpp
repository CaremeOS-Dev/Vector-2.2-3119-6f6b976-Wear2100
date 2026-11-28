#include "fatal_watch.h"

#include <android/log.h>
#include <fcntl.h>
#include <signal.h>
#include <sys/syscall.h>
#include <ucontext.h>
#include <unistd.h>

#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace vector::native::module {

namespace {

#if defined(__arm__)
#define VECTOR_CONTEXT_PC(uc) ((uc)->uc_mcontext.arm_pc)
#define VECTOR_CONTEXT_SP(uc) ((uc)->uc_mcontext.arm_sp)
#define VECTOR_CONTEXT_LR(uc) ((uc)->uc_mcontext.arm_lr)
#elif defined(__aarch64__)
#define VECTOR_CONTEXT_PC(uc) ((uc)->uc_mcontext.pc)
#define VECTOR_CONTEXT_SP(uc) ((uc)->uc_mcontext.sp)
#define VECTOR_CONTEXT_LR(uc) ((uc)->uc_mcontext.regs[30])
#else
#define VECTOR_CONTEXT_PC(uc) (0)
#define VECTOR_CONTEXT_SP(uc) (0)
#define VECTOR_CONTEXT_LR(uc) (0)
#endif

/** Executable mappings, read once so that the handler does no parsing of its own. */
constexpr int kMaxRanges = 48;
struct Range {
  uintptr_t start;
  uintptr_t end;
  char name[64];
};
Range g_ranges[kMaxRanges];
int g_range_count = 0;

/** What the runtime had installed for SIGABRT before this handler took it. */
struct sigaction g_previous = {};
bool g_has_previous = false;

/**
 * Paths worth resolving.
 *
 * The names here decide which frames the scan below is allowed to report, and getting that list
 * wrong is silent: the v8 build matched "libzygisk" but this module is mapped as
 * `/data/adb/modules/zygisk_vector/zygisk/armeabi-v7a.so`, so every frame of ours was thrown away
 * and the report consisted only of libc/libart addresses that happened to be lying further down
 * the stack. The aborting frame was never in the report at all. `zygisk`, `vector` and the bare
 * module names cover both this module and NeoZygisk's copy under /data/system/neozygisk.
 */
const char *const kInteresting[] = {
    "libart.so", "libc.so",   "libm.so",      "liblog.so", "libdl.so",  "zygisk",
    "vector",    "libdobby",  "libc++.so",    "linker",    "libnative", "libutils.so",
    "libbase.so", "libcutils.so", "libbinder.so", "libhwbinder.so", "libc++_shared.so",
};

bool MatchesInteresting(const char *path) {
  for (const char *needle : kInteresting) {
    if (strstr(path, needle) != nullptr) return true;
  }
  return false;
}

/** Parses a maps line: "start-end perms offset dev inode path". */
void AddRange(const char *line) {
  if (g_range_count >= kMaxRanges) return;
  auto *p = const_cast<char *>(line);
  char *end = nullptr;
  unsigned long long start = strtoull(p, &end, 16);
  if (end == p || *end != '-') return;
  p = end + 1;
  unsigned long long stop = strtoull(p, &end, 16);
  if (end == p) return;

  // Permissions must include execute: only an executable range can hold a return address.
  const char *cursor = end;
  while (*cursor == ' ') ++cursor;
  if (cursor[0] != 'r' || cursor[2] != 'x') return;

  // Skip offset, device and inode, then read whatever remains as the pathname.
  for (int field = 0; field < 3; ++field) {
    while (*cursor != ' ' && *cursor != '\0') ++cursor;
    while (*cursor == ' ') ++cursor;
  }
  if (*cursor == '\0') return;
  if (!MatchesInteresting(cursor)) return;

  Range &range = g_ranges[g_range_count++];
  range.start = static_cast<uintptr_t>(start);
  range.end = static_cast<uintptr_t>(stop);
  // The basename is what a log reader recognises; the directories are noise.
  const char *slash = strrchr(cursor, '/');
  const char *name = slash ? slash + 1 : cursor;
  size_t length = strlen(name);
  if (length > 0 && name[length - 1] == '\n') --length;
  if (length >= sizeof(range.name)) length = sizeof(range.name) - 1;
  memcpy(range.name, name, length);
  range.name[length] = '\0';
}

/** Resolves an address to "module+0xoffset", or to nothing. */
bool Resolve(uintptr_t address, const char **name, uintptr_t *offset) {
  for (int i = 0; i < g_range_count; ++i) {
    if (address >= g_ranges[i].start && address < g_ranges[i].end) {
      *name = g_ranges[i].name;
      *offset = address - g_ranges[i].start;
      return true;
    }
  }
  return false;
}

void Append(char *buffer, size_t capacity, size_t *used, const char *text) {
  if (*used >= capacity) return;
  const size_t length = strlen(text);
  const size_t room = capacity - *used - 1;
  const size_t take = length < room ? length : room;
  memcpy(buffer + *used, text, take);
  *used += take;
  buffer[*used] = '\0';
}

void AppendHex(char *buffer, size_t capacity, size_t *used, uintptr_t value) {
  char text[24];
  snprintf(text, sizeof(text), "0x%zx", static_cast<size_t>(value));
  Append(buffer, capacity, used, text);
}

void AppendWhere(char *buffer, size_t capacity, size_t *used, uintptr_t address) {
  const char *name = nullptr;
  uintptr_t offset = 0;
  if (Resolve(address, &name, &offset)) {
    char where[112];
    snprintf(where, sizeof(where), "%s+0x%zx", name, static_cast<size_t>(offset));
    Append(buffer, capacity, used, where);
  } else {
    AppendHex(buffer, capacity, used, address);
  }
}

void WriteFile(const char *text) {
  // /data/system because system_server may write there and cannot write /data/adb from its
  // SELinux domain. A failure is not worth reporting twice: the log line already exists.
  int fd = open("/data/system/vector_abort.txt", O_WRONLY | O_CREAT | O_APPEND | O_CLOEXEC, 0644);
  if (fd < 0) return;
  size_t length = strlen(text);
  ssize_t ignored = write(fd, text, length);
  (void)ignored;
  close(fd);
}

/**
 * Builds the report. Kept out of the signal handler's own body so that the handler stays a
 * sequence of calls to already-compiled code rather than a large stack frame of its own.
 */
void Report(int sig, siginfo_t *info, void *context) {
  char text[2600];
  size_t used = 0;
  text[0] = '\0';

  auto *uc = static_cast<ucontext_t *>(context);
  const auto pc = static_cast<uintptr_t>(VECTOR_CONTEXT_PC(uc));
  const auto sp = static_cast<uintptr_t>(VECTOR_CONTEXT_SP(uc));
  const auto lr = static_cast<uintptr_t>(VECTOR_CONTEXT_LR(uc));

  char head[160];
  snprintf(head, sizeof(head), "fatal signal %d tid=%d pc=", sig,
           static_cast<int>(syscall(__NR_gettid)));
  Append(text, sizeof(text), &used, head);
  AppendWhere(text, sizeof(text), &used, pc);
  Append(text, sizeof(text), &used, " lr=");
  AppendWhere(text, sizeof(text), &used, lr);
  if (info) {
    Append(text, sizeof(text), &used, " addr=");
    AppendHex(text, sizeof(text), &used, reinterpret_cast<uintptr_t>(info->si_addr));
  }
  Append(text, sizeof(text), &used, " sp=");
  AppendHex(text, sizeof(text), &used, sp);
  Append(text, sizeof(text), &used, "\n");

  // A crude backtrace: the interesting return addresses are somewhere above sp, so scan the first
  // few hundred words for values that land inside an executable range we recognised above. It is
  // not a walk - frames compiled without a frame pointer are invisible to one, which on ARM means
  // every optimised function - it is a filter over whatever the callers left behind. Order is
  // stack order, so the first hits are the innermost survivors.
  Append(text, sizeof(text), &used, "stack:");
  int found = 0;
  auto *words = reinterpret_cast<const uintptr_t *>(sp);
  for (int i = 0; i < 900 && found < 14; ++i) {
    const uintptr_t candidate = words[i];
    if (candidate < 0x1000) continue;
    const char *name = nullptr;
    uintptr_t offset = 0;
    if (!Resolve(candidate, &name, &offset)) continue;
    char where[112];
    snprintf(where, sizeof(where), " %s+0x%zx", name, static_cast<size_t>(offset));
    Append(text, sizeof(text), &used, where);
    ++found;
  }
  Append(text, sizeof(text), &used, "\n");

  __android_log_write(ANDROID_LOG_FATAL, "VectorAbort", text);
  WriteFile(text);
}

void Handler(int sig, siginfo_t *info, void *context) {
  Report(sig, info, context);

  // debuggerd's turn. v8 restored SIG_DFL, which terminates the process on the spot and gives
  // nothing back: no tombstone, no abort message, no unwound stack. Restoring what the linker had
  // installed instead - its debuggerd handler on every release - lets debuggerd write the
  // tombstone that carries ART's own "Abort message:" and a properly unwound backtrace, and the
  // process dies exactly as it would have without us.
  if (g_has_previous && g_previous.sa_handler != SIG_DFL && g_previous.sa_handler != SIG_IGN) {
    sigaction(sig, &g_previous, nullptr);
  } else {
    signal(sig, SIG_DFL);
  }
  raise(sig);

  // Only reached if the previous disposition happened to return, in which case there is nothing
  // sensible left to do but leave.
  _exit(128 + sig);
}

}  // namespace

void InstallAbortWatcher() {
  if (g_range_count != 0) return;  // once per process

  int fd = open("/proc/self/maps", O_RDONLY | O_CLOEXEC);
  if (fd >= 0) {
    char buffer[8192];
    ssize_t read_bytes;
    while ((read_bytes = read(fd, buffer, sizeof(buffer) - 1)) > 0) {
      buffer[read_bytes] = '\0';
      char *line = buffer;
      while (line && *line) {
        char *newline = strchr(line, '\n');
        if (newline) *newline = '\0';
        AddRange(line);
        line = newline ? newline + 1 : nullptr;
      }
    }
    close(fd);
  }

  struct sigaction action = {};
  action.sa_sigaction = Handler;
  action.sa_flags = SA_SIGINFO | SA_ONSTACK;
  sigemptyset(&action.sa_mask);
  g_has_previous = sigaction(SIGABRT, &action, &g_previous) == 0;
}

}  // namespace vector::native::module
