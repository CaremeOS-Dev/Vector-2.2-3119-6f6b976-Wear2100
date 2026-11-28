package org.matrix.vector.daemon.env

import android.annotation.SuppressLint
import android.os.Build
import android.os.ParcelFileDescriptor
import android.os.Process
import android.os.SELinux
import android.os.SystemProperties
import android.system.Os
import android.util.Log
import java.io.File
import java.io.FileDescriptor
import java.io.FileOutputStream
import java.util.zip.ZipFile
import kotlinx.coroutines.launch
import org.matrix.vector.daemon.compat.toFile
import org.matrix.vector.daemon.VectorDaemon
import org.matrix.vector.daemon.data.FileSystem

private const val TAG = "VectorLogcat"
private const val FD_MODE =
    ParcelFileDescriptor.MODE_WRITE_ONLY or
        ParcelFileDescriptor.MODE_CREATE or
        ParcelFileDescriptor.MODE_TRUNCATE or
        ParcelFileDescriptor.MODE_APPEND

object LogcatMonitor {
  private var modulesFd = -1
  private var verboseFd = -1
  @Volatile private var isRunning = false

  private external fun runLogcat()

  // Thread-safe LRU implementation for log files
  private class ThreadSafeLRU(private val maxEntries: Int = 10) {
    private val map = LinkedHashMap<File, Unit>(maxEntries, 1f, false)

    @Synchronized
    fun add(file: File) {
      map[file] = Unit
      if (map.size > maxEntries) {
        val eldest = map.keys.first()
        if (eldest.delete()) {
          map.remove(eldest)
        }
      }
    }
  }

  private val moduleLogs = ThreadSafeLRU()
  private val verboseLogs = ThreadSafeLRU()

  init {
    loadNativeLibrary()
    FileSystem.moveLogDir() // Defined in FileSystem

    // Meizu log_reject_level workaround
    if (SystemProperties.getInt("persist.sys.log_reject_level", 0) > 0) {
      SystemProperties.set("persist.sys.log_reject_level", "0")
    }

    dumpPropsAndDmesg()
  }

  /**
   * Loads libdaemon.so out of the daemon APK.
   *
   * The `zip!/lib/abi/lib.so` form is understood by the linker from Android 7.0 on, but only when
   * the archive was built with the library stored uncompressed and page-aligned. A ROM that
   * repacks the APK, or a platform where the path form is not accepted, leaves the daemon without
   * its native half - so the extract-and-load path is tried as well. The directory the APK sits
   * in is the module's own and is writable by the daemon.
   */
  @SuppressLint("UnsafeDynamicallyLoadedCode")
  private fun loadNativeLibrary() {
    val classPath = System.getProperty("java.class.path", "")
    val abi =
        if (Process.is64Bit()) Build.SUPPORTED_64_BIT_ABIS[0] else Build.SUPPORTED_32_BIT_ABIS[0]
    val soname = System.mapLibraryName("daemon")

    val direct = runCatching { System.load("$classPath!/lib/$abi/$soname") }
    if (direct.isSuccess) return

    runCatching {
          val apk = File(classPath)
          val target = File(apk.parentFile ?: File("/data/local/tmp"), soname)
          ZipFile(apk).use { zip ->
            val entry = zip.getEntry("lib/$abi/$soname")
                ?: throw IllegalStateException("$soname missing from $classPath")
            zip.getInputStream(entry).use { input ->
              FileOutputStream(target).use { output -> input.copyTo(output) }
            }
          }
          Os.chmod(target.absolutePath, "755".toInt(8))
          System.load(target.absolutePath)
        }
        .onFailure { Log.e(TAG, "Cannot load $soname from $classPath", it) }
  }

