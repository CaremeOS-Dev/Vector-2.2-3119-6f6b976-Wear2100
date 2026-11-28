package org.matrix.vector.daemon

import android.util.Log
import java.io.File

/**
 * Counts daemon starts that never reached a healthy run, so that a crash during boot costs one
 * reboot instead of a loop.
 *
 * The daemon is started by `service.sh` rather than by init, so nothing restarts it and nothing
 * notices it is gone: what a reader sees instead is `system_server` waiting out its ten seconds for
 * a rendezvous that will never answer, and a device that has not finished booting. A crash there is
 * indistinguishable from a hang, and the only way back is recovery.
 *
 * What is counted is boots, not crashes: a start is healthy once `sys.boot_completed` is set while
 * the daemon is still alive, because that property means system_server finished and the framework
 * came up. Wall-clock health was the v7 mistake - 90 seconds for a normal start and ten minutes in
 * safe mode - so a tester rebooting between runs drove the counter to "give up" without a single
 * crash, and the module then stayed inert on every boot with no way back except adb.
 *
 * The count alternates rather than climbing: past [SAFE_MODE_AT] one boot is spent with
 * system_server left alone, and the counter is cleared when that boot is seen to complete, so the
 * next boot tries again. A device that cannot take the injection is therefore always one reboot
 * away from booting, and never needs a computer to recover.
 *
 * Deleting the files is the reset: `/data/adb/lspd/run/attempts` and `/data/system/vector_safe_mode`.
 */
object BootGuard {
  private const val TAG = "VectorBootGuard"

  /** Reaching this many starts without a healthy run costs one boot with system_server untouched. */
  private const val SAFE_MODE_AT = 2

  /** How long after `sys.boot_completed` a start has to stay up before it counts as healthy. */
  private const val SETTLE_AFTER_BOOT_MS = 20_000L

  /** How long to wait for `sys.boot_completed` before calling the boot a failure and counting. */
  private const val BOOT_COMPLETED_TIMEOUT_MS = 420_000L

  private val file = File("/data/adb/lspd/run/attempts")

  /**
   * Identifies the current boot, so that a second daemon in the same boot is not counted.
   *
   * Two things start this daemon: Magisk's late_start service phase, and the Zygisk injector,
   * which runs a module's service.sh itself as soon as it re-arms. Both now succeed, because
   * `service.sh` is executable, so the second one is a normal event and not a crash loop. Making
   * the counter idempotent per boot is what keeps the difference visible: without it the very
   * first boot of a healthy install reaches [SAFE_MODE_AT] on its own and Vector opts out of
   * system_server, which reads exactly like a broken build.
   */
  private val bootIdFile = File("/data/adb/lspd/run/boot_id")

  /**
   * Read by the Zygisk module before it touches system_server.
   *
   * Keeping the log reader off is not enough when system_server is the one dying: the module asks
   * the daemon for the framework dex, a daemon that cannot answer leaves system_server without one,
   * and a half-injected system_server is a boot loop. The marker makes the module stand down for
   * that boot instead, so the device comes up with Vector inert.
   *
   * `/data/system` rather than `/data/adb/lspd`: the module runs as system_server, uid 1000, and
   * `/data/adb/lspd` is 0700 root, so a marker in there would be unreadable exactly when it matters.
   */
  private val marker = File("/data/system/vector_safe_mode")

  /** Same fact, in the daemon's own tree, where a human or a script would look for it. */
  private val markerCopy = File("/data/adb/lspd/run/safe_mode")

  /** Set once at startup; read by the callers that own the optional parts. */
  @Volatile var safeMode = false
    private set

  var attempts = 0
    private set

