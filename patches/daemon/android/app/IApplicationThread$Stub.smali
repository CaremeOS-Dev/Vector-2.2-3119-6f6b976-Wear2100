.class public abstract Landroid/app/IApplicationThread$Stub;
.super Landroid/os/Binder;
.source "vector71-stub"

# ---------------------------------------------------------------
# This ROM ships Landroid/app/IApplicationThread; but not its generated
# $Stub, so IManagerService$Stub.onTransact died with NoClassDefFoundError the
# moment the framework started dispatching the system context, which killed the
# daemon right after the bridge linked.
#
# The only consumer of the proxy is finishReceiver's appThread.asBinder(), and
# that path is already dead here because IActivityManager resolves to null, so
# returning null keeps it a no-op.
# ---------------------------------------------------------------

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


.method public static asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method
