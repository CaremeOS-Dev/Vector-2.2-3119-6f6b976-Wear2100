#include "logcat.h"

#include <utils/jni_helper.hpp>

#include "logging.h"

#include <android/log.h>
#include <dlfcn.h>
#include <jni.h>
#include <sys/system_properties.h>
#include <sys/uio.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <cstring>
#include <string>
#include <string_view>
#include <thread>

using namespace std::string_view_literals;
using namespace std::chrono_literals;

// Log rotation thresholds
constexpr size_t kMaxLogSize = 4 * 1024 * 1024;  // 4MB per part
constexpr long kLogBufferSize = 128 * 1024;      // Internal logd buffer size (128KB)

namespace {
// Standard Logcat priority characters
constexpr std::array<char, ANDROID_LOG_SILENT + 1> kLogChar = {
    /*ANDROID_LOG_UNKNOWN*/ '?',
    /*ANDROID_LOG_DEFAULT*/ '?',
    /*ANDROID_LOG_VERBOSE*/ 'V',
    /*ANDROID_LOG_DEBUG*/ 'D',
    /*ANDROID_LOG_INFO*/ 'I',
    /*ANDROID_LOG_WARN*/ 'W',
    /*ANDROID_LOG_ERROR*/ 'E',
    /*ANDROID_LOG_FATAL*/ 'F',
    /*ANDROID_LOG_SILENT*/ 'S',
};

// Module tags are sorted for O(log N) binary search.
// These always route to the 'modules' (Xposed) log stream.
constexpr auto kModuleTags = std::array{"VectorContext"sv, "VectorLegacyBridge"sv,
                                        "VectorModuleManager"sv, "XSharedPreferences"sv};

// These route to the 'verbose' stream only.
constexpr auto kExactTags = std::array{"APatchD"sv, "Dobby"sv,  "KernelSU"sv, "LSPlant"sv,
                                       "LSPlt"sv,   "Magisk"sv, "SELinux"sv,  "TEESimulator"sv};

// Partial matches for dynamic components like Zygisk modules or Vector/LSPosed components.
constexpr auto kPrefixTags = std::array{"LSPosed"sv, "Vector"sv, "dex2oat"sv, "zygisk"sv};

// RAII Wrapper for File Descriptors to ensure files are closed during JNI rotation.
struct UniqueFd {
    int fd = -1;
    ~UniqueFd() {
        if (fd >= 0) close(fd);
    }
    void reset(int n) {
        if (fd >= 0) close(fd);
        fd = n;
    }
    operator int() const { return fd; }
};

// ---------------------------------------------------------------------------------------------
// liblog, reached through dlsym.
//
// Android 7.1's liblog exports android_logger_list_alloc/open/read and the size pair, but not
// android_log_processLogBuffer, which only arrived with Android 8's reader API. A reader that calls
// it by name is linked against a symbol the device does not have: this library is built with
// undefined symbols allowed, so dlopen succeeds and the first call leaves through a slot that was
// never filled. On 7.1.1 that is
//   F libc: Fatal signal 11 (SIGSEGV), code 1, fault addr 0x48bb95f1 in tid 2007 (DefaultDispatch)
// a second and a half into every boot, before the first log line had been written, and system_server
// then waited forever on a binder this process had just taken with it.
//
// Resolving by name, and parsing entries here rather than in liblog, means a release missing any of
// these costs the log files and one line saying which, instead of the daemon.
// ---------------------------------------------------------------------------------------------
struct LibLogApi {
    void *handle = nullptr;
    struct logger_list *(*list_alloc)(int, unsigned int, pid_t) = nullptr;
    void (*list_free)(struct logger_list *) = nullptr;
    struct logger *(*open)(struct logger_list *, log_id_t) = nullptr;
    int (*list_read)(struct logger_list *, struct log_msg *) = nullptr;
    long (*get_size)(struct logger *) = nullptr;
    int (*set_size)(struct logger *, unsigned long) = nullptr;