  /**
   * Records this start and says whether it should go ahead.
   *
   * Must run after [FileSystem.tryLock], so that the count tracks boots rather than the several
   * daemons a `service.sh` replay can start in one, and before anything that has ever crashed.
   *
   * @return false only when the previous boot already stood down, in which case this boot runs
   *   with the optional halves dark but the daemon itself up: the counter is cleared as soon as
   *   `sys.boot_completed` is seen, so a full start is one reboot away and no state has to be
   *   reset by hand.
   */
  fun begin(): Boolean {
    val thisBoot = currentBootId()
    val counted = thisBoot.isNotEmpty() && thisBoot == readRecordedBootId()
    // Written by the daemon that stood down in the *previous* boot. Its presence means that boot
    // was spent with Vector inert: the counter has done its job, and this boot is the retry.
    val stoodDownLastBoot = !counted && marker.exists()

    if (counted) {
      // A second daemon in the same boot. Whatever the count says stays: this start proves
      // nothing about whether the previous one survived.
      attempts = read().coerceAtLeast(1)
      safeMode = attempts >= SAFE_MODE_AT
      Log.i(TAG, "daemon start in the same boot as the last one, counter stays at $attempts")
    } else if (stoodDownLastBoot) {
      attempts = 1
      write(attempts)
      runCatching {
        bootIdFile.parentFile?.mkdirs()
        bootIdFile.writeText(thisBoot)
      }
      safeMode = false
      clearMarker()
      Log.i(
          TAG,
          "the last boot ran with system_server untouched; counter reset to 1 and this is a full " +
              "start")
    } else {
      attempts = read() + 1
      write(attempts)
      runCatching {
        bootIdFile.parentFile?.mkdirs()
        bootIdFile.writeText(thisBoot)
      }
      safeMode = attempts >= SAFE_MODE_AT
      Log.i(TAG, "daemon start #$attempts, safe mode=$safeMode")
    }

    if (safeMode) {
      // Before anything else this boot: system_server is forked within a second of here, and if it
      // is allowed to ask a half-broken daemon for the framework dex it will take the boot with it.
      writeMarker()
      Log.w(
          TAG,
          "safe mode: system_server is left alone for this boot so the device comes up. The " +
              "counter is cleared when this boot completes, so the next boot tries again.")
    } else {
      clearMarker()
    }

    // Healthy means "the boot finished with this daemon alive", which is the only signal that
    // separates a working injection from one that takes system_server with it.
    Thread({ awaitHealthyBoot() }, "vector-boot-guard").apply { isDaemon = true }.start()

    return true
  }

  /**
   * Waits for `sys.boot_completed`, then for the process to still be alive [SETTLE_AFTER_BOOT_MS]
   * later, and only then clears the counter.
   *
   * A daemon that dies during the risky part never reaches the end of this, which is what leaves
   * the count where it is and the next boot one step closer to standing down.
   */
  private fun awaitHealthyBoot() {
    val deadline = System.currentTimeMillis() + BOOT_COMPLETED_TIMEOUT_MS
    while (System.currentTimeMillis() < deadline) {
      if (bootCompleted()) {
        Thread.sleep(SETTLE_AFTER_BOOT_MS)
        write(0)
        clearMarker()
        Log.i(
            TAG,
            "boot completed with the daemon up for another ${SETTLE_AFTER_BOOT_MS / 1000}s; the " +
                "crash counter is cleared")
        return
      }
      Thread.sleep(2_000)
    }
    Log.w(
        TAG,
        "sys.boot_completed never arrived within ${BOOT_COMPLETED_TIMEOUT_MS / 1000}s; leaving the " +
            "counter at $attempts so the next boot stands down")
  }

  /**
   * `android.os.SystemProperties.get` rather than `getprop`: this runs in a process that already
   * has the framework on its class path, and a fork per poll would be the daemon's loudest
   * behaviour on a device with one core.
   */
  private fun bootCompleted(): Boolean =
      runCatching {
            val properties = Class.forName("android.os.SystemProperties")
            val get = properties.getMethod("get", String::class.java, String::class.java)
            (get.invoke(null, "sys.boot_completed", "") as String).trim() == "1"
          }
          .getOrDefault(false)

  private fun read(): Int =
      runCatching { file.readText().trim().toInt() }.getOrDefault(0).coerceIn(0, 100)

  private fun currentBootId(): String =
      runCatching { File("/proc/sys/kernel/random/boot_id").readText().trim() }.getOrDefault("")

  private fun readRecordedBootId(): String =
      runCatching { bootIdFile.readText().trim() }.getOrDefault("")

  private fun writeMarker() {
    runCatching {
          marker.parentFile?.mkdirs()
          marker.writeText(
              "system_server left alone after $attempts starts without a completed boot\n")
          // 0644: the reader is uid 1000, the writer is root, and nothing here is a secret.
          android.system.Os.chmod(marker.path, "644".toInt(8))
        }
        .onFailure { Log.w(TAG, "cannot write the safe mode marker ${marker.path}", it) }
    runCatching {
          markerCopy.parentFile?.mkdirs()
          markerCopy.writeText("$attempts\n")
        }
        .onFailure { Log.w(TAG, "cannot write ${markerCopy.path}", it) }
  }

  private fun clearMarker() {
    runCatching { marker.delete() }
    runCatching { markerCopy.delete() }
  }

  private fun write(value: Int) {
    runCatching {
          file.parentFile?.mkdirs()
          file.writeText("$value\n")
        }
        .onFailure { Log.w(TAG, "cannot record the boot counter in ${file.path}", it) }
  }
}
