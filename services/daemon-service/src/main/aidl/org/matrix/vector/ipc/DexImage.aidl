package org.matrix.vector.ipc;

import android.os.ParcelFileDescriptor;

/**
 * One module dex, held in a memory file the daemon filled and the receiving process maps
 * read-only.
 *
 * <p>Stands in for {@code android.os.SharedMemory}, which does not exist before API 26/27. The
 * fd is an ashmem or memfd region created by the daemon's native side, so mapping it costs one
 * mmap on either end and the pages are shared rather than copied across the binder boundary.
 * {@code size} is carried explicitly because a memory fd's stat size is not reliably reported on
 * pre-8.0 kernels.</p>
 */
parcelable DexImage {
    /** Read-write while being filled, read-only by the time it reaches a process. */
    ParcelFileDescriptor fd;

    /** Length of the mapping in bytes. */
    long size;
}