    bool complete() const {
        return list_alloc != nullptr && list_free != nullptr && open != nullptr &&
               list_read != nullptr && get_size != nullptr && set_size != nullptr;
    }
};

const LibLogApi &liblog() {
    static const LibLogApi api = [] {
        LibLogApi result;
        // Already mapped as a DT_NEEDED of this library; this takes a second reference so dlsym has
        // a handle to search. RTLD_LOCAL keeps anything new out of the global scope.
        result.handle = dlopen("liblog.so", RTLD_NOW | RTLD_LOCAL);
        if (!result.handle) {
            LOGE("liblog.so will not open (%s); native logcat disabled", dlerror());
            return result;
        }
        struct Symbol {
            const char *name;
            void **slot;
        };
        const Symbol symbols[] = {
            {"android_logger_list_alloc", reinterpret_cast<void **>(&result.list_alloc)},
            {"android_logger_list_free", reinterpret_cast<void **>(&result.list_free)},
            {"android_logger_open", reinterpret_cast<void **>(&result.open)},
            {"android_logger_list_read", reinterpret_cast<void **>(&result.list_read)},
            {"android_logger_get_log_size", reinterpret_cast<void **>(&result.get_size)},
            {"android_logger_set_log_size", reinterpret_cast<void **>(&result.set_size)},
        };
        for (const auto &symbol : symbols) {
            *symbol.slot = dlsym(result.handle, symbol.name);
            if (!*symbol.slot) LOGE("liblog has no %s on this release", symbol.name);
        }
        // Reported, not required: entries are parsed here either way. An 8.0+ release offers this
        // and a 7.x one does not, and neither changes what this reader does with an entry.
        LOGI("liblog reader ready, android_log_processLogBuffer %s",
             dlsym(result.handle, "android_log_processLogBuffer") ? "present" : "absent");
        return result;
    }();
    return api;
}
}  // namespace

class Logcat {
public:
    Logcat(JNIEnv *env, jobject thiz, jmethodID method)
        : env_(env), thiz_(thiz), refresh_fd_method_(method) {}

    // Returns only when liblog on this release cannot be used at all; otherwise it loops until the
    // process dies, which is what the Kotlin side expects of a blocking read.
    void Run();

private:
    void RefreshFd(bool is_verbose);
    size_t FastWrite(const AndroidLogEntry &entry, int fd);
    void LogRaw(std::string_view str);
    void OnCrash(int err);
    void ProcessBuffer(struct log_msg *buf);
    static bool ParseEntry(const struct log_msg *buf, AndroidLogEntry *entry);

    JNIEnv *env_;
    jobject thiz_;
    jmethodID refresh_fd_method_;

    UniqueFd modules_fd_{};
    size_t modules_written_ = 0;
    size_t modules_part_ = 0;

    UniqueFd verbose_fd_{};
    size_t verbose_written_ = 0;
    size_t verbose_part_ = 0;

    pid_t my_pid_ = getpid();
    bool verbose_enabled_ = true;
    bool parsed_anything_ = false;
};

// Turns one log_msg into the fields the formatter wants.
//
// This is what android_log_processLogBuffer does from Android 8 onwards, reproduced here because
// 7.1 has no such function. The layout is version dependent in exactly one place: the header in
// front of the payload. v1 is a fixed 20 bytes with no size field of its own, v2/v3/v4 state their
// size, so the payload starts after that many bytes, or after the v1 header when the field is zero.
bool Logcat::ParseEntry(const struct log_msg *buf, AndroidLogEntry *entry) {
    const uint16_t hdr = buf->entry.hdr_size;
    size_t hdr_len;
    if (hdr == 0) {
        hdr_len = LOGGER_ENTRY_V1_LEN;
    } else if (hdr >= LOGGER_ENTRY_V1_LEN && hdr <= LOGGER_ENTRY_MAX_HDR) {
        hdr_len = hdr;
    } else {
        return false;  // neither a v1 header nor a plausible size: corrupt, drop it
    }

    const size_t payload = buf->entry.len;
    if (payload < 2 || payload > sizeof(buf->buf) - hdr_len) return false;

    const auto *msg = reinterpret_cast<const char *>(buf->buf) + hdr_len;
    // payload = priority byte, tag + NUL, message
    const size_t tag_max = payload - 1;  // everything the tag could occupy
    const size_t tag_len = strnlen(msg + 1, tag_max);
    // A payload with no NUL in it is corrupt, and following strlen past the end of the buffer is
    // how a log reader turns one bad entry into a crash.
    if (tag_len >= tag_max) return false;
    const size_t message_len = tag_max - (tag_len + 1);

    entry->tv_sec = buf->entry.sec;
    entry->tv_nsec = buf->entry.nsec;
    entry->priority = static_cast<android_LogPriority>(static_cast<unsigned char>(msg[0]));
    // v4 appends the effective uid after `lid`; v1-v3 have no uid to report.
    entry->uid = hdr >= sizeof(struct logger_entry) ? static_cast<int32_t>(buf->entry.uid) : 0;
    entry->pid = buf->entry.pid;
    entry->tid = static_cast<int32_t>(buf->entry.tid);
    entry->tag = msg + 1;
    entry->tagLen = tag_len + 1;  // includes the NUL, as liblog reports it
    entry->message = msg + 1 + tag_len + 1;
    entry->messageLen = message_len;
    return true;
}

