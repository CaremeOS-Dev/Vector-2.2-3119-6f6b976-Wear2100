package org.matrix.vector.daemon.compat

import java.io.File

/**
 * Android 7.1 stand-in for `java.nio.file.Path`.
 *
 * <p>The whole `java.nio.file` package landed in API 26 and has no desugared backport — it is
 * built on linux syscalls the platform only exposed from that release — so a build whose native
 * target is API 25 cannot reference it at all. Everything the daemon did with a `Path` is also
 * expressible with `java.io.File`; this alias plus the handful of extensions below keep the call
 * sites reading the same as they did.</p>
 *
 * <p>`Path.normalize()` is reimplemented rather than delegated to `File.canonicalFile`: the call
 * sites use it to collapse `..` in a path that may not exist yet, and `getCanonicalFile` resolves
 * symlinks — which is the opposite of what a containment check wants.</p>
 */
typealias Path = File

/** The `Paths.get` the daemon used, restricted to the string form it actually called. */
object Paths {
    @JvmStatic
    fun get(first: String, vararg more: String): File =
        more.fold(File(first)) { acc, part -> File(acc, part) }
}

/** Pure path normalisation: drops `.`, collapses `..`, leaves symlinks alone. */
fun File.normalize(): File {
    val absolute = isAbsolute
    val out = ArrayList<String>()
    for (part in path.split('/')) {
        when (part) {
            "", "." -> {}
            ".." ->
                if (out.isNotEmpty() && out.last() != "..") out.removeAt(out.size - 1)
                else if (!absolute) out.add("..")
            else -> out.add(part)
        }
    }
    val joined = out.joinToString("/")
    return File(if (absolute) "/$joined" else joined)
}

/** `Path.toFile()` for code that has not been rewritten to hold a File throughout. */
fun File.toFile(): File = this

/** `Path.resolve(Path)`, which kotlin.io only provides for a String argument. */
fun File.resolve(other: File): File = File(this, other.path)

/** `Path.resolveSibling`. */
fun File.resolveSibling(other: String): File = File(parentFile, other)

/**
 * A [DexImage] with both fields set.
 *
 * <p>The AIDL parcelable is generated as a bare class with public fields and no constructor taking
 * them, which is what keeps the generated file interchangeable with the framework's own; this is
 * the one-line builder the daemon uses instead.</p>
 */
fun newDexImage(fd: android.os.ParcelFileDescriptor, size: Long): org.matrix.vector.ipc.DexImage =
    org.matrix.vector.ipc.DexImage().also {
        it.fd = fd
        it.size = size
    }
