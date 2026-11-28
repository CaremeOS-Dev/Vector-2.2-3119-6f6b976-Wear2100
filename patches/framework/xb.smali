.class public final Lxb;
.super Ljava/lang/Object;
.source "vector71-bridge"

# ---------------------------------------------------------------
# Java-side replacement for the native Binder.execTransact hook.
#
# The Zygisk backport hooks Binder.execTransact by overwriting
# env->functions, which on API 25 is a per-thread table: the swap
# only covers the thread that installed it, so inbound binder
# threads in system_server never see it.  The daemon's SEND_BINDER
# and every app's GET_BINDER therefore die unanswered.
#
# This class is registered through HookBridge.hookMethod, which uses
# LSPlant and rewrites the ArtMethod itself, so every thread - binder
# pool included - goes through the callback below.
# ---------------------------------------------------------------

.field private final m:Ljava/lang/reflect/AccessibleObject;


.method public constructor <init>(Ljava/lang/reflect/AccessibleObject;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxb;->m:Ljava/lang/reflect/AccessibleObject;

    return-void
.end method


.method public static install()V
    .registers 7

    :try_start_0
    const-class v0, Landroid/os/Binder;

    const-string v1, "execTransact"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Lxb;

    invoke-direct {v1, v0}, Lxb;-><init>(Ljava/lang/reflect/AccessibleObject;)V

    const/4 v2, 0x1

    const-class v3, Lxb;

    const/4 v4, 0x0

    invoke-static {v2, v0, v3, v4, v1}, Lorg/matrix/vector/nativebridge/HookBridge;->hookMethod(ZLjava/lang/reflect/AccessibleObject;Ljava/lang/Class;ILjava/lang/Object;)Z

    move-result v0

    const-string v1, "VectorBridge"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binder.execTransact hooked: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "VectorBridge"

    const-string v2, "failed to hook Binder.execTransact"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method



.method public callback([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    const/4 v0, 0x1

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v0, 0x5f564543

    if-ne v2, v0, :orig

    const/4 v0, 0x0

    aget-object v0, p1, v0

    check-cast v0, Landroid/os/IBinder;

    move-object v1, v0

    const/4 v0, 0x2

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const/4 v0, 0x3

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/4 v0, 0x4

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :try_start_0
    invoke-static/range {v1 .. v7}, Lorg/matrix/vector/service/BridgeService;->execTransact(Landroid/os/IBinder;IJJI)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :boxed

    :catchall_0
    move-exception v0

    const-string v9, "VectorBridge"

    const-string v8, "bridge handler threw"

    invoke-static {v9, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v8, 0x0

    :boxed
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :orig
    const/4 v0, 0x0

    aget-object v1, p1, v0

    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x1

    const/4 v4, 0x0

    array-length v5, p1

    add-int/lit8 v5, v5, -0x1

    invoke-static {p1, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lxb;->m:Ljava/lang/reflect/AccessibleObject;

    invoke-static {v3, v1, v2}, Lorg/matrix/vector/nativebridge/HookBridge;->invokeOriginalMethod(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method
