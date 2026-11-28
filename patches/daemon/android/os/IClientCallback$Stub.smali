.class public abstract Landroid/os/IClientCallback$Stub;
.super Landroid/os/Binder;
.source "vector71-stub"

# ---------------------------------------------------------------
# ki extends this class, so its absence turned the whole ServiceManager fallback
# into a NoClassDefFoundError at class-load time.  The base only has to be a
# Binder with a no-arg constructor; ki's own onClientsAdded/onClientsRemoved
# overrides do not call anything on the superclass.
# ---------------------------------------------------------------

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


.method public static asInterface(Landroid/os/IBinder;)Landroid/os/IClientCallback;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method
