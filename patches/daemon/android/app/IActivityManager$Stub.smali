.class public abstract Landroid/app/IActivityManager$Stub;
.super Landroid/os/Binder;
.source "vector71-stub"

# ---------------------------------------------------------------
# This ROM's boot-framework.oat carries Landroid/app/IActivityManager;
# but not its generated $Stub, so nj.<clinit> died with
# NoClassDefFoundError and took the whole daemon down on the first
# transaction after the bridge linked.
#
# The daemon only ever asks Stub.asInterface() to turn the `activity`
# binder into an IActivityManager proxy, and the only consumer is
# ManagerService.openManager()'s startActivityAsUser - an optional
# convenience, since the manager is launched by hand here.  Returning
# null keeps every Kotlin `activityManager?.` call a no-op and leaves
# the rest of the daemon working.
# ---------------------------------------------------------------

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


.method public static asInterface(Landroid/os/IBinder;)Landroid/app/IActivityManager;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method
