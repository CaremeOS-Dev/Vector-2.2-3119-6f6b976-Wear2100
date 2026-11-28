.class public final Lorg/matrix/vector/core/Main;
.super Ljava/lang/Object;
.source "r8-map-id-ecdb02d2c98a620f572695733c79af59978960720ef1b2462a8a313d838753dc"


# direct methods
.method public static final forkCommon(ZZLjava/lang/String;Ljava/lang/String;Landroid/os/IBinder;)V
    .registers 12



    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p3, 0x0

    if-eqz p0, :cond_49

    # Install the Java-level Binder.execTransact interceptor. The native backport's
    # env->functions swap is per-thread on API 25, so binder pool threads in
    # system_server never reached BridgeService and both the daemon handshake and
    # every app's GET_BINDER went unanswered.
    invoke-static {}, Lxb;->install()V

    .line 1
    new-instance v0, La0;

    const/16 v1, 0xb

    .line 2
    invoke-direct {v0, v1}, La0;-><init>(B)V

    .line 3
    sput-object v0, La0;->f:La0;

    .line 4
    new-instance v0, Lf0;

    .line 5
    invoke-direct {v0, p3}, Lf0;-><init>(B)V

    .line 6
    sget-object v1, Lg0;->a:[Ljava/lang/String;

    move v2, p3

    :goto_1a
    const/4 v3, 0x3

    if-ge v2, v3, :cond_49

    aget-object v3, v1, v2

    .line 7
    :try_start_1f
    const-class v4, Lg0;

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4
    :try_end_29
    .catch Lde/robv/android/xposed/XposedHelpers$ClassNotFoundError; {:try_start_1f .. :try_end_29} :catch_49

    .line 8
    :try_start_29
    const-string v5, "getImmutableValue"

    invoke-static {v4, v5, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    goto :goto_46

    :catchall_2f
    move-exception v4

    .line 9
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to patch GrapheneOS DCL restriction ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Ln2;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 10
    :catch_49
    :cond_49
    sget v0, Lj0;->a:I

    .line 11
    const-string v0, "org.matrix.vector.ipc.IFrameworkService"

    invoke-interface {p4, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_5a

    .line 12
    instance-of v1, v0, Lk0;

    if-eqz v1, :cond_5a

    .line 13
    check-cast v0, Lk0;

    goto :goto_61

    .line 14
    :cond_5a
    new-instance v0, Li0;

    .line 15
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p4, v0, Li0;->a:Landroid/os/IBinder;

    .line 17
    :goto_61
    new-instance p4, La0;

    const/16 v1, 0xa

    .line 18
    invoke-direct {p4, v1}, La0;-><init>(B)V

    .line 19
    sget-object v1, Lm2;->b:La0;

    if-nez v1, :cond_211

    .line 20
    sput-object p4, Lm2;->b:La0;

    .line 21
    invoke-static {}, Lde/robv/android/xposed/XposedBridge;->initXResources()V

    .line 22
    sput-boolean p0, Lde/robv/android/xposed/XposedInit;->startsSystemServer:Z

    .line 23
    sget-object p4, Lv3;->a:Lv3;

    .line 24
    const-string v1, "Failed to attach the process channel in process: "

    const-string v2, "Failed to link to death for service in process: "

    monitor-enter p4

    .line 25
    :try_start_7a
    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v3



    .line 26
    sget-object v4, Lv3;->b:Lk0;
    :try_end_80
    .catchall {:try_start_7a .. :try_end_80} :catchall_20f

    const/4 v5, 0x0

    if-nez v4, :cond_bb


    .line 27
    :try_start_85
    sput-object v0, Lv3;->b:Lk0;

    .line 28
    sput-object p2, Lv3;->c:Ljava/lang/String;

    .line 29
    # vector71: asBinder() on the proxy returns null on this API 25 build, and the
    # original guard put linkToDeath AND the publishing sput-object behind the same
    # "v3 != null" test.  A null there therefore threw away the service reference
    # itself, so every app process ran loadLegacyModules() with Lv3->b == null, got an
    # empty module list, and no legacy module was ever loaded -- the "enabled but
    # nothing hooks" symptom.  Publish the service unconditionally and keep only the
    # death link conditional on actually having a binder.
    if-eqz v3, :v71_no_death

    invoke-interface {v3, p4, p3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    :v71_no_death

    .line 30
    sget-object v0, La0;->m:La0;
    :try_end_8e
    .catchall {:try_start_85 .. :try_end_8e} :catchall_8f

    goto :goto_96

    :catchall_8f
    move-exception v0

    .line 31
    :try_start_90
    new-instance v3, Ly1;

    invoke-direct {v3, v0}, Ly1;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v3

    .line 32
    :goto_96
    invoke-static {v0}, Lz1;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 33
    const-string v3, "VectorServiceClient"

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 34
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    sput-object v5, Lv3;->b:Lk0;

    .line 36
    :cond_a7
    sget-object v0, Lv3;->b:Lk0;
    :try_end_a9
    .catchall {:try_start_90 .. :try_end_a9} :catchall_20f

    if-eqz v0, :cond_bb

    .line 37
    :try_start_ab
    sget-object v2, Ls3;->a:Ls3;

    invoke-interface {v0, v2}, Lk0;->d(Ls3;)V
    :try_end_b0
    .catchall {:try_start_ab .. :try_end_b0} :catchall_b1

    goto :goto_bb

    :catchall_b1
    move-exception v0

    .line 38
    :try_start_b2
    const-string v2, "VectorServiceClient"

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 39
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_bb
    .catchall {:try_start_b2 .. :try_end_bb} :catchall_20f

    .line 40
    :cond_bb
    :goto_bb
    monitor-exit p4

    # v71q diagnostic: whether this process came out of the channel setup holding a live


    .line 41
    const-string p4, "boot_image"

    invoke-static {v5, p4}, Lp3;->c(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    const/4 p4, 0x1

    .line 42
    :try_start_c2
    sget-object v0, Lv3;->b:Lk0;

    if-eqz v0, :cond_ce

    invoke-interface {v0}, Lk0;->e()Z

    move-result v0

    if-ne v0, p4, :cond_ce

    move v0, p4

    goto :goto_cf

    :cond_ce
    move v0, p3

    :goto_cf
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_d3
    .catchall {:try_start_c2 .. :try_end_d3} :catchall_d4

    goto :goto_db

    :catchall_d4
    move-exception v0

    .line 43
    :try_start_d5
    new-instance v1, Ly1;

    invoke-direct {v1, v0}, Ly1;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 44
    :goto_db
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 45
    instance-of v2, v0, Ly1;

    if-eqz v2, :cond_e2

    move-object v0, v1

    .line 46
    :cond_e2
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 47
    sput-boolean v0, Lg0;->d:Z

    sget-object v0, La0;->m:La0;
    :try_end_ec
    .catchall {:try_start_d5 .. :try_end_ec} :catchall_ed

    goto :goto_f4

    :catchall_ed
    move-exception v0

    .line 48
    new-instance v1, Ly1;

    invoke-direct {v1, v0}, Ly1;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 49
    :goto_f4
    invoke-static {v0}, Lz1;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_ff

    const-string v1, "Failed to configure logs from service"

    invoke-static {v1, v0}, Ln2;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 50
    :cond_ff
    const-string v0, "org.matrix.vector.manager"

    .line 51
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    .line 52
    sget-object v0, Lr1;->a:Lr1;

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_113

    move v0, p4

    goto :goto_114

    :cond_113
    move v0, p3

    .line 53
    :goto_114
    sput-boolean v0, Lr1;->d:Z

    if-eqz v0, :cond_11b

    .line 54
    const-string v0, "parasitic"

    goto :goto_11d

    :cond_11b
    const-string v0, "user-installed"

    .line 55
    :goto_11d
    :try_start_11d
    sget-object v1, Lv3;->b:Lk0;

    if-eqz v1, :cond_126

    invoke-interface {v1}, Lk0;->a()Landroid/os/IBinder;

    move-result-object v1
    :try_end_125
    .catchall {:try_start_11d .. :try_end_125} :catchall_128

    goto :goto_12f

    :cond_126
    move-object v1, v5

    goto :goto_12f

    :catchall_128
    move-exception v1

    .line 56
    :try_start_129
    new-instance v2, Ly1;

    invoke-direct {v2, v1}, Ly1;-><init>(Ljava/lang/Throwable;)V

    move-object v1, v2

    .line 57
    :goto_12f
    nop

    instance-of v2, v1, Ly1;

    if-eqz v2, :cond_135

    move-object v1, v5

    .line 58
    :cond_135
    check-cast v1, Landroid/os/IBinder;
    :try_end_137
    .catchall {:try_start_129 .. :try_end_137} :catchall_1b9

    if-eqz v1, :cond_1bf

    .line 59
    :try_start_139
    sget-object v2, Lv3;->b:Lk0;

    if-eqz v2, :cond_142

    invoke-interface {v2}, Lk0;->f()Landroid/os/ParcelFileDescriptor;

    move-result-object v2
    :try_end_141
    .catchall {:try_start_139 .. :try_end_141} :catchall_144

    goto :goto_14b

    :cond_142
    move-object v2, v5

    goto :goto_14b

    :catchall_144
    move-exception v2

    .line 60
    :try_start_145
    new-instance v3, Ly1;

    invoke-direct {v3, v2}, Ly1;-><init>(Ljava/lang/Throwable;)V

    move-object v2, v3

    .line 61
    :goto_14b
    nop

    instance-of v3, v2, Ly1;

    if-nez v3, :cond_151

    move-object v5, v2

    .line 62
    :cond_151
    check-cast v5, Landroid/os/ParcelFileDescriptor;

    .line 63
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_156
    .catchall {:try_start_145 .. :try_end_156} :catchall_1b9

    .line 64
    :try_start_156
    sget v2, Ln0;->a:I

    .line 65
    const-string v2, "org.matrix.vector.ipc.IManagerService"

    invoke-interface {v1, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v2

    if-eqz v2, :cond_167

    .line 66
    instance-of v3, v2, Lo0;

    if-eqz v3, :cond_167

    .line 67
    check-cast v2, Lo0;

    goto :goto_16e

    .line 68
    :cond_167
    new-instance v2, Lm0;

    .line 69
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object v1, v2, Lm0;->a:Landroid/os/IBinder;

    .line 71
    :goto_16e
    sget-boolean v1, Lr1;->d:Z

    if-eqz v1, :cond_17e

    .line 72
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    sput v1, Lr1;->c:I

    .line 73
    sget-object v1, Lr1;->a:Lr1;

    invoke-static {v2}, Lr1;->b(Lo0;)V

    goto :goto_18f

    .line 74
    :cond_17e
    const-class v1, Landroid/app/LoadedApk;

    .line 75
    const-string v3, "getClassLoader"

    .line 76
    new-instance v4, Lp1;

    const/4 v6, 0x2

    invoke-direct {v4, v2, v6}, Lp1;-><init>(Ljava/lang/Object;B)V

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 77
    invoke-static {v1, v3, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 78
    :goto_18f
    const-string v1, "Vector manager injected successfully into process."

    sget-boolean v2, Ln2;->a:Z

    .line 79
    const-string v2, "Vector"

    invoke-static {v2, v1}, Lg0;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_198
    .catchall {:try_start_156 .. :try_end_198} :catchall_1b2

    .line 80
    :try_start_198
    invoke-interface {v5}, Ljava/io/Closeable;->close()V
    :try_end_19b
    .catchall {:try_start_198 .. :try_end_19b} :catchall_1b9

    .line 81
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Manager ("

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") loaded into host, skipping standard bootstrap."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ln2;->b(Ljava/lang/String;)V

    return-void

    :catchall_1b2
    move-exception v0

    .line 82
    :try_start_1b3
    throw v0
    :try_end_1b4
    .catchall {:try_start_1b3 .. :try_end_1b4} :catchall_1b4

    :catchall_1b4
    move-exception v1

    :try_start_1b5
    invoke-static {v5, v0}, Lp3;->b(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_1b9
    .catchall {:try_start_1b5 .. :try_end_1b9} :catchall_1b9

    :catchall_1b9
    move-exception v0

    .line 83
    const-string v1, "Parasitic injection failed"

    invoke-static {v1, v0}, Ln2;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    :cond_1bf
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Loading Vector/Xposed for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " (UID: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-boolean v0, Ln2;->a:Z

    .line 85
    const-string v0, "Vector"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lg0;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_1ee

    if-eqz p1, :cond_1ee

    move p3, p4

    .line 86
    :cond_1ee
    :try_start_1ee
    const-string p0, "bootstrap: entering VectorStartup.bootstrap"

    invoke-static {p0}, Ln2;->b(Ljava/lang/String;)V

    invoke-static {}, Lq71;->b()V

    .line 87
    sget-boolean p0, Lde/robv/android/xposed/XposedInit;->startsSystemServer:Z

    invoke-static {p0, p3}, Lp3;->a(ZZ)V

    .line 88
    const-string p0, "bootstrap: loading legacy modules"

    invoke-static {p0}, Ln2;->b(Ljava/lang/String;)V



    .line 89
    invoke-static {}, Lde/robv/android/xposed/XposedInit;->loadLegacyModules()V

    .line 90
    const-string p0, "bootstrap: complete"

    invoke-static {p0}, Ln2;->b(Ljava/lang/String;)V
    :try_end_205
    .catchall {:try_start_1ee .. :try_end_205} :catchall_206

    goto :goto_20c

    :catchall_206
    move-exception p0

    .line 91
    const-string p1, "Error during framework initialization"

    invoke-static {p1, p0}, Ln2;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_20c
    return-void

    .line 92
    :goto_20d
    :try_start_20d
    monitor-exit p4
    :try_end_20e
    .catchall {:try_start_20d .. :try_end_20e} :catchall_20f

    throw p0

    :catchall_20f
    move-exception p0

    goto :goto_20d

    .line 93
    :cond_211
    const-string p0, "VectorBootstrap is already initialized!"

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
