package org.matrix.vector.daemon.utils

import android.content.pm.PackageManager
import android.content.pm.PackageParser
import android.content.pm.Signature
import android.os.Build
import java.io.File
import java.io.IOException

object InstallerVerifier {

  @Throws(IOException::class)
  fun verifyInstallerSignature(path: String) {
    // apksig is built against java.util.Base64 (API 26) and java.nio.file, so the class that
    // mentions those cannot be loaded on 7.1 at all. The platform's own parser answers the same
    // question - which certificate signed this APK - and has done since API 1.
    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
      verifyWithPlatformParser(path)
      return
    }

    val verifier =
        com.android.apksig.ApkVerifier.Builder(File(path))
            .setMinCheckedPlatformVersion(27)
            .build()

    try {
      val result = verifier.verify()
      if (!result.isVerified) {
        throw IOException("APK signature not verified")
      }

      val mainCert = result.signerCertificates[0]
      if (!mainCert.encoded.contentEquals(SignInfo.CERTIFICATE)) {
        val dname = mainCert.subjectX500Principal.name
        throw IOException("APK signature mismatch: $dname")
      }
    } catch (e: Exception) {
      throw IOException(e)
    }
  }

  /**
   * Reads the signing certificate the way PackageManager itself would.
   *
   * `PackageParser` is a hidden class, but it is the only in-process way to have an APK's
   * signatures checked without a Context, and it is what the daemon already uses to read a
   * module's ApplicationInfo. `mSignatures` is the field 7.x fills in; it was renamed and then
   * replaced by `mSigningDetails` in later releases, none of which reach here.
   */
  @Suppress("DEPRECATION")
  private fun verifyWithPlatformParser(path: String) {
    val parsed =
        try {
          PackageParser().parsePackage(File(path), PackageManager.GET_SIGNATURES, false)
        } catch (e: Exception) {
          throw IOException(e)
        }

    val signatures =
        runCatching {
              val field =
                  parsed.javaClass.getDeclaredField("mSignatures").apply { isAccessible = true }
              @Suppress("UNCHECKED_CAST")
              field.get(parsed) as? Array<Signature>
            }
            .getOrNull()

    val main = signatures?.firstOrNull() ?: throw IOException("APK carries no signature")
    if (!main.toByteArray().contentEquals(SignInfo.CERTIFICATE)) {
      throw IOException("APK signature mismatch for $path")
    }
  }
}
