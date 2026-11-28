package org.matrix.vector.daemon.utils

import android.content.ContentResolver
import android.content.ContextWrapper
import android.content.pm.ApplicationInfo
import android.content.res.Resources
import android.database.DatabaseErrorHandler
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteDatabase.CursorFactory
import android.os.Build
import hidden.HiddenApiBridge
import java.io.File
import org.matrix.vector.daemon.data.FileSystem
import org.matrix.vector.daemon.system.packageManager as sysPackageManager

/** A stub context used by the daemon to initilize database, forge intents and notifications. */
class FakeContext(private val fakePackageName: String = "android") : ContextWrapper(null) {

  companion object {
    @Volatile var nullProvider = false
    private var systemAppInfo: ApplicationInfo? = null
    private var fakeTheme: Resources.Theme? = null
  }

  override fun getPackageName(): String = fakePackageName

  override fun getOpPackageName(): String = "android"

  fun getUserId(): Int {
    return 0
  }

  fun getUser(): android.os.UserHandle {
    return HiddenApiBridge.UserHandle(0)
  }

  override fun getApplicationInfo(): ApplicationInfo {
    if (systemAppInfo == null) {
      systemAppInfo =
          runCatching {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                  sysPackageManager?.getApplicationInfo("android", 0L, 0)
                } else {
                  sysPackageManager?.getApplicationInfo("android", 0, 0)
                }
              }
              .getOrNull()
    }
    return systemAppInfo ?: ApplicationInfo()
  }

  override fun getContentResolver(): ContentResolver? {
    return if (nullProvider) null else object : ContentResolver(this) {}
  }

  override fun getTheme(): Resources.Theme {
    if (fakeTheme == null) fakeTheme = resources.newTheme()
    return fakeTheme!!
  }

  override fun getResources(): Resources = FileSystem.resources

  // Required for Android 12+
  override fun getAttributionTag(): String? = null

  override fun getDatabasePath(name: String): File {
    return java.io.File(name) // We pass absolute paths, so just return it directly
  }

  override fun openOrCreateDatabase(
      name: String,
      mode: Int,
      factory: CursorFactory?
  ): SQLiteDatabase {
    return SQLiteDatabase.openOrCreateDatabase(getDatabasePath(name), factory)
  }

  @Suppress("UNUSED_PARAMETER")
  override fun openOrCreateDatabase(
      name: String,
      mode: Int,
      factory: CursorFactory?,
      errorHandler: DatabaseErrorHandler?
  ): SQLiteDatabase {
    // Both factory and errorHandler are nullable in the platform signature, and this parameter
    // has to be nullable too. SQLiteOpenHelper.getDatabaseLocked calls this overload with a null
    // factory on Android 7.x, and Kotlin's implicit null check on a non-null platform parameter
    // turns that into a NullPointerException before the body runs -
    // "Attempt to invoke virtual method 'java.lang.Class java.lang.Object.getClass()' on a null
    // object reference" inside getDatabaseLocked, which is the daemon dying on its first start
    // with a stack that points at the database helper rather than here.
    return SQLiteDatabase.openOrCreateDatabase(getDatabasePath(name).path, factory, errorHandler)
  }
}
