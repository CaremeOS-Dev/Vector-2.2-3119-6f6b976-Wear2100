package org.matrix.vector.impl.core

import android.app.ActivityThread
import android.os.Build
import android.os.IBinder
import dalvik.system.DexFile
import org.matrix.vector.util.Utils
import org.matrix.vector.ipc.IFrameworkService
import org.matrix.vector.impl.di.VectorBootstrap
import org.matrix.vector.impl.hookers.*
import org.matrix.vector.impl.hooks.VectorHookBuilder

/**
 * Modern framework initialization and bootstrap sequence. Deploys interceptors into the ART runtime
 * and handles early process deoptimization.
 */
object VectorStartup {

    @JvmStatic
    fun init(
        isSystem: Boolean,
        processName: String?,
        appDir: String?,
        service: IFrameworkService?,
    ) {
        VectorServiceClient.init(service, processName ?: "android")
        VectorDeopter.deoptBootMethods()
    }

    /**
     * Registers a pre-built [LoadedApk] whose constructor ran before the hooks were installed -- the
     * LSPatch rootless target being the one case. Once tracked, [LoadedApkCreateAppFactoryHooker] and
     * [LoadedApkCreateCLHooker] dispatch its `onPackageLoaded`/`onPackageReady` (and legacy
     * `handleLoadPackage`) exactly once when its class loader is realized, with `onPackageLoaded`
     * running *before* the app's `AppComponentFactory` static initializer.
     */
    @JvmStatic
    fun trackLoadedApk(loadedApk: Any) {
        LoadedApkTracker.activeApks.add(loadedApk)
    }

    @JvmStatic
    fun bootstrap(isSystem: Boolean, systemServerStarted: Boolean) {
        // One line per stage, logged before it starts. The 7.1 port has already lost a boot to a
        // silent SIGABRT somewhere in here: an abort carries no stack trace, no tombstone on this
        // ROM, and nothing in logcat unless the dying code logged first. The last line printed is
        // therefore the whole diagnosis, so each stage announces itself rather than its result.
        //
        // The stages are also independent now. A hook this release cannot install is a missing
        // feature, not a reason to abandon the other four, and the v7 sequence could lose the lot
        // to one HookFailedError.
        stage("Thread.dispatchUncaughtException") {
            Thread::class
                .java
                .declaredMethods
                .firstOrNull { it.name == "dispatchUncaughtException" }
                ?.let {
                    Utils.logV("  hooking $it")
                    VectorHookBuilder(it).intercept(CrashDumpHooker)
                }
        }

        // Process-specific Interceptors
        if (isSystem) {
            stage("ZygoteInit.handleSystemServerProcess") {
                val zygoteInitClass = Class.forName("com.android.internal.os.ZygoteInit")
                zygoteInitClass.declaredMethods
                    .filter { it.name == "handleSystemServerProcess" }
                    .forEach {
                        Utils.logV("  hooking $it")
                        VectorHookBuilder(it).intercept(HandleSystemServerProcessHooker)
                    }
            }
        } else {
            stage("DexFile.openDexFile") {
                DexFile::class
                    .java
                    .declaredMethods
                    .filter {
                        it.name == "openDexFile" ||
                            it.name == "openInMemoryDexFile" ||
                            it.name == "openInMemoryDexFiles"
                    }
                    .forEach { VectorHookBuilder(it).intercept(DexTrustHooker) }
            }
        }

        // Application Load Interceptors
        val loadedApkClass = Class.forName("android.app.LoadedApk")
        stage("LoadedApk constructors") {
            loadedApkClass.declaredConstructors.forEach {
                // Hook all constructors of LoadedApk to catch early instantiations securely
                Utils.logV("  hooking $it")
                VectorHookBuilder(it).intercept(LoadedApkCtorHooker)
            }
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            stage("LoadedApk.createAppFactory") {
                loadedApkClass.declaredMethods
                    .filter { it.name == "createAppFactory" }
                    .forEach { VectorHookBuilder(it).intercept(LoadedApkCreateAppFactoryHooker) }
            }
        }

        stage("LoadedApk.createOrUpdateClassLoaderLocked") {
            loadedApkClass.declaredMethods
                .filter { it.name == "createOrUpdateClassLoaderLocked" }
                .forEach {
                    Utils.logV("  hooking $it")
                    VectorHookBuilder(it).intercept(LoadedApkCreateCLHooker)
                }
        }

        // ActivityThread Attachment Interceptor
        stage("ActivityThread.attach") {
            val activityThreadClass = Class.forName("android.app.ActivityThread")
            activityThreadClass.declaredMethods
                .filter { it.name == "attach" }
                .forEach {
                    Utils.logV("  hooking $it")
                    VectorHookBuilder(it).intercept(AppAttachHooker)
                }
        }

        // Late System Server Injection
        if (systemServerStarted) {
            val activityService: IBinder? = android.os.ServiceManager.getService("activity")
            if (activityService != null) {
                val classLoader = activityService.javaClass.classLoader
                if (classLoader != null) {
                    // Manually trigger the routines that the hooks normally would
                    HandleSystemServerProcessHooker.initSystemServer(classLoader, isLate = true)

                    // ActivityThread.attach ran before we were injected, so AppAttachHooker will
                    // never fire here and nothing else instantiates modules. Without this,
                    // dispatchSystemServerLoaded below would notify an empty module set.
                    val activityThread = ActivityThread.currentActivityThread()
                    if (activityThread != null) {
                        VectorBootstrap.withLegacy { it.loadModules(activityThread) }
                    } else {
                        Utils.logW(
                            "Late system server injection: no current ActivityThread, modules cannot be loaded"
                        )
                    }

                    // Say plainly what this is. onSystemServerStarting is documented as "system
                    // server is ready to start critical services", which is no longer true here -
                    // the services are already running. Modules that key off it should treat a
                    // late dispatch as best effort.
                    Utils.logW(
                        "Late system server injection: dispatching onSystemServerStarting after " +
                            "system server has already started; critical services are live"
                    )
                    StartBootstrapServicesHooker.dispatchSystemServerLoaded(classLoader)
                }
            }
        }

        Utils.logI("bootstrap: all stages done")
    }

    /**
     * Runs one stage of the bootstrap, naming it in the log first and absorbing its failure.
     *
     * Named first, not last, because the failure this is here for is a native abort: the process
     * is gone before anything after the stage could print, so the marker has to come before the
     * work. Absorbing the failure is what keeps one unusable hook from costing the rest of the
     * framework - on API 25 the release is the thing that is unusual, not the code being hooked.
     */
    private inline fun stage(name: String, body: () -> Unit) {
        Utils.logI("bootstrap: $name")
        try {
            body()
        } catch (t: Throwable) {
            Utils.logE("bootstrap: $name failed; continuing without it", t)
        }
    }
}
