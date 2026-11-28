.class public abstract Landroid/os/IServiceCallback$Stub;
.super Landroid/os/Binder;
.source "vector71-stub"

# ---------------------------------------------------------------
# li extends this class; see IClientCallback$Stub.  Same shape, same reason.
# ---------------------------------------------------------------

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


.method public static asInterface(Landroid/os/IBinder;)Landroid/os/IServiceCallback;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method
