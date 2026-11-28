package org.matrix.vector.daemon.utils

import android.os.ParcelFileDescriptor

/**
 * Dex string-table obfuscation, done natively on a shared memory region.
 *
 * `android.os.SharedMemory` is API 27 and the `ASharedMemory_*` helpers are API 26, neither
 * reachable on Android 7.1. The native side therefore hands back a raw descriptor — a memfd where
 * the kernel has one, an ashmem region otherwise — and this class wraps it in the plain
 * [ParcelFileDescriptor] that binder has carried since API 12.
 */
object ObfuscationManager {
  /**
   * Obfuscates the dex held in [fd], which is [size] bytes long. Answers `[newFd, newSize]`, or
   * null on failure. The input descriptor stays owned by the caller.
   */
  @JvmStatic external fun obfuscateDex(fd: Int, size: Long): LongArray?

  /** Creates a zero-filled shared region of [size] bytes and returns its descriptor, or -1. */
  @JvmStatic external fun createSharedMemory(name: String, size: Long): Int

  @JvmStatic external fun getSignatures(): Map<String, String>

  /** Allocates a writable memory file, transferred to whoever receives the returned PFD. */
  @JvmStatic
  fun allocate(name: String, size: Long): ParcelFileDescriptor {
    val fd = createSharedMemory(name, size)
    if (fd < 0) throw OutOfMemoryError("Cannot allocate $size bytes for $name")
    return ParcelFileDescriptor.adoptFd(fd)
  }
}
