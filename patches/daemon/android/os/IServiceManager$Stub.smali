.class public abstract Landroid/os/IServiceManager$Stub;
.super Landroid/os/Binder;
.source "vector71-stub"

# ---------------------------------------------------------------
# Missing $Stub class.  The daemon reaches system services through the hidden but
# present android.os.ServiceManager#getService / #addService, so this stub only
# has to exist for the modern register/unregister fallback in mi/ki, which is
# wrapped in try/catch and degrades to a no-op when the proxy is null.
# ---------------------------------------------------------------

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


.method public static asInterface(Landroid/os/IBinder;)Landroid/os/IServiceManager;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method
