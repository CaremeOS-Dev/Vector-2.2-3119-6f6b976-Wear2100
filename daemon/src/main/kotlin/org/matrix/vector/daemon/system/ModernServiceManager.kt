package org.matrix.vector.daemon.system

import android.os.IServiceManager
import com.android.internal.os.BinderInternal
import hidden.HiddenApiBridge

/**
 * The servicemanager AIDL interface Android 11 replaced the hidden static helpers with.
 *
 * `android.os.IServiceManager` does not exist before API 30, and ART resolves every type a method
 * signature names when it loads the class that declares it - so this cannot live beside the
 * `IActivityManager`-style accessors in SystemBinders.kt, which the daemon loads on every
 * platform. Keeping it in its own file means 7.1 never has to resolve the name at all.
 */
object ModernServiceManager {
    fun get(): IServiceManager =
        IServiceManager.Stub.asInterface(
            HiddenApiBridge.Binder_allowBlocking(BinderInternal.getContextObject()))
}
