.class public final Lhf;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic a:B

.field public final b:Landroid/os/IBinder;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-byte v0, p0, Lhf;->a:B

    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lhf;->b:Landroid/os/IBinder;

    .line 11
    .line 12
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 13
    .line 14
    const/16 v2, 0x25

    .line 15
    .line 16
    if-lt v1, v2, :cond_18

    .line 17
    .line 18
    new-instance v1, Lge;

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    invoke-direct {v1, v2}, Lge;-><init>(B)V

    .line 22
    .line 23
    .line 24
    goto :goto_1d

    .line 25
    :cond_18
    new-instance v1, Lge;

    .line 26
    .line 27
    invoke-direct {v1, v0}, Lge;-><init>(B)V

    .line 28
    .line 29
    .line 30
    :goto_1d
    iput-object v1, p0, Lhf;->c:Ljava/lang/Object;

    .line 31
    .line 32
    sget-object v2, Lkf;->a:Lkf;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    :try_start_24
    invoke-interface {p1, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 38
    .line 39
    .line 40
    invoke-static {v1}, Lil;->a(Landroid/app/IServiceConnection$Stub;)V

    .line 41
    .line 42
    .line 43
    sget-object p0, Lik;->a:Lik;
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_2d

    .line 44
    .line 45
    goto :goto_34

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    new-instance p1, Lyh;

    .line 48
    .line 49
    invoke-direct {p1, p0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 50
    .line 51
    .line 52
    move-object p0, p1

    .line 53
    :goto_34
    invoke-static {p0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    if-eqz p0, :cond_46

    .line 58
    .line 59
    const-string p1, "VectorManagerService"

    .line 60
    .line 61
    const-string v0, "ManagerGuard initialization failed"

    .line 62
    .line 63
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    sget-object p0, Lkf;->a:Lkf;

    .line 67
    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    :cond_46
    return-void
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
.end method

.method public constructor <init>(Lorg/matrix/vector/daemon/VectorDaemon;Landroid/os/IBinder;)V
    .registers 4

    const/4 v0, 0x1

    iput-byte v0, p0, Lhf;->a:B

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lhf;->c:Ljava/lang/Object;

    iput-object p2, p0, Lhf;->b:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 7

    .line 1
    iget-byte v0, p0, Lhf;->a:B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_da

    .line 5
    .line 6
    .line 7
    const-string v0, "VectorDaemon"

    .line 8
    .line 9
    const-string v2, "System Server died! Clearing caches and re-injecting..."

    .line 10
    .line 11
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    sget-object v0, Lorg/matrix/vector/daemon/VectorDaemon;->e:Landroid/os/IBinder;

    .line 15
    .line 16
    if-eqz v0, :cond_14

    .line 17
    .line 18
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 19
    .line 20
    .line 21
    :cond_14
    const/4 v0, 0x0

    .line 22
    sput-object v0, Lorg/matrix/vector/daemon/VectorDaemon;->e:Landroid/os/IBinder;

    .line 23
    .line 24
    const-string v2, "VectorDaemon"

    .line 25
    .line 26
    const-string v3, "Clearing ServiceManager and ActivityManager caches..."

    .line 27
    .line 28
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :try_start_1e
    const-class v2, Landroid/os/ServiceManager;

    .line 32
    .line 33
    const-string v3, "sServiceManager"

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    const/4 v4, 0x1

    .line 40
    invoke-virtual {v3, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v0, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    const-string v3, "sCache"

    .line 47
    .line 48
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    instance-of v3, v2, Ljava/util/Map;

    .line 60
    .line 61
    if-eqz v3, :cond_47

    .line 62
    .line 63
    instance-of v3, v2, Lde;

    .line 64
    .line 65
    if-nez v3, :cond_47

    .line 66
    .line 67
    check-cast v2, Ljava/util/Map;

    .line 68
    .line 69
    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 70
    .line 71
    .line 72
    :cond_47
    const-class v2, Landroid/app/ActivityManager;

    .line 73
    .line 74
    const-string v3, "IActivityManagerSingleton"

    .line 75
    .line 76
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    if-eqz v2, :cond_70

    .line 88
    .line 89
    const-string v3, "android.util.Singleton"

    .line 90
    .line 91
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    const-string v5, "mInstance"

    .line 96
    .line 97
    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v3, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 102
    .line 103
    .line 104
    monitor-enter v2
    :try_end_68
    .catchall {:try_start_1e .. :try_end_68} :catchall_73

    .line 105
    :try_start_68
    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6d

    .line 106
    .line 107
    .line 108
    :try_start_6b
    monitor-exit v2

    .line 109
    goto :goto_70

    .line 110
    :catchall_6d
    move-exception v0

    .line 111
    monitor-exit v2

    .line 112
    throw v0

    .line 113
    :cond_70
    :goto_70
    sget-object v0, Lik;->a:Lik;
    :try_end_72
    .catchall {:try_start_6b .. :try_end_72} :catchall_73

    .line 114
    .line 115
    goto :goto_7a

    .line 116
    :catchall_73
    move-exception v0

    .line 117
    new-instance v2, Lyh;

    .line 118
    .line 119
    invoke-direct {v2, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 120
    .line 121
    .line 122
    move-object v0, v2

    .line 123
    :goto_7a
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    if-eqz v0, :cond_87

    .line 128
    .line 129
    const-string v2, "VectorDaemon"

    .line 130
    .line 131
    const-string v3, "Failed to clear system caches via reflection"

    .line 132
    .line 133
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    .line 135
    .line 136
    :cond_87
    sget-object v0, Lqj;->a:Lqj;

    .line 137
    .line 138
    invoke-virtual {v0}, Lqj;->binderDied()V

    .line 139
    .line 140
    .line 141
    sget-boolean v2, Lorg/matrix/vector/daemon/VectorDaemon;->d:Z

    .line 142
    .line 143
    if-eqz v2, :cond_93

    .line 144
    .line 145
    invoke-virtual {v0}, Lqj;->b()V

    .line 146
    .line 147
    .line 148
    :cond_93
    sput-boolean v1, Lorg/matrix/vector/daemon/VectorDaemon;->d:Z

    .line 149
    .line 150
    sput-boolean v1, Lqj;->d:Z

    .line 151
    .line 152
    sget-boolean v1, Lorg/matrix/vector/daemon/VectorDaemon;->d:Z

    .line 153
    .line 154
    if-eqz v1, :cond_9e

    .line 155
    .line 156
    const-string v1, "serial_vector"

    .line 157
    .line 158
    goto :goto_a0

    .line 159
    :cond_9e
    const-string v1, "serial"

    .line 160
    .line 161
    :goto_a0
    invoke-virtual {v0, v1}, Lqj;->a(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    sget-object v0, Lkf;->a:Lkf;

    .line 165
    .line 166
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    .line 168
    .line 169
    new-instance v0, Landroid/os/Handler;

    .line 170
    .line 171
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 176
    .line 177
    .line 178
    iget-object v1, p0, Lhf;->c:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v1, Lorg/matrix/vector/daemon/VectorDaemon;

    .line 181
    .line 182
    iget-object p0, p0, Lhf;->b:Landroid/os/IBinder;

    .line 183
    .line 184
    new-instance v2, Lka;

    .line 185
    .line 186
    const/4 v3, 0x4

    .line 187
    invoke-direct {v2, v1, p0, v3}, Lka;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 191
    .line 192
    .line 193
    return-void

    .line 194
    :pswitch_c1
    :try_start_c1
    iget-object v0, p0, Lhf;->b:Landroid/os/IBinder;

    .line 195
    .line 196
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 197
    .line 198
    .line 199
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    if-eqz v0, :cond_d3

    .line 204
    .line 205
    iget-object p0, p0, Lhf;->c:Ljava/lang/Object;

    .line 206
    .line 207
    check-cast p0, Landroid/app/IServiceConnection$Stub;

    .line 208
    .line 209
    invoke-interface {v0, p0}, Landroid/app/IActivityManager;->unbindService(Landroid/app/IServiceConnection;)Z
    :try_end_d3
    .catchall {:try_start_c1 .. :try_end_d3} :catchall_d3

    .line 210
    .line 211
    .line 212
    :catchall_d3
    :cond_d3
    sget-object p0, Lkf;->a:Lkf;

    .line 213
    .line 214
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 215
    .line 216
    .line 217
    return-void

    .line 218
    nop

    .line 219
    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_c1
    .end packed-switch
    .line 220
.end method