// 'Scatter-Gather' I/O (writev)
size_t Logcat::FastWrite(const AndroidLogEntry &entry, int fd) {
    if (fd < 0) return 0;

    char time_buf[32], meta_buf[96];
    struct tm tm_info;
    time_t sec = entry.tv_sec;
    localtime_r(&sec, &tm_info);

    // Format fixed-width metadata
    size_t t_len = strftime(time_buf, sizeof(time_buf), "%Y-%m-%dT%H:%M:%S", &tm_info);
    // A priority outside the enum is a corrupt entry, not a reason to index past the table.
    const auto prio_index = (entry.priority >= 0 && entry.priority <= ANDROID_LOG_SILENT)
                                ? static_cast<size_t>(entry.priority)
                                : 0;
    int m_len = snprintf(meta_buf, sizeof(meta_buf), ".%03ld %8d:%6d:%6d %c/%-15.*s ] ",
                         entry.tv_nsec / 1000000, entry.uid, entry.pid, entry.tid,
                         kLogChar[prio_index], (int)entry.tagLen, entry.tag);

    // Ensure line has a trailing newline
    bool add_nl = (entry.messageLen == 0 || entry.message[entry.messageLen - 1] != '\n');
    struct iovec iov[5] = {{(void *)"[ ", 2},
                           {time_buf, t_len},
                           {meta_buf, (size_t)m_len},
                           {(void *)entry.message, entry.messageLen},
                           {(void *)"\n", add_nl ? 1U : 0U}};

    ssize_t n = writev(fd, iov, 5);
    // If write fails, return kMaxLogSize to force a rotation attempt.
    return (n <= 0) ? kMaxLogSize : static_cast<size_t>(n);
}

void Logcat::LogRaw(std::string_view str) {
    if (verbose_enabled_ && verbose_fd_ >= 0) write(verbose_fd_, str.data(), str.size());
    if (modules_fd_ >= 0) write(modules_fd_, str.data(), str.size());
}

// RefreshFd: Handshakes with the Kotlin layer to swap file descriptors.
void Logcat::RefreshFd(bool is_verbose) {
    char buf[64];
    auto &fd_obj = is_verbose ? verbose_fd_ : modules_fd_;
    auto &part = is_verbose ? verbose_part_ : modules_part_;

    if (fd_obj >= 0) {
        int len = snprintf(buf, sizeof(buf), "-----part %zu end----\n", part);
        write(fd_obj, buf, len);
    }

    // Call Kotlin refreshFd(boolean) to get a new detatched FD
    int new_fd = env_->CallIntMethod(thiz_, refresh_fd_method_, is_verbose ? JNI_TRUE : JNI_FALSE);
    fd_obj.reset(new_fd);  // UniqueFd handles closing the old FD
    part++;
    if (is_verbose)
        verbose_written_ = 0;
    else
        modules_written_ = 0;

    if (fd_obj >= 0) {
        int len = snprintf(buf, sizeof(buf), "----part %zu start----\n", part);
        write(fd_obj, buf, len);
    }
}

// OnCrash: Handles logd daemon resets.
void Logcat::OnCrash(int err) {
    static size_t crash_count = 0;
    static size_t restart_wait = 8;
    if (++crash_count >= restart_wait) {
        LogRaw("\nLogd crashed too many times, trying manually start...\n");
        __system_property_set("ctl.restart", "logd");
        if (restart_wait < 1024)
            restart_wait <<= 1;
        else
            crash_count = 0;
    } else {
        std::string err_msg =
            "\nLogd maybe crashed (err=" + std::string(strerror(err)) + "), retrying in 1s...\n";
        LogRaw(err_msg);
    }
    std::this_thread::sleep_for(1s);
}

