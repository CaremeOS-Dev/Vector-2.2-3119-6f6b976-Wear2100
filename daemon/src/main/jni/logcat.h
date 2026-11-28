#pragma once

#include <android/log.h>
#include <stdint.h>
#include <sys/types.h>

#define NS_PER_SEC 1000000000L
#define MS_PER_NSEC 1000000
#define LOGGER_ENTRY_MAX_LEN (5 * 1024)

// Size of a version 1 logger_entry header. Versions 2 and later carry their own size in
// `hdr_size`; a version 1 entry has nothing but two bytes of padding there, so a zero is read as
// "this payload sits behind the oldest header".
#define LOGGER_ENTRY_V1_LEN 20

// Largest header this reader will accept. Anything above it is a corrupt length, not a real
// version, and is dropped rather than followed off the end of the buffer.
#define LOGGER_ENTRY_MAX_HDR 64

#ifdef __cplusplus
extern "C" {
#endif

// Filled in by Logcat::ParseEntry. Laid out to match the AndroidLogEntry that log/log_read.h
// declares from Android 8 onwards: on 7.1 that struct is not in the NDK's headers at all, which is
// why it is declared here instead of included.
typedef struct AndroidLogEntry_t {
    time_t tv_sec;
    long tv_nsec;
    android_LogPriority priority;
    int32_t uid;
    int32_t pid;
    int32_t tid;
    const char *tag;
    size_t tagLen;
    size_t messageLen;
    const char *message;
} AndroidLogEntry;

// The v4 header, which is what logd hands a reader since Android 10. Declared here rather than
// included because the reader only relies on the offsets every version shares (len/pid/tid/sec/
// nsec), plus the two v4 appends (lid/uid), and it reads them by offset rather than by field.
struct logger_entry {
    uint16_t len;      /* length of the payload */
    uint16_t hdr_size; /* sizeof(this header) for v2+; 0 for v1 */
    int32_t pid;       /* generating process's pid */
    uint32_t tid;      /* generating process's tid */
    uint32_t sec;      /* seconds since Epoch */
    uint32_t nsec;     /* nanoseconds */
    uint32_t lid;      /* log id of the payload, bottom 4 bits currently */
    uint32_t uid;      /* generating process's uid */
};

struct log_msg {
    union alignas(4) {
        unsigned char buf[LOGGER_ENTRY_MAX_LEN + 1];
        struct logger_entry entry;
    };
#ifdef __cplusplus
    log_id_t id() { return static_cast<log_id_t>(entry.lid & 0xf); }
#endif
};

struct logger;
struct logger_list;

// liblog is reached through dlsym, never through these names, so that a release missing one of them
// costs the log files rather than the process. See the note above LibLogApi in logcat.cpp for the
// 7.1 bug this exists to avoid.
#ifdef __cplusplus
}  // extern "C"
#endif
