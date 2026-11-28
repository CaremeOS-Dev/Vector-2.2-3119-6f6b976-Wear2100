#pragma once

// Stand-in for <android/sharedmem.h>, which gates every symbol behind API 26/27 and therefore
// cannot be linked against a build whose native target is API 25.
//
// Both backends below have existed on Android far longer than the libandroid wrapper: memfd_create
// since kernel 3.17 (shipped on most 7.x devices) and ashmem since forever. memfd is preferred
// because it survives the ashmem_device SELinux relabelling that began on 8.0, and because the
// receiving side only needs mmap; ashmem is the fallback for a 3.10 kernel.

#include <fcntl.h>
#include <linux/ioctl.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <unistd.h>

#include <cerrno>
#include <cstring>

#ifndef MFD_CLOEXEC
#define MFD_CLOEXEC 0x0001U
#endif

// Per-ABI syscall numbers; the libc wrapper is API 30, the syscall itself is much older.
#if defined(__aarch64__)
#define VECTOR_NR_memfd_create 279
#elif defined(__arm__)
#define VECTOR_NR_memfd_create 385
#elif defined(__x86_64__)
#define VECTOR_NR_memfd_create 319
#elif defined(__i386__)
#define VECTOR_NR_memfd_create 356
#else
#undef VECTOR_NR_memfd_create
#endif

#define VECTOR_ASHMEM_NAME_LEN 256
#define VECTOR_ASHMEM_IOC 0x77
#define VECTOR_ASHMEM_SET_NAME _IOW(VECTOR_ASHMEM_IOC, 1, char[VECTOR_ASHMEM_NAME_LEN])
#define VECTOR_ASHMEM_SET_SIZE _IOW(VECTOR_ASHMEM_IOC, 3, size_t)

static inline int vector_memfd_create(const char *name, unsigned int flags) {
#ifdef VECTOR_NR_memfd_create
    return static_cast<int>(syscall(VECTOR_NR_memfd_create, name, flags));
#else
    errno = ENOSYS;
    return -1;
#endif
}

static inline int vector_ashmem_create(const char *name, size_t size) {
    int fd = open("/dev/ashmem", O_RDWR | O_CLOEXEC);
    if (fd < 0) return -1;

    char buf[VECTOR_ASHMEM_NAME_LEN];
    memset(buf, 0, sizeof(buf));
    if (name != nullptr) strncpy(buf, name, sizeof(buf) - 1);

    if (ioctl(fd, VECTOR_ASHMEM_SET_NAME, buf) != 0) {
        close(fd);
        return -1;
    }
    if (ioctl(fd, VECTOR_ASHMEM_SET_SIZE, size) != 0) {
        close(fd);
        return -1;
    }
    return fd;
}

// Mirrors ASharedMemory_create: a zeroed region of `size` bytes whose fd can be handed straight to
// another process.
static inline int vector_sharedmem_create(const char *name, size_t size) {
    int fd = vector_memfd_create(name, MFD_CLOEXEC);
    if (fd >= 0) {
        if (ftruncate(fd, static_cast<off_t>(size)) == 0) return fd;
        close(fd);
    }
    return vector_ashmem_create(name, size);
}

// Mirrors ASharedMemory_getSize. Falls back to the ashmem size ioctl when fstat reports nothing,
// which is what an ashmem fd does on 7.x.
static inline size_t vector_sharedmem_get_size(int fd) {
    struct stat st {};
    if (fstat(fd, &st) == 0 && st.st_size > 0) return static_cast<size_t>(st.st_size);

#define VECTOR_ASHMEM_GET_SIZE _IO(VECTOR_ASHMEM_IOC, 4)
    int size = ioctl(fd, VECTOR_ASHMEM_GET_SIZE, 0);
    if (size > 0) return static_cast<size_t>(size);
    return 0;
}
