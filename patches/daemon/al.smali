.class public final Lal;
.super Landroid/content/IIntentReceiver$Stub;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# virtual methods
.method public final performReceive(Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;ZZI)V
    .registers 20

    .line 1
    sget-object v0, Lik;->a:Lik;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v1, Lorg/matrix/vector/daemon/VectorDaemon;->b:Lw7;

    .line 7
    .line 8
    new-instance v2, Lb3;

    .line 9
    .line 10
    const/4 v3, 0x1

    .line 11
    const/4 v4, 0x0

    .line 12
    invoke-direct {v2, p1, v4, v3}, Lb3;-><init>(Ljava/lang/Object;Lx7;B)V

    .line 13
    .line 14
    .line 15
    invoke-static {v1, v2}, Lv7;->e(Lw7;Lub;)V

    .line 16
    .line 17
    .line 18
    if-nez p5, :cond_1f

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "android.intent.action.LOCKED_BOOT_COMPLETED"

    .line 25
    .line 26
    invoke-static {v1, v2}, Lgd;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_6b

    .line 31
    .line 32
    :cond_1f
    :try_start_1f
    sget-object v1, Lgd;->b:Landroid/app/IApplicationThread;

    .line 33
    .line 34
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 35
    .line 36
    const/16 v3, 0x22

    .line 37
    .line 38
    if-lt v2, v3, :cond_41

    .line 39
    .line 40
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    if-eqz v5, :cond_55

    .line 45
    .line 46
    if-eqz v1, :cond_33

    .line 47
    .line 48
    invoke-interface {v1}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    :cond_33
    move-object v6, v4

    .line 53
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    .line 54
    .line 55
    .line 56
    move-result v11

    .line 57
    const/4 v10, 0x0

    .line 58
    move v7, p2

    .line 59
    move-object v8, p3

    .line 60
    move-object/from16 v9, p4

    .line 61
    .line 62
    invoke-interface/range {v5 .. v11}, Landroid/app/IActivityManager;->finishReceiver(Landroid/os/IBinder;ILjava/lang/String;Landroid/os/Bundle;ZI)V

    .line 63
    .line 64
    .line 65
    goto :goto_5e

    .line 66
    :cond_41
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    if-eqz v1, :cond_55

    .line 71
    .line 72
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    const/4 v6, 0x0

    .line 77
    move-object v2, p0

    .line 78
    move v3, p2

    .line 79
    move-object v4, p3

    .line 80
    move-object/from16 v5, p4

    .line 81
    .line 82
    invoke-interface/range {v1 .. v7}, Landroid/app/IActivityManager;->finishReceiver(Landroid/os/IBinder;ILjava/lang/String;Landroid/os/Bundle;ZI)V
    :try_end_54
    .catchall {:try_start_1f .. :try_end_54} :catchall_57

    .line 83
    .line 84
    .line 85
    goto :goto_5e

    .line 86
    :cond_55
    move-object v0, v4

    .line 87
    goto :goto_5e

    .line 88
    :catchall_57
    move-exception v0

    .line 89
    move-object p0, v0

    .line 90
    new-instance v0, Lyh;

    .line 91
    .line 92
    invoke-direct {v0, p0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 93
    .line 94
    .line 95
    :goto_5e
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    if-eqz p0, :cond_6b

    .line 100
    .line 101
    const-string p1, "VectorService"

    .line 102
    .line 103
    const-string p2, "finishReceiver failed"

    .line 104
    .line 105
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    .line 107
    .line 108
    :cond_6b
    return-void
.end method