void Logcat::ProcessBuffer(struct log_msg *buf) {
    AndroidLogEntry entry;
    if (!ParseEntry(buf, &entry)) return;
    if (!parsed_anything_) {
        // Proves on the very first line that the reader is alive on this release, and says which
        // header ABI logd here speaks, which is the one thing this parser has to get right.
        parsed_anything_ = true;
        LOGI("first entry read: pid=%d tid=%d hdr=%u len=%u tag=%.*s", entry.pid, entry.tid,
             buf->entry.hdr_size, buf->entry.len, (int)entry.tagLen, entry.tag);
    }

    // Zero-copy tag extraction (excluding null terminator)
    std::string_view tag(entry.tag, entry.tagLen > 0 ? entry.tagLen - 1 : 0);

    // Check if tag is in the Module list
    bool is_module = std::binary_search(kModuleTags.begin(), kModuleTags.end(), tag);
    if (is_module) {
        modules_written_ += FastWrite(entry, modules_fd_);
    }

    // Filtering logic for Verbose stream
    bool match_exact = std::binary_search(kExactTags.begin(), kExactTags.end(), tag);
    bool match_prefix = std::any_of(kPrefixTags.begin(), kPrefixTags.end(),
                                    [&](auto p) { return tag.starts_with(p); });
    // Anything at ERROR or above, whatever the tag. This is the line that makes a runtime abort
    // readable after the fact: ART reports a failed CHECK as `F/art  Check failed: ...`, then
    // calls abort() and takes system_server with it, so the only copy of the reason is the entry
    // logd received a moment earlier. Its tag is neither Vector's nor in the exact list, so
    // before this the reason was filtered out of the very file collected to explain the crash.
    if (verbose_enabled_ &&
        (entry.pid == my_pid_ || is_module || buf->id() == LOG_ID_CRASH ||
         entry.priority >= ANDROID_LOG_ERROR || match_exact || match_prefix)) {
        verbose_written_ += FastWrite(entry, verbose_fd_);
    }

    // Feedback Loop: The daemon listens to its own Logcat output for remote commands.
    if (entry.pid == my_pid_ && tag == "VectorLogcat"sv) {
        std::string_view msg(entry.message, entry.messageLen);
        if (msg == "!!start_verbose!!"sv) {
            verbose_enabled_ = true;
            verbose_written_ += FastWrite(entry, verbose_fd_);
        } else if (msg == "!!stop_verbose!!"sv) {
            verbose_enabled_ = false;
        } else if (msg == "!!refresh_modules!!"sv) {
            RefreshFd(false);
        } else if (msg == "!!refresh_verbose!!"sv) {
            RefreshFd(true);
        }
    }
}

void Logcat::Run() {
    const auto &log = liblog();
    if (!log.complete()) {
        // Nothing will be written either way; say why once rather than leave the module log blank
        // with no explanation in it.
        LOGE("liblog on this release cannot be used; the module logs stay empty");
        return;
    }

    size_t tail = 0;  // Start with no history
    RefreshFd(true);
    RefreshFd(false);

    while (true) {
        // tail=10 on reconnect ensures that if the logger crashes, we resume with the last 10 lines
        // of context to help debug the crash itself.
        auto *list = log.list_alloc(0, tail, 0);
        tail = 10;
        if (!list) {
            OnCrash(errno);
            continue;
        }

        for (log_id_t id : {LOG_ID_MAIN, LOG_ID_CRASH}) {
            auto *logger = log.open(list, id);
            if (logger && log.get_size(logger) < kLogBufferSize) {
                log.set_size(logger, kLogBufferSize);
            }
        }

        struct log_msg msg;
        // This blocks while waiting for new logs from the logd Unix Socket
        while (log.list_read(list, &msg) > 0) {
            ProcessBuffer(&msg);

            // Check for rotation triggers
            if (modules_written_ >= kMaxLogSize) [[unlikely]]
                RefreshFd(false);
            if (verbose_written_ >= kMaxLogSize) [[unlikely]]
                RefreshFd(true);
        }

        log.list_free(list);
        OnCrash(errno);
    }
}

extern "C" JNIEXPORT void JNICALL
Java_org_matrix_vector_daemon_env_LogcatMonitor_runLogcat(JNIEnv *env, jobject thiz) {
    auto clazz = lsplant::JNI_GetObjectClass(env, thiz);
    auto method = lsplant::JNI_GetMethodID(env, clazz, "refreshFd", "(Z)I");
    if (!method) {
        // The wrapper has already logged and cleared the NoSuchMethodError. Running with a null
        // method id would abort inside the first refresh instead of saying why.
        LOGE("LogcatMonitor.refreshFd is missing; not starting the log reader");
        return;
    }
    Logcat daemon(env, thiz, method);
    daemon.Run();
}