  private fun dumpPropsAndDmesg() {
    VectorDaemon.scope.launch {
      // Filter privacy props by temporarily assuming an untrusted context
      runCatching {
            SELinux.setFSCreateContext("u:object_r:app_data_file:s0")
            val proc =
                ProcessBuilder(
                        "sh",
                        "-c",
                        "echo -n u:r:untrusted_app:s0 > /proc/thread-self/attr/current; getprop")
                    .start()
            // ProcessBuilder#redirectOutput is API 26; draining stdout into the file does the same
            // thing on 7.1 and getprop returns promptly.
            proc.inputStream.use { input ->
              FileSystem.getPropsPath().outputStream().use { output -> input.copyTo(output) }
            }
          }
          .onFailure { Log.e(TAG, "getprop failed", it) }
          .also { SELinux.setFSCreateContext(null) }

      runCatching {
            val proc = ProcessBuilder("dmesg").start()
            proc.inputStream.use { input ->
              FileSystem.getKmsgPath().outputStream().use { output -> input.copyTo(output) }
            }
          }
          .onFailure { Log.e(TAG, "dmesg failed", it) }
    }
  }

  fun start() {
    if (isRunning) return
    isRunning = true
    VectorDaemon.scope.launch {
      runCatching {
            Log.i(TAG, "Logcat daemon starting")
            runLogcat() // Blocks until the native logcat process dies
            Log.i(TAG, "Logcat daemon stopped")
          }
          .onFailure { Log.e(TAG, "Logcat crashed", it) }
      isRunning = false
    }
  }

  fun getVerboseLog(): File? = fdToPath(verboseFd)?.toFile()

  fun getModulesLog(): File? = fdToPath(modulesFd)?.toFile()

  private fun fdToPath(fd: Int) = if (fd == -1) null else File("/proc/self/fd", fd.toString())

  /** Resurrects deleted log files from /proc/self/fd if an external process deletes them. */
  private fun checkFd(fd: Int) {
    if (fd == -1) return
    runCatching {
          val jfd = FileDescriptor()
          jfd.javaClass
              .getDeclaredMethod("setInt\$", Int::class.java)
              .apply { isAccessible = true }
              .invoke(jfd, fd)
          val stat = Os.fstat(jfd)

          // st_nlink == 0 means the file was deleted but the FD is still held open
          if (stat.st_nlink == 0L) {
            // Os.readlink is the java.nio-free equivalent of Files.readSymbolicLink; a deleted
            // target comes back as "/dir/name (deleted)", hence the strip below.
            val file = File(Os.readlink(fdToPath(fd)!!.path))
            val parent = file.parentFile ?: return@runCatching
            if (!parent.isDirectory) {
              if (FileSystem.chattr0(parent)) parent.delete()
            }
            val name = file.name
            val originName = name.substring(0, name.lastIndexOf(' '))
            file.copyTo(parent.resolve(originName), overwrite = true)
          }
        }
        .onFailure { Log.w(TAG, "checkFd failed for $fd", it) }
  }

  fun startVerbose() = Log.i(TAG, "!!start_verbose!!")

  fun stopVerbose() = Log.i(TAG, "!!stop_verbose!!")

  fun refresh(isVerboseLog: Boolean) {
    Log.i(TAG, if (isVerboseLog) "!!refresh_verbose!!" else "!!refresh_modules!!")
  }

  fun checkLogFile() {
    if (modulesFd == -1) refresh(false)
    if (verboseFd == -1) refresh(true)
  }

  @Suppress("unused") // Called via JNI
  private fun refreshFd(isVerboseLog: Boolean): Int {
    return runCatching {
          val logFile =
              if (isVerboseLog) {
                checkFd(verboseFd)
                val f = FileSystem.getNewVerboseLogPath()
                verboseLogs.add(f)
                f
              } else {
                checkFd(modulesFd)
                val f = FileSystem.getNewModulesLogPath()
                moduleLogs.add(f)
                f
              }

          Log.i(TAG, "New log file: $logFile")
          logFile.parentFile?.let { FileSystem.chattr0(it) }
          val fd = ParcelFileDescriptor.open(logFile, FD_MODE).detachFd()

          if (isVerboseLog) verboseFd = fd else modulesFd = fd
          fd
        }
        .onFailure {
          if (isVerboseLog) verboseFd = -1 else modulesFd = -1
          Log.w(TAG, "refreshFd failed", it)
        }
        .getOrDefault(-1)
  }
}
