.class public abstract Lqc;
.super Landroid/os/Binder;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Landroid/os/IInterface;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.matrix.vector.ipc.IManagerService"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Lqc;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    return-void
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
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
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 3

    .line 1
    invoke-static {}, Leg;->d()[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    array-length v0, p0

    .line 9
    if-eqz v0, :cond_22

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    if-eq v0, v1, :cond_1a

    .line 13
    .line 14
    array-length v0, p0

    .line 15
    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_1a
    const/4 v0, 0x0

    .line 28
    aget-object p0, p0, v0

    .line 29
    .line 30
    invoke-static {p0}, Lk6;->h(Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :cond_22
    sget-object p0, Lu9;->b:Lu9;

    .line 36
    .line 37
    return-object p0
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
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
.end method

.method public final asBinder()Landroid/os/IBinder;
    .registers 1

    .line 1
    return-object p0
    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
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
.end method

.method public abstract b()Z
.end method

.method public abstract c(Landroid/content/Intent;II)Ldh;
.end method

.method public final d(Z)V
    .registers 4

    .line 1
    sget-object p0, Ly7;->h:Ly7;

    .line 2
    .line 3
    invoke-virtual {p0}, Ly7;->j()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const-string v0, "enable_status_notification"

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {v0, v1}, Ly7;->n(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 14
    .line 15
    .line 16
    if-eqz p0, :cond_1b

    .line 17
    .line 18
    if-nez p1, :cond_1b

    .line 19
    .line 20
    sget-object v0, Ltg;->a:Ltg;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {}, Ltg;->b()V

    .line 26
    .line 27
    .line 28
    :cond_1b
    if-nez p0, :cond_27

    .line 29
    .line 30
    if-eqz p1, :cond_27

    .line 31
    .line 32
    sget-object p0, Ltg;->a:Ltg;

    .line 33
    .line 34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-static {}, Ltg;->g()V

    .line 38
    .line 39
    .line 40
    :cond_27
    return-void
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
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

.method public abstract e(Z)V
.end method

.method public abstract f(ILjava/lang/String;)Z
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    sget-object v4, Lu9;->b:Lu9;

    .line 10
    .line 11
    const-string v5, "org.matrix.vector.ipc.IManagerService"

    .line 12
    .line 13
    const/4 v6, 0x1

    .line 14
    if-lt v1, v6, :cond_17

    .line 15
    .line 16
    const v7, 0xffffff

    .line 17
    .line 18
    .line 19
    if-gt v1, v7, :cond_17

    .line 20
    .line 21
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    :cond_17
    const v7, 0x5f4e5446

    .line 25
    .line 26
    .line 27
    if-ne v1, v7, :cond_20

    .line 28
    .line 29
    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return v6

    .line 33
    :cond_20
    const-string v5, "!!refresh_modules!!"

    .line 34
    .line 35
    const-string v7, "!!refresh_verbose!!"

    .line 36
    .line 37
    const-string v8, "VectorLogcat"

    .line 38
    .line 39
    const-string v9, "lspd"

    .line 40
    .line 41
    const/4 v12, 0x2

    .line 42
    const-string v14, "0"

    .line 43
    .line 44
    const-string v15, "1"

    .line 45
    .line 46
    const/16 v16, 0x3

    .line 47
    .line 48
    const-string v13, "VectorManagerService"

    .line 49
    .line 50
    const/high16 v10, 0x10000000

    .line 51
    .line 52
    move/from16 v17, v6

    .line 53
    .line 54
    const/4 v6, 0x0

    .line 55
    const/4 v11, 0x0

    .line 56
    packed-switch v1, :pswitch_data_776

    .line 57
    .line 58
    .line 59
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    return v0

    .line 64
    :pswitch_3f
    :try_start_3f
    sget-object v0, Lma;->h:Ljava/io/File;

    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-static {v1}, Lv7;->i(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-static {v0, v10}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 77
    .line 78
    .line 79
    move-result-object v0
    :try_end_4f
    .catchall {:try_start_3f .. :try_end_4f} :catchall_50

    .line 80
    goto :goto_57

    .line 81
    :catchall_50
    move-exception v0

    .line 82
    new-instance v1, Lyh;

    .line 83
    .line 84
    invoke-direct {v1, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    move-object v0, v1

    .line 88
    :goto_57
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    if-eqz v1, :cond_62

    .line 93
    .line 94
    const-string v2, "Failed to open or verify manager APK"

    .line 95
    .line 96
    invoke-static {v13, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    :cond_62
    instance-of v1, v0, Lyh;

    .line 100
    .line 101
    if-nez v1, :cond_67

    .line 102
    .line 103
    move-object v6, v0

    .line 104
    :cond_67
    check-cast v6, Landroid/os/ParcelFileDescriptor;

    .line 105
    .line 106
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 107
    .line 108
    .line 109
    invoke-static {v3, v6}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 110
    .line 111
    .line 112
    goto/16 :goto_65e

    .line 113
    .line 114
    :pswitch_71
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    if-eqz v1, :cond_92

    .line 123
    .line 124
    const-string v2, "org.matrix.vector.ipc.IFrameworkInstallReceiver"

    .line 125
    .line 126
    invoke-interface {v1, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    if-eqz v2, :cond_8b

    .line 131
    .line 132
    instance-of v4, v2, Lmc;

    .line 133
    .line 134
    if-eqz v4, :cond_8b

    .line 135
    .line 136
    move-object v6, v2

    .line 137
    check-cast v6, Lmc;

    .line 138
    .line 139
    goto :goto_92

    .line 140
    :cond_8b
    new-instance v6, Lmc;

    .line 141
    .line 142
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 143
    .line 144
    .line 145
    iput-object v1, v6, Lmc;->a:Landroid/os/IBinder;

    .line 146
    .line 147
    :cond_92
    :goto_92
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    new-instance v1, Ljava/lang/Thread;

    .line 154
    .line 155
    new-instance v2, Lka;

    .line 156
    .line 157
    invoke-direct {v2, v0, v6, v12}, Lka;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    .line 158
    .line 159
    .line 160
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 161
    .line 162
    .line 163
    const-string v0, "vector-framework-install"

    .line 164
    .line 165
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 172
    .line 173
    .line 174
    return v17

    .line 175
    :pswitch_ae
    sget-object v0, Lbi;->d:Lij;

    .line 176
    .line 177
    invoke-virtual {v0}, Lij;->a()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    check-cast v0, Lai;

    .line 182
    .line 183
    iget-byte v0, v0, Lai;->a:B

    .line 184
    .line 185
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 189
    .line 190
    .line 191
    return v17

    .line 192
    :pswitch_bf
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 193
    .line 194
    .line 195
    move-result v0

    .line 196
    if-eqz v0, :cond_c7

    .line 197
    .line 198
    move/from16 v11, v17

    .line 199
    .line 200
    :cond_c7
    :try_start_c7
    const-string v0, "put"

    .line 201
    .line 202
    if-eqz v11, :cond_cc

    .line 203
    .line 204
    move-object v14, v15

    .line 205
    :cond_cc
    invoke-static {v0, v14}, Lkf;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v0
    :try_end_d0
    .catchall {:try_start_c7 .. :try_end_d0} :catchall_d1

    .line 209
    goto :goto_d8

    .line 210
    :catchall_d1
    move-exception v0

    .line 211
    new-instance v1, Lyh;

    .line 212
    .line 213
    invoke-direct {v1, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 214
    .line 215
    .line 216
    move-object v0, v1

    .line 217
    :goto_d8
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    if-eqz v0, :cond_e3

    .line 222
    .line 223
    const-string v1, "setForcedLauncherIcons failed"

    .line 224
    .line 225
    invoke-static {v13, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    .line 227
    .line 228
    :cond_e3
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 229
    .line 230
    .line 231
    goto/16 :goto_65e

    .line 232
    .line 233
    :pswitch_e8
    :try_start_e8
    const-string v0, "get"

    .line 234
    .line 235
    invoke-static {v0, v6}, Lkf;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    if-eqz v0, :cond_f8

    .line 240
    .line 241
    invoke-static {v0}, Lej;->K(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 242
    .line 243
    .line 244
    move-result-object v0

    .line 245
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v6

    .line 249
    :cond_f8
    if-eqz v6, :cond_10e

    .line 250
    .line 251
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 252
    .line 253
    .line 254
    move-result v0

    .line 255
    if-eqz v0, :cond_10e

    .line 256
    .line 257
    const-string v0, "null"

    .line 258
    .line 259
    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    move-result v0

    .line 263
    if-nez v0, :cond_10e

    .line 264
    .line 265
    invoke-virtual {v6, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 266
    .line 267
    .line 268
    move-result v0

    .line 269
    if-eqz v0, :cond_110

    .line 270
    .line 271
    :cond_10e
    move/from16 v11, v17

    .line 272
    .line 273
    :cond_110
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 274
    .line 275
    .line 276
    move-result-object v0
    :try_end_114
    .catchall {:try_start_e8 .. :try_end_114} :catchall_115

    .line 277
    goto :goto_11c

    .line 278
    :catchall_115
    move-exception v0

    .line 279
    new-instance v1, Lyh;

    .line 280
    .line 281
    invoke-direct {v1, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 282
    .line 283
    .line 284
    move-object v0, v1

    .line 285
    :goto_11c
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 286
    .line 287
    instance-of v2, v0, Lyh;

    .line 288
    .line 289
    if-eqz v2, :cond_123

    .line 290
    .line 291
    move-object v0, v1

    .line 292
    :cond_123
    check-cast v0, Ljava/lang/Boolean;

    .line 293
    .line 294
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 295
    .line 296
    .line 297
    move-result v0

    .line 298
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 299
    .line 300
    .line 301
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 302
    .line 303
    .line 304
    goto/16 :goto_65e

    .line 305
    .line 306
    :pswitch_131
    sget-object v0, Lnj;->e:Lsj;

    .line 307
    .line 308
    sget-object v1, Lnj;->a:[Lee;

    .line 309
    .line 310
    aget-object v1, v1, v16

    .line 311
    .line 312
    invoke-virtual {v0, v1}, Lsj;->a(Lee;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    check-cast v0, Landroid/os/IPowerManager;

    .line 317
    .line 318
    if-eqz v0, :cond_142

    .line 319
    .line 320
    invoke-interface {v0, v11, v6, v11}, Landroid/os/IPowerManager;->reboot(ZLjava/lang/String;Z)V

    .line 321
    .line 322
    .line 323
    :cond_142
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 324
    .line 325
    .line 326
    return v17

    .line 327
    :pswitch_146
    sget-object v0, Lorg/matrix/vector/daemon/VectorDaemon;->a:Lorg/matrix/vector/daemon/VectorDaemon;

    .line 328
    .line 329
    const-string v0, "Soft reboot: restarting the primary zygote"

    .line 330
    .line 331
    const-string v1, "VectorDaemon"

    .line 332
    .line 333
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    .line 335
    .line 336
    const-string v0, "crashrecovery.rescue_boot_count"

    .line 337
    .line 338
    const-string v2, "sys.rescue_boot_count"

    .line 339
    .line 340
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v2

    .line 344
    :goto_157
    if-ge v11, v12, :cond_187

    .line 345
    .line 346
    aget-object v4, v2, v11

    .line 347
    .line 348
    :try_start_15b
    invoke-static {v4, v14}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    sget-object v0, Lik;->a:Lik;
    :try_end_160
    .catchall {:try_start_15b .. :try_end_160} :catchall_161

    .line 352
    .line 353
    goto :goto_168

    .line 354
    :catchall_161
    move-exception v0

    .line 355
    new-instance v5, Lyh;

    .line 356
    .line 357
    invoke-direct {v5, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 358
    .line 359
    .line 360
    move-object v0, v5

    .line 361
    :goto_168
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    if-eqz v0, :cond_184

    .line 366
    .line 367
    new-instance v5, Ljava/lang/StringBuilder;

    .line 368
    .line 369
    const-string v6, "Could not clear `"

    .line 370
    .line 371
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    const-string v4, "` before restarting"

    .line 378
    .line 379
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    .line 381
    .line 382
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v4

    .line 386
    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 387
    .line 388
    .line 389
    :cond_184
    add-int/lit8 v11, v11, 0x1

    .line 390
    .line 391
    goto :goto_157

    .line 392
    :cond_187
    const-string v0, "ctl.restart"

    .line 393
    .line 394
    const-string v1, "zygote"

    .line 395
    .line 396
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 400
    .line 401
    .line 402
    goto/16 :goto_65e

    .line 403
    .line 404
    :pswitch_193
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 409
    .line 410
    .line 411
    sget-object v2, Lzg;->a:Ly7;

    .line 412
    .line 413
    :try_start_19c
    invoke-virtual {v2, v1}, Ly7;->b(Ljava/lang/String;)Z

    .line 414
    .line 415
    .line 416
    move-result v0

    .line 417
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 418
    .line 419
    .line 420
    move-result-object v0
    :try_end_1a4
    .catchall {:try_start_19c .. :try_end_1a4} :catchall_1a5

    .line 421
    goto :goto_1ac

    .line 422
    :catchall_1a5
    move-exception v0

    .line 423
    new-instance v4, Lyh;

    .line 424
    .line 425
    invoke-direct {v4, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 426
    .line 427
    .line 428
    move-object v0, v4

    .line 429
    :goto_1ac
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 430
    .line 431
    .line 432
    move-result-object v0

    .line 433
    const-string v4, "VectorOptimizer"

    .line 434
    .line 435
    if-eqz v0, :cond_1bd

    .line 436
    .line 437
    const-string v5, "Failed to clear profiles for "

    .line 438
    .line 439
    invoke-virtual {v5, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 440
    .line 441
    .line 442
    move-result-object v5

    .line 443
    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 444
    .line 445
    .line 446
    :cond_1bd
    :try_start_1bd
    invoke-virtual {v2, v1}, Ly7;->d(Ljava/lang/String;)Z

    .line 447
    .line 448
    .line 449
    move-result v0

    .line 450
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 451
    .line 452
    .line 453
    move-result-object v0
    :try_end_1c5
    .catchall {:try_start_1bd .. :try_end_1c5} :catchall_1c6

    .line 454
    goto :goto_1cd

    .line 455
    :catchall_1c6
    move-exception v0

    .line 456
    new-instance v2, Lyh;

    .line 457
    .line 458
    invoke-direct {v2, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 459
    .line 460
    .line 461
    move-object v0, v2

    .line 462
    :goto_1cd
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 463
    .line 464
    .line 465
    move-result-object v2

    .line 466
    if-eqz v2, :cond_1dc

    .line 467
    .line 468
    const-string v5, "Failed to optimize "

    .line 469
    .line 470
    invoke-virtual {v5, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 471
    .line 472
    .line 473
    move-result-object v1

    .line 474
    invoke-static {v4, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 475
    .line 476
    .line 477
    :cond_1dc
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 478
    .line 479
    instance-of v2, v0, Lyh;

    .line 480
    .line 481
    if-eqz v2, :cond_1e3

    .line 482
    .line 483
    move-object v0, v1

    .line 484
    :cond_1e3
    check-cast v0, Ljava/lang/Boolean;

    .line 485
    .line 486
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 487
    .line 488
    .line 489
    move-result v0

    .line 490
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 491
    .line 492
    .line 493
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 494
    .line 495
    .line 496
    goto/16 :goto_65e

    .line 497
    .line 498
    :pswitch_1f1
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 499
    .line 500
    .line 501
    move-result-object v5

    .line 502
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 503
    .line 504
    .line 505
    move-result v6

    .line 506
    const-string v1, " for user "

    .line 507
    .line 508
    const-string v0, "install-existing of "

    .line 509
    .line 510
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 511
    .line 512
    .line 513
    invoke-static {}, Lnj;->b()Landroid/content/pm/IPackageManager;

    .line 514
    .line 515
    .line 516
    move-result-object v4

    .line 517
    if-eqz v4, :cond_272

    .line 518
    .line 519
    :try_start_206
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 520
    .line 521
    const/16 v7, 0x1d

    .line 522
    .line 523
    if-lt v2, v7, :cond_214

    .line 524
    .line 525
    const/4 v8, 0x4

    .line 526
    const/4 v9, 0x0

    .line 527
    const/4 v7, 0x0

    .line 528
    invoke-interface/range {v4 .. v9}, Landroid/content/pm/IPackageManager;->installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;)I

    .line 529
    .line 530
    .line 531
    move-result v2

    .line 532
    goto :goto_219

    .line 533
    :cond_214
    const/4 v2, 0x4

    .line 534
    invoke-interface {v4, v5, v6, v11, v2}, Landroid/content/pm/IPackageManager;->installExistingPackageAsUser(Ljava/lang/String;III)I

    .line 535
    .line 536
    .line 537
    move-result v2

    .line 538
    :goto_219
    move/from16 v4, v17

    .line 539
    .line 540
    if-eq v2, v4, :cond_23b

    .line 541
    .line 542
    new-instance v4, Ljava/lang/StringBuilder;

    .line 543
    .line 544
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 545
    .line 546
    .line 547
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    .line 549
    .line 550
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    .line 552
    .line 553
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 554
    .line 555
    .line 556
    const-string v0, " answered "

    .line 557
    .line 558
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    .line 560
    .line 561
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 562
    .line 563
    .line 564
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 565
    .line 566
    .line 567
    move-result-object v0

    .line 568
    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    .line 570
    .line 571
    goto :goto_23c

    .line 572
    :cond_23b
    const/4 v11, 0x1

    .line 573
    :goto_23c
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 574
    .line 575
    .line 576
    move-result-object v0
    :try_end_240
    .catchall {:try_start_206 .. :try_end_240} :catchall_241

    .line 577
    goto :goto_248

    .line 578
    :catchall_241
    move-exception v0

    .line 579
    new-instance v2, Lyh;

    .line 580
    .line 581
    invoke-direct {v2, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 582
    .line 583
    .line 584
    move-object v0, v2

    .line 585
    :goto_248
    invoke-static {v0}, Lzh;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 586
    .line 587
    .line 588
    move-result-object v2

    .line 589
    if-eqz v2, :cond_265

    .line 590
    .line 591
    new-instance v4, Ljava/lang/StringBuilder;

    .line 592
    .line 593
    const-string v7, "Failed to install "

    .line 594
    .line 595
    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 599
    .line 600
    .line 601
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 602
    .line 603
    .line 604
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 605
    .line 606
    .line 607
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v1

    .line 611
    invoke-static {v13, v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 612
    .line 613
    .line 614
    :cond_265
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 615
    .line 616
    instance-of v2, v0, Lyh;

    .line 617
    .line 618
    if-eqz v2, :cond_26c

    .line 619
    .line 620
    move-object v0, v1

    .line 621
    :cond_26c
    check-cast v0, Ljava/lang/Boolean;

    .line 622
    .line 623
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 624
    .line 625
    .line 626
    move-result v11

    .line 627
    :cond_272
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 628
    .line 629
    .line 630
    invoke-virtual {v3, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 631
    .line 632
    .line 633
    :goto_278
    const/16 v17, 0x1

    .line 634
    .line 635
    goto/16 :goto_65e

    .line 636
    .line 637
    :pswitch_27c
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 638
    .line 639
    .line 640
    move-result-object v1

    .line 641
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 642
    .line 643
    .line 644
    move-result v2

    .line 645
    invoke-virtual {v0, v2, v1}, Lqc;->f(ILjava/lang/String;)Z

    .line 646
    .line 647
    .line 648
    move-result v0

    .line 649
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 650
    .line 651
    .line 652
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 653
    .line 654
    .line 655
    const/16 v17, 0x1

    .line 656
    .line 657
    return v17

    .line 658
    :pswitch_291
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 659
    .line 660
    .line 661
    move-result-object v0

    .line 662
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 663
    .line 664
    .line 665
    move-result v1

    .line 666
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 667
    .line 668
    .line 669
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 670
    .line 671
    .line 672
    move-result-object v2

    .line 673
    if-eqz v2, :cond_2a5

    .line 674
    .line 675
    invoke-interface {v2, v0, v1}, Landroid/app/IActivityManager;->forceStopPackage(Ljava/lang/String;I)V

    .line 676
    .line 677
    .line 678
    :cond_2a5
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 679
    .line 680
    .line 681
    return v17

    .line 682
    :pswitch_2a9
    sget-object v0, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 683
    .line 684
    invoke-static {v2, v0}, Lll;->q(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 685
    .line 686
    .line 687
    move-result-object v0

    .line 688
    check-cast v0, Landroid/content/Intent;

    .line 689
    .line 690
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 691
    .line 692
    .line 693
    move-result v1

    .line 694
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 695
    .line 696
    .line 697
    move-result v2

    .line 698
    if-eqz v2, :cond_2bc

    .line 699
    .line 700
    const/4 v11, 0x1

    .line 701
    :cond_2bc
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 702
    .line 703
    .line 704
    if-nez v11, :cond_2fe

    .line 705
    .line 706
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 707
    .line 708
    .line 709
    move-result-object v2

    .line 710
    if-eqz v2, :cond_2cc

    .line 711
    .line 712
    invoke-interface {v2}, Landroid/app/IActivityManager;->getCurrentUser()Landroid/content/pm/UserInfo;

    .line 713
    .line 714
    .line 715
    move-result-object v2

    .line 716
    goto :goto_2cd

    .line 717
    :cond_2cc
    move-object v2, v6

    .line 718
    :goto_2cd
    invoke-static {}, Lnj;->c()Landroid/os/IUserManager;

    .line 719
    .line 720
    .line 721
    move-result-object v4

    .line 722
    if-eqz v4, :cond_2dc

    .line 723
    .line 724
    invoke-interface {v4, v1}, Landroid/os/IUserManager;->getProfileParent(I)Landroid/content/pm/UserInfo;

    .line 725
    .line 726
    .line 727
    move-result-object v4

    .line 728
    if-eqz v4, :cond_2dc

    .line 729
    .line 730
    iget v4, v4, Landroid/content/pm/UserInfo;->id:I

    .line 731
    .line 732
    goto :goto_2dd

    .line 733
    :cond_2dc
    move v4, v1

    .line 734
    :goto_2dd
    if-eqz v2, :cond_2fe

    .line 735
    .line 736
    iget v2, v2, Landroid/content/pm/UserInfo;->id:I

    .line 737
    .line 738
    if-eq v2, v4, :cond_2fe

    .line 739
    .line 740
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 741
    .line 742
    .line 743
    move-result-object v2

    .line 744
    if-eqz v2, :cond_2ef

    .line 745
    .line 746
    invoke-interface {v2, v4}, Landroid/app/IActivityManager;->switchUser(I)Z

    .line 747
    .line 748
    .line 749
    move-result v2

    .line 750
    if-eqz v2, :cond_309

    .line 751
    .line 752
    :cond_2ef
    const-string v2, "window"

    .line 753
    .line 754
    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 755
    .line 756
    .line 757
    move-result-object v2

    .line 758
    invoke-static {v2}, Landroid/view/IWindowManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindowManager;

    .line 759
    .line 760
    .line 761
    move-result-object v2

    .line 762
    if-eqz v2, :cond_2fe

    .line 763
    .line 764
    invoke-interface {v2, v6}, Landroid/view/IWindowManager;->lockNow(Landroid/os/Bundle;)V

    .line 765
    .line 766
    .line 767
    :cond_2fe
    invoke-static {}, Lnj;->a()Landroid/app/IActivityManager;

    .line 768
    .line 769
    .line 770
    move-result-object v2

    .line 771
    if-eqz v2, :cond_309

    .line 772
    .line 773
    invoke-static {v2, v0, v1}, Loj;->l(Landroid/app/IActivityManager;Landroid/content/Intent;I)I

    .line 774
    .line 775
    .line 776
    move-result v10

    .line 777
    goto :goto_30a

    .line 778
    :cond_309
    const/4 v10, -0x1

    .line 779
    :goto_30a
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 780
    .line 781
    .line 782
    invoke-virtual {v3, v10}, Landroid/os/Parcel;->writeInt(I)V

    .line 783
    .line 784
    .line 785
    const/16 v17, 0x1

    .line 786
    .line 787
    return v17

    .line 788
    :pswitch_313
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 789
    .line 790
    .line 791
    move-result v0

    .line 792
    invoke-static {}, Lnj;->c()Landroid/os/IUserManager;

    .line 793
    .line 794
    .line 795
    move-result-object v1

    .line 796
    if-eqz v1, :cond_351

    .line 797
    .line 798
    :try_start_31d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 799
    .line 800
    .line 801
    move-result-object v2

    .line 802
    const-string v4, "getUserIcon"

    .line 803
    .line 804
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 805
    .line 806
    filled-new-array {v5}, [Ljava/lang/Class;

    .line 807
    .line 808
    .line 809
    move-result-object v5

    .line 810
    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 811
    .line 812
    .line 813
    move-result-object v2

    .line 814
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 815
    .line 816
    .line 817
    move-result-object v0

    .line 818
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 819
    .line 820
    .line 821
    move-result-object v0

    .line 822
    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 823
    .line 824
    .line 825
    move-result-object v0

    .line 826
    instance-of v1, v0, Landroid/os/ParcelFileDescriptor;

    .line 827
    .line 828
    if-eqz v1, :cond_340

    .line 829
    .line 830
    check-cast v0, Landroid/os/ParcelFileDescriptor;
    :try_end_33f
    .catchall {:try_start_31d .. :try_end_33f} :catchall_342

    .line 831
    .line 832
    goto :goto_349

    .line 833
    :cond_340
    move-object v0, v6

    .line 834
    goto :goto_349

    .line 835
    :catchall_342
    move-exception v0

    .line 836
    new-instance v1, Lyh;

    .line 837
    .line 838
    invoke-direct {v1, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 839
    .line 840
    .line 841
    move-object v0, v1

    .line 842
    :goto_349
    nop

    .line 843
    instance-of v1, v0, Lyh;

    .line 844
    .line 845
    if-nez v1, :cond_34f

    .line 846
    .line 847
    move-object v6, v0

    .line 848
    :cond_34f
    check-cast v6, Landroid/os/ParcelFileDescriptor;

    .line 849
    .line 850
    :cond_351
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 851
    .line 852
    .line 853
    invoke-static {v3, v6}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 854
    .line 855
    .line 856
    goto/16 :goto_278

    .line 857
    .line 858
    :pswitch_359
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 863
    .line 864
    .line 865
    invoke-static {}, Lnj;->b()Landroid/content/pm/IPackageManager;

    .line 866
    .line 867
    .line 868
    move-result-object v1

    .line 869
    if-nez v1, :cond_36a

    .line 870
    .line 871
    new-array v0, v11, [I

    .line 872
    .line 873
    goto/16 :goto_3da

    .line 874
    .line 875
    :cond_36a
    invoke-static {}, Lnj;->c()Landroid/os/IUserManager;

    .line 876
    .line 877
    .line 878
    move-result-object v2

    .line 879
    if-eqz v2, :cond_3d8

    .line 880
    .line 881
    invoke-static {v2}, Lil;->b(Landroid/os/IUserManager;)Ljava/util/ArrayList;

    .line 882
    .line 883
    .line 884
    move-result-object v2

    .line 885
    new-instance v4, Ljava/util/ArrayList;

    .line 886
    .line 887
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 888
    .line 889
    .line 890
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 891
    .line 892
    .line 893
    move-result v5

    .line 894
    move v6, v11

    .line 895
    :cond_37e
    :goto_37e
    if-ge v6, v5, :cond_395

    .line 896
    .line 897
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 898
    .line 899
    .line 900
    move-result-object v7

    .line 901
    add-int/lit8 v6, v6, 0x1

    .line 902
    .line 903
    move-object v8, v7

    .line 904
    check-cast v8, Landroid/content/pm/UserInfo;

    .line 905
    .line 906
    iget v8, v8, Landroid/content/pm/UserInfo;->id:I

    .line 907
    .line 908
    invoke-static {v1, v0, v8}, Loj;->i(Landroid/content/pm/IPackageManager;Ljava/lang/String;I)Z

    .line 909
    .line 910
    .line 911
    move-result v8

    .line 912
    if-eqz v8, :cond_37e

    .line 913
    .line 914
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 915
    .line 916
    .line 917
    goto :goto_37e

    .line 918
    :cond_395
    new-instance v0, Ljava/util/ArrayList;

    .line 919
    .line 920
    invoke-static {v4}, Li3;->p(Ljava/lang/Iterable;)I

    .line 921
    .line 922
    .line 923
    move-result v1

    .line 924
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 925
    .line 926
    .line 927
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 928
    .line 929
    .line 930
    move-result v1

    .line 931
    move v2, v11

    .line 932
    :goto_3a3
    if-ge v2, v1, :cond_3b7

    .line 933
    .line 934
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 935
    .line 936
    .line 937
    move-result-object v5

    .line 938
    add-int/lit8 v2, v2, 0x1

    .line 939
    .line 940
    check-cast v5, Landroid/content/pm/UserInfo;

    .line 941
    .line 942
    iget v5, v5, Landroid/content/pm/UserInfo;->id:I

    .line 943
    .line 944
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 945
    .line 946
    .line 947
    move-result-object v5

    .line 948
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 949
    .line 950
    .line 951
    goto :goto_3a3

    .line 952
    :cond_3b7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 953
    .line 954
    .line 955
    move-result v1

    .line 956
    new-array v1, v1, [I

    .line 957
    .line 958
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 959
    .line 960
    .line 961
    move-result v2

    .line 962
    move v4, v11

    .line 963
    :goto_3c2
    if-ge v4, v2, :cond_3d6

    .line 964
    .line 965
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 966
    .line 967
    .line 968
    move-result-object v5

    .line 969
    add-int/lit8 v4, v4, 0x1

    .line 970
    .line 971
    check-cast v5, Ljava/lang/Number;

    .line 972
    .line 973
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    .line 974
    .line 975
    .line 976
    move-result v5

    .line 977
    add-int/lit8 v6, v11, 0x1

    .line 978
    .line 979
    aput v5, v1, v11

    .line 980
    .line 981
    move v11, v6

    .line 982
    goto :goto_3c2

    .line 983
    :cond_3d6
    move-object v0, v1

    .line 984
    goto :goto_3da

    .line 985
    :cond_3d8
    new-array v0, v11, [I

    .line 986
    .line 987
    :goto_3da
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 988
    .line 989
    .line 990
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 991
    .line 992
    .line 993
    const/16 v17, 0x1

    .line 994
    .line 995
    return v17

    .line 996
    :pswitch_3e3
    invoke-static {}, Lnj;->c()Landroid/os/IUserManager;

    .line 997
    .line 998
    .line 999
    move-result-object v0

    .line 1000
    if-eqz v0, :cond_416

    .line 1001
    .line 1002
    invoke-static {v0}, Lil;->b(Landroid/os/IUserManager;)Ljava/util/ArrayList;

    .line 1003
    .line 1004
    .line 1005
    move-result-object v0

    .line 1006
    new-instance v4, Ljava/util/ArrayList;

    .line 1007
    .line 1008
    invoke-static {v0}, Li3;->p(Ljava/lang/Iterable;)I

    .line 1009
    .line 1010
    .line 1011
    move-result v1

    .line 1012
    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1013
    .line 1014
    .line 1015
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1016
    .line 1017
    .line 1018
    move-result v1

    .line 1019
    move v2, v11

    .line 1020
    :goto_3fb
    if-ge v2, v1, :cond_416

    .line 1021
    .line 1022
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1023
    .line 1024
    .line 1025
    move-result-object v5

    .line 1026
    add-int/lit8 v2, v2, 0x1

    .line 1027
    .line 1028
    check-cast v5, Landroid/content/pm/UserInfo;

    .line 1029
    .line 1030
    new-instance v6, Le9;

    .line 1031
    .line 1032
    invoke-direct {v6, v11}, Le9;-><init>(B)V

    .line 1033
    .line 1034
    .line 1035
    iget v7, v5, Landroid/content/pm/UserInfo;->id:I

    .line 1036
    .line 1037
    iput v7, v6, Le9;->d:I

    .line 1038
    .line 1039
    iget-object v5, v5, Landroid/content/pm/UserInfo;->name:Ljava/lang/String;

    .line 1040
    .line 1041
    iput-object v5, v6, Le9;->c:Ljava/lang/String;

    .line 1042
    .line 1043
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1044
    .line 1045
    .line 1046
    goto :goto_3fb

    .line 1047
    :cond_416
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1048
    .line 1049
    .line 1050
    invoke-static {v3, v4}, Lll;->r(Landroid/os/Parcel;Ljava/util/List;)V

    .line 1051
    .line 1052
    .line 1053
    const/16 v17, 0x1

    .line 1054
    .line 1055
    return v17

    .line 1056
    :pswitch_41f
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1057
    .line 1058
    invoke-static {v2, v1}, Lll;->q(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v1

    .line 1062
    check-cast v1, Landroid/content/Intent;

    .line 1063
    .line 1064
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1065
    .line 1066
    .line 1067
    move-result v4

    .line 1068
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1069
    .line 1070
    .line 1071
    move-result v2

    .line 1072
    invoke-virtual {v0, v1, v4, v2}, Lqc;->c(Landroid/content/Intent;II)Ldh;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v0

    .line 1076
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1077
    .line 1078
    .line 1079
    invoke-static {v3, v0}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1080
    .line 1081
    .line 1082
    return v17

    .line 1083
    :pswitch_43a
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1084
    .line 1085
    .line 1086
    move-result v0

    .line 1087
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1088
    .line 1089
    .line 1090
    move-result v1

    .line 1091
    if-eqz v1, :cond_445

    .line 1092
    .line 1093
    const/4 v11, 0x1

    .line 1094
    :cond_445
    new-instance v1, Ldh;

    .line 1095
    .line 1096
    invoke-static {}, Lnj;->b()Landroid/content/pm/IPackageManager;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v2

    .line 1100
    if-eqz v2, :cond_451

    .line 1101
    .line 1102
    invoke-static {v2, v0, v11}, Loj;->b(Landroid/content/pm/IPackageManager;IZ)Ljava/util/List;

    .line 1103
    .line 1104
    .line 1105
    move-result-object v4

    .line 1106
    :cond_451
    invoke-direct {v1, v4}, Ldh;-><init>(Ljava/util/List;)V

    .line 1107
    .line 1108
    .line 1109
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1110
    .line 1111
    .line 1112
    invoke-static {v3, v1}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1113
    .line 1114
    .line 1115
    const/16 v17, 0x1

    .line 1116
    .line 1117
    return v17

    .line 1118
    :pswitch_45d
    sget-object v0, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1119
    .line 1120
    invoke-static {v2, v0}, Lll;->q(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v0

    .line 1124
    check-cast v0, Landroid/os/ParcelFileDescriptor;

    .line 1125
    .line 1126
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1127
    .line 1128
    .line 1129
    sget-object v1, Lma;->a:Lma;

    .line 1130
    .line 1131
    invoke-static {v0}, Lma;->e(Landroid/os/ParcelFileDescriptor;)V

    .line 1132
    .line 1133
    .line 1134
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1135
    .line 1136
    .line 1137
    return v17

    .line 1138
    :pswitch_471
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1139
    .line 1140
    .line 1141
    move-result v0

    .line 1142
    if-eqz v0, :cond_479

    .line 1143
    .line 1144
    move/from16 v11, v17

    .line 1145
    .line 1146
    :cond_479
    sget-object v0, Lorg/matrix/vector/daemon/env/LogcatMonitor;->a:Lorg/matrix/vector/daemon/env/LogcatMonitor;

    .line 1147
    .line 1148
    if-eqz v11, :cond_47e

    .line 1149
    .line 1150
    move-object v5, v7

    .line 1151
    :cond_47e
    invoke-static {v8, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    .line 1153
    .line 1154
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1155
    .line 1156
    .line 1157
    return v17

    .line 1158
    :pswitch_485
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1159
    .line 1160
    .line 1161
    move-result v0

    .line 1162
    if-eqz v0, :cond_48c

    .line 1163
    .line 1164
    const/4 v11, 0x1

    .line 1165
    :cond_48c
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1166
    .line 1167
    .line 1168
    move-result-object v0

    .line 1169
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1170
    .line 1171
    .line 1172
    sget-object v1, Lma;->a:Lma;

    .line 1173
    .line 1174
    invoke-static {v11}, Lma;->k(Z)Ljava/util/List;

    .line 1175
    .line 1176
    .line 1177
    move-result-object v1

    .line 1178
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1179
    .line 1180
    .line 1181
    move-result v1

    .line 1182
    if-eqz v1, :cond_4ab

    .line 1183
    .line 1184
    sget-object v1, Lma;->c:Ljava/io/File;

    .line 1185
    .line 1186
    invoke-static {v1, v0}, Lva;->x(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 1187
    .line 1188
    .line 1189
    move-result-object v0

    .line 1190
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 1191
    .line 1192
    .line 1193
    move-result v1

    .line 1194
    if-nez v1, :cond_4ac

    .line 1195
    .line 1196
    :cond_4ab
    move-object v0, v6

    .line 1197
    :cond_4ac
    if-eqz v0, :cond_4b2

    .line 1198
    .line 1199
    invoke-static {v0, v10}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v6

    .line 1203
    :cond_4b2
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1204
    .line 1205
    .line 1206
    invoke-static {v3, v6}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1207
    .line 1208
    .line 1209
    const/16 v17, 0x1

    .line 1210
    .line 1211
    return v17

    .line 1212
    :pswitch_4bb
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1213
    .line 1214
    .line 1215
    move-result v0

    .line 1216
    if-eqz v0, :cond_4c3

    .line 1217
    .line 1218
    move/from16 v11, v17

    .line 1219
    .line 1220
    :cond_4c3
    sget-object v0, Lma;->a:Lma;

    .line 1221
    .line 1222
    invoke-static {v11}, Lma;->k(Z)Ljava/util/List;

    .line 1223
    .line 1224
    .line 1225
    move-result-object v0

    .line 1226
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1227
    .line 1228
    .line 1229
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1230
    .line 1231
    .line 1232
    return v17

    .line 1233
    :pswitch_4d0
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1234
    .line 1235
    .line 1236
    move-result v0

    .line 1237
    if-eqz v0, :cond_4d7

    .line 1238
    .line 1239
    const/4 v11, 0x1

    .line 1240
    :cond_4d7
    if-nez v11, :cond_4eb

    .line 1241
    .line 1242
    sget-object v0, Lorg/matrix/vector/daemon/env/LogcatMonitor;->a:Lorg/matrix/vector/daemon/env/LogcatMonitor;

    .line 1243
    .line 1244
    sget v0, Lorg/matrix/vector/daemon/env/LogcatMonitor;->b:I

    .line 1245
    .line 1246
    const/4 v1, -0x1

    .line 1247
    if-ne v0, v1, :cond_4e3

    .line 1248
    .line 1249
    invoke-static {v8, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    .line 1251
    .line 1252
    :cond_4e3
    sget v0, Lorg/matrix/vector/daemon/env/LogcatMonitor;->c:I

    .line 1253
    .line 1254
    if-ne v0, v1, :cond_4ec

    .line 1255
    .line 1256
    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    .line 1258
    .line 1259
    goto :goto_4ec

    .line 1260
    :cond_4eb
    const/4 v1, -0x1

    .line 1261
    :cond_4ec
    :goto_4ec
    const-string v0, "/proc/self/fd"

    .line 1262
    .line 1263
    if-eqz v11, :cond_504

    .line 1264
    .line 1265
    sget-object v2, Lorg/matrix/vector/daemon/env/LogcatMonitor;->a:Lorg/matrix/vector/daemon/env/LogcatMonitor;

    .line 1266
    .line 1267
    sget v2, Lorg/matrix/vector/daemon/env/LogcatMonitor;->c:I

    .line 1268
    .line 1269
    if-ne v2, v1, :cond_4f8

    .line 1270
    .line 1271
    move-object v1, v6

    .line 1272
    goto :goto_501

    .line 1273
    :cond_4f8
    new-instance v1, Ljava/io/File;

    .line 1274
    .line 1275
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1276
    .line 1277
    .line 1278
    move-result-object v2

    .line 1279
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1280
    .line 1281
    .line 1282
    :goto_501
    if-eqz v1, :cond_51a

    .line 1283
    .line 1284
    goto :goto_51b

    .line 1285
    :cond_504
    sget-object v1, Lorg/matrix/vector/daemon/env/LogcatMonitor;->a:Lorg/matrix/vector/daemon/env/LogcatMonitor;

    .line 1286
    .line 1287
    sget v1, Lorg/matrix/vector/daemon/env/LogcatMonitor;->b:I

    .line 1288
    .line 1289
    const/4 v2, -0x1

    .line 1290
    if-ne v1, v2, :cond_50d

    .line 1291
    .line 1292
    move-object v2, v6

    .line 1293
    goto :goto_516

    .line 1294
    :cond_50d
    new-instance v2, Ljava/io/File;

    .line 1295
    .line 1296
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1297
    .line 1298
    .line 1299
    move-result-object v1

    .line 1300
    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1301
    .line 1302
    .line 1303
    :goto_516
    if-eqz v2, :cond_51a

    .line 1304
    .line 1305
    move-object v1, v2

    .line 1306
    goto :goto_51b

    .line 1307
    :cond_51a
    move-object v1, v6

    .line 1308
    :goto_51b
    if-eqz v1, :cond_521

    .line 1309
    .line 1310
    invoke-static {v1, v10}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 1311
    .line 1312
    .line 1313
    move-result-object v6

    .line 1314
    :cond_521
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1315
    .line 1316
    .line 1317
    invoke-static {v3, v6}, Lll;->s(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 1318
    .line 1319
    .line 1320
    const/16 v17, 0x1

    .line 1321
    .line 1322
    return v17

    .line 1323
    :pswitch_52a
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1324
    .line 1325
    .line 1326
    move-result v1

    .line 1327
    if-eqz v1, :cond_532

    .line 1328
    .line 1329
    move/from16 v11, v17

    .line 1330
    .line 1331
    :cond_532
    invoke-virtual {v0, v11}, Lqc;->e(Z)V

    .line 1332
    .line 1333
    .line 1334
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1335
    .line 1336
    .line 1337
    return v17

    .line 1338
    :pswitch_539
    invoke-virtual {v0}, Lqc;->b()Z

    .line 1339
    .line 1340
    .line 1341
    move-result v0

    .line 1342
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1343
    .line 1344
    .line 1345
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1346
    .line 1347
    .line 1348
    return v17

    .line 1349
    :pswitch_544
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1350
    .line 1351
    .line 1352
    move-result v1

    .line 1353
    if-eqz v1, :cond_54c

    .line 1354
    .line 1355
    move/from16 v11, v17

    .line 1356
    .line 1357
    :cond_54c
    invoke-virtual {v0, v11}, Lqc;->d(Z)V

    .line 1358
    .line 1359
    .line 1360
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1361
    .line 1362
    .line 1363
    return v17

    .line 1364
    :pswitch_553
    sget-object v0, Ly7;->h:Ly7;

    .line 1365
    .line 1366
    invoke-virtual {v0}, Ly7;->j()Z

    .line 1367
    .line 1368
    .line 1369
    move-result v0

    .line 1370
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1371
    .line 1372
    .line 1373
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1374
    .line 1375
    .line 1376
    return v17

    .line 1377
    :pswitch_560
    sget-object v0, Lp7;->a:Lp7;

    .line 1378
    .line 1379
    sget-object v0, Lp7;->b:Lp8;

    .line 1380
    .line 1381
    iget-object v0, v0, Lp8;->f:Ljava/util/Map;

    .line 1382
    .line 1383
    new-instance v1, Ljava/util/ArrayList;

    .line 1384
    .line 1385
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 1386
    .line 1387
    .line 1388
    move-result v2

    .line 1389
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1390
    .line 1391
    .line 1392
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v0

    .line 1396
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1397
    .line 1398
    .line 1399
    move-result-object v0

    .line 1400
    :goto_577
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1401
    .line 1402
    .line 1403
    move-result v2

    .line 1404
    if-eqz v2, :cond_5a1

    .line 1405
    .line 1406
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1407
    .line 1408
    .line 1409
    move-result-object v2

    .line 1410
    check-cast v2, Ljava/util/Map$Entry;

    .line 1411
    .line 1412
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1413
    .line 1414
    .line 1415
    move-result-object v4

    .line 1416
    check-cast v4, Ljava/lang/String;

    .line 1417
    .line 1418
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v2

    .line 1422
    check-cast v2, Ljava/lang/Number;

    .line 1423
    .line 1424
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 1425
    .line 1426
    .line 1427
    move-result v2

    .line 1428
    new-instance v5, Le9;

    .line 1429
    .line 1430
    const/4 v6, 0x1

    .line 1431
    invoke-direct {v5, v6}, Le9;-><init>(B)V

    .line 1432
    .line 1433
    .line 1434
    iput-object v4, v5, Le9;->c:Ljava/lang/String;

    .line 1435
    .line 1436
    iput v2, v5, Le9;->d:I

    .line 1437
    .line 1438
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1439
    .line 1440
    .line 1441
    goto :goto_577

    .line 1442
    :cond_5a1
    const/4 v6, 0x1

    .line 1443
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1444
    .line 1445
    .line 1446
    invoke-static {v3, v1}, Lll;->r(Landroid/os/Parcel;Ljava/util/List;)V

    .line 1447
    .line 1448
    .line 1449
    return v6

    .line 1450
    :pswitch_5a9
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1451
    .line 1452
    .line 1453
    move-result-object v1

    .line 1454
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1455
    .line 1456
    .line 1457
    move-result v4

    .line 1458
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1459
    .line 1460
    .line 1461
    move-result v0

    .line 1462
    if-eqz v0, :cond_5b9

    .line 1463
    .line 1464
    const/4 v2, 0x1

    .line 1465
    goto :goto_5ba

    .line 1466
    :cond_5b9
    move v2, v11

    .line 1467
    :goto_5ba
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1468
    .line 1469
    .line 1470
    sget-object v0, Leg;->a:Ls8;

    .line 1471
    .line 1472
    invoke-virtual {v1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1473
    .line 1474
    .line 1475
    move-result v0

    .line 1476
    if-nez v0, :cond_656

    .line 1477
    .line 1478
    sget-object v0, Leg;->a:Ls8;

    .line 1479
    .line 1480
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 1481
    .line 1482
    .line 1483
    move-result-object v5

    .line 1484
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1485
    .line 1486
    .line 1487
    :try_start_5ce
    const-string v0, "SELECT mid FROM modules WHERE module_pkg_name = ?"

    .line 1488
    .line 1489
    invoke-virtual {v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 1490
    .line 1491
    .line 1492
    move-result-object v7
    :try_end_5d4
    .catchall {:try_start_5ce .. :try_end_5d4} :catchall_5ec

    .line 1493
    const/4 v8, 0x1

    .line 1494
    :try_start_5d5
    invoke-virtual {v7, v8, v1}, Landroid/database/sqlite/SQLiteProgram;->bindString(ILjava/lang/String;)V

    .line 1495
    .line 1496
    .line 1497
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    .line 1498
    .line 1499
    .line 1500
    move-result-wide v8
    :try_end_5dc
    .catchall {:try_start_5d5 .. :try_end_5dc} :catchall_5e4

    .line 1501
    :try_start_5dc
    invoke-interface {v7}, Ljava/io/Closeable;->close()V

    .line 1502
    .line 1503
    .line 1504
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1505
    .line 1506
    .line 1507
    move-result-object v0
    :try_end_5e3
    .catchall {:try_start_5dc .. :try_end_5e3} :catchall_5ec

    .line 1508
    goto :goto_5f3

    .line 1509
    :catchall_5e4
    move-exception v0

    .line 1510
    move-object v8, v0

    .line 1511
    :try_start_5e6
    throw v8
    :try_end_5e7
    .catchall {:try_start_5e6 .. :try_end_5e7} :catchall_5e7

    .line 1512
    :catchall_5e7
    move-exception v0

    .line 1513
    :try_start_5e8
    invoke-static {v7, v8}, Lj6;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1514
    .line 1515
    .line 1516
    throw v0
    :try_end_5ec
    .catchall {:try_start_5e8 .. :try_end_5ec} :catchall_5ec

    .line 1517
    :catchall_5ec
    move-exception v0

    .line 1518
    new-instance v7, Lyh;

    .line 1519
    .line 1520
    invoke-direct {v7, v0}, Lyh;-><init>(Ljava/lang/Throwable;)V

    .line 1521
    .line 1522
    .line 1523
    move-object v0, v7

    .line 1524
    :goto_5f3
    nop

    .line 1525
    instance-of v7, v0, Lyh;

    .line 1526
    .line 1527
    if-eqz v7, :cond_5f9

    .line 1528
    .line 1529
    move-object v0, v6

    .line 1530
    :cond_5f9
    check-cast v0, Ljava/lang/Long;

    .line 1531
    .line 1532
    if-eqz v0, :cond_656

    .line 1533
    .line 1534
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 1535
    .line 1536
    .line 1537
    move-result-wide v7

    .line 1538
    const-string v9, "auto_include"

    .line 1539
    .line 1540
    if-eqz v2, :cond_63f

    .line 1541
    .line 1542
    new-instance v2, Landroid/content/ContentValues;

    .line 1543
    .line 1544
    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1545
    .line 1546
    .line 1547
    const-string v7, "mid"

    .line 1548
    .line 1549
    invoke-virtual {v2, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1550
    .line 1551
    .line 1552
    const-string v0, "user_id"

    .line 1553
    .line 1554
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1555
    .line 1556
    .line 1557
    move-result-object v7

    .line 1558
    invoke-virtual {v2, v0, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1559
    .line 1560
    .line 1561
    const/4 v0, 0x5

    .line 1562
    invoke-virtual {v5, v9, v6, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 1563
    .line 1564
    .line 1565
    move-result-wide v5

    .line 1566
    const-wide/16 v7, -0x1

    .line 1567
    .line 1568
    cmp-long v0, v5, v7

    .line 1569
    .line 1570
    if-nez v0, :cond_650

    .line 1571
    .line 1572
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1573
    .line 1574
    const-string v2, "Failed to store include-new-apps for "

    .line 1575
    .line 1576
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1577
    .line 1578
    .line 1579
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1580
    .line 1581
    .line 1582
    const-string v1, " in user "

    .line 1583
    .line 1584
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    .line 1586
    .line 1587
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1588
    .line 1589
    .line 1590
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1591
    .line 1592
    .line 1593
    move-result-object v0

    .line 1594
    const-string v1, "VectorModuleDatabase"

    .line 1595
    .line 1596
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    .line 1598
    .line 1599
    goto :goto_656

    .line 1600
    :cond_63f
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 1601
    .line 1602
    .line 1603
    move-result-object v0

    .line 1604
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v1

    .line 1608
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 1609
    .line 1610
    .line 1611
    move-result-object v0

    .line 1612
    const-string v1, "mid = ? AND user_id = ?"

    .line 1613
    .line 1614
    invoke-virtual {v5, v9, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1615
    .line 1616
    .line 1617
    :cond_650
    sget-object v0, Lp7;->a:Lp7;

    .line 1618
    .line 1619
    invoke-static {}, Lp7;->j()V

    .line 1620
    .line 1621
    .line 1622
    const/4 v11, 0x1

    .line 1623
    :cond_656
    :goto_656
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1624
    .line 1625
    .line 1626
    invoke-virtual {v3, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 1627
    .line 1628
    .line 1629
    goto/16 :goto_278

    .line 1630
    .line 1631
    :goto_65e
    return v17

    .line 1632
    :pswitch_65f
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1633
    .line 1634
    .line 1635
    move-result-object v0

    .line 1636
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1637
    .line 1638
    .line 1639
    move-result v1

    .line 1640
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1641
    .line 1642
    .line 1643
    sget-object v2, Leg;->a:Ls8;

    .line 1644
    .line 1645
    invoke-virtual {v0, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1646
    .line 1647
    .line 1648
    move-result v2

    .line 1649
    if-nez v2, :cond_68d

    .line 1650
    .line 1651
    sget-object v2, Leg;->a:Ls8;

    .line 1652
    .line 1653
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v2

    .line 1657
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1658
    .line 1659
    .line 1660
    move-result-object v1

    .line 1661
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 1662
    .line 1663
    .line 1664
    move-result-object v0

    .line 1665
    const-string v1, "SELECT 1 FROM auto_include a\nJOIN modules m ON m.mid = a.mid\nWHERE m.module_pkg_name = ? AND a.user_id = ?"

    .line 1666
    .line 1667
    invoke-virtual {v2, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 1668
    .line 1669
    .line 1670
    move-result-object v1

    .line 1671
    :try_start_686
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1672
    .line 1673
    .line 1674
    move-result v11
    :try_end_68a
    .catchall {:try_start_686 .. :try_end_68a} :catchall_696

    .line 1675
    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    .line 1676
    .line 1677
    .line 1678
    :cond_68d
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1679
    .line 1680
    .line 1681
    invoke-virtual {v3, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 1682
    .line 1683
    .line 1684
    const/16 v17, 0x1

    .line 1685
    .line 1686
    return v17

    .line 1687
    :catchall_696
    move-exception v0

    .line 1688
    move-object v2, v0

    .line 1689
    :try_start_698
    throw v2
    :try_end_699
    .catchall {:try_start_698 .. :try_end_699} :catchall_699

    .line 1690
    :catchall_699
    move-exception v0

    .line 1691
    invoke-static {v1, v2}, Lj6;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1692
    .line 1693
    .line 1694
    throw v0

    .line 1695
    :pswitch_69e
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1696
    .line 1697
    .line 1698
    move-result-object v0

    .line 1699
    sget-object v1, Ldi;->d:Lj9;

    .line 1700
    .line 1701
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1702
    .line 1703
    .line 1704
    move-result-object v1

    .line 1705
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1706
    .line 1707
    .line 1708
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1709
    .line 1710
    .line 1711
    invoke-static {v0, v1}, Leg;->k(Ljava/lang/String;Ljava/util/ArrayList;)Z

    .line 1712
    .line 1713
    .line 1714
    move-result v0

    .line 1715
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1716
    .line 1717
    .line 1718
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1719
    .line 1720
    .line 1721
    const/16 v17, 0x1

    .line 1722
    .line 1723
    return v17

    .line 1724
    :pswitch_6bb
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1725
    .line 1726
    .line 1727
    move-result-object v0

    .line 1728
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1729
    .line 1730
    .line 1731
    invoke-static {v0}, Leg;->f(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 1732
    .line 1733
    .line 1734
    move-result-object v0

    .line 1735
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1736
    .line 1737
    .line 1738
    invoke-static {v3, v0}, Lll;->r(Landroid/os/Parcel;Ljava/util/List;)V

    .line 1739
    .line 1740
    .line 1741
    return v17

    .line 1742
    :pswitch_6cd
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1743
    .line 1744
    .line 1745
    move-result-object v0

    .line 1746
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 1747
    .line 1748
    .line 1749
    move-result v1

    .line 1750
    if-eqz v1, :cond_6d8

    .line 1751
    .line 1752
    const/4 v11, 0x1

    .line 1753
    :cond_6d8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1754
    .line 1755
    .line 1756
    if-eqz v11, :cond_6e2

    .line 1757
    .line 1758
    invoke-static {v0}, Leg;->b(Ljava/lang/String;)Z

    .line 1759
    .line 1760
    .line 1761
    move-result v0

    .line 1762
    goto :goto_6e6

    .line 1763
    :cond_6e2
    invoke-static {v0}, Leg;->a(Ljava/lang/String;)Z

    .line 1764
    .line 1765
    .line 1766
    move-result v0

    .line 1767
    :goto_6e6
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1768
    .line 1769
    .line 1770
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1771
    .line 1772
    .line 1773
    const/16 v17, 0x1

    .line 1774
    .line 1775
    return v17

    .line 1776
    :pswitch_6ef
    invoke-virtual {v0}, Lqc;->a()Ljava/util/List;

    .line 1777
    .line 1778
    .line 1779
    move-result-object v0

    .line 1780
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1781
    .line 1782
    .line 1783
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 1784
    .line 1785
    .line 1786
    return v17

    .line 1787
    :pswitch_6fa
    const-string v0, "dalvik.vm.dex2oat-flags"

    .line 1788
    .line 1789
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 1790
    .line 1791
    .line 1792
    move-result-object v0

    .line 1793
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1794
    .line 1795
    .line 1796
    const-string v1, "--inline-max-code-units=0"

    .line 1797
    .line 1798
    invoke-static {v0, v1}, Lej;->s(Ljava/lang/String;Ljava/lang/String;)Z

    .line 1799
    .line 1800
    .line 1801
    move-result v0

    .line 1802
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1803
    .line 1804
    .line 1805
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1806
    .line 1807
    .line 1808
    return v17

    .line 1809
    :pswitch_710
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1810
    .line 1811
    const/16 v7, 0x1d

    .line 1812
    .line 1813
    if-lt v0, v7, :cond_71a

    .line 1814
    .line 1815
    sget-object v0, Lorg/matrix/vector/daemon/env/Dex2OatServer;->a:Lorg/matrix/vector/daemon/env/Dex2OatServer;

    .line 1816
    .line 1817
    sget-byte v11, Lorg/matrix/vector/daemon/env/Dex2OatServer;->d:B

    .line 1818
    .line 1819
    :cond_71a
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1820
    .line 1821
    .line 1822
    invoke-virtual {v3, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 1823
    .line 1824
    .line 1825
    return v17

    .line 1826
    :pswitch_721
    const-string v0, "file"

    .line 1827
    .line 1828
    const-string v1, "execute_no_trans"

    .line 1829
    .line 1830
    const-string v2, "u:r:dex2oat:s0"

    .line 1831
    .line 1832
    const-string v4, "u:object_r:dex2oat_exec:s0"

    .line 1833
    .line 1834
    invoke-static {v2, v4, v0, v1}, Landroid/os/SELinux;->checkSELinuxAccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1835
    .line 1836
    .line 1837
    move-result v0

    .line 1838
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1839
    .line 1840
    .line 1841
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1842
    .line 1843
    .line 1844
    return v17

    .line 1845
    :pswitch_734
    sget-object v0, Lqj;->a:Lqj;

    .line 1846
    .line 1847
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1848
    .line 1849
    .line 1850
    sget-boolean v0, Lqj;->d:Z

    .line 1851
    .line 1852
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1853
    .line 1854
    .line 1855
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1856
    .line 1857
    .line 1858
    return v17

    .line 1859
    :pswitch_742
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1860
    .line 1861
    .line 1862
    const/16 v0, 0x66

    .line 1863
    .line 1864
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1865
    .line 1866
    .line 1867
    return v17

    .line 1868
    :pswitch_74b
    const-string v0, "6f6b976e"

    .line 1869
    .line 1870
    invoke-static {v0}, Lej;->y(Ljava/lang/String;)Z

    .line 1871
    .line 1872
    .line 1873
    move-result v1

    .line 1874
    if-nez v1, :cond_754

    .line 1875
    .line 1876
    move-object v6, v0

    .line 1877
    :cond_754
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1878
    .line 1879
    .line 1880
    invoke-virtual {v3, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1881
    .line 1882
    .line 1883
    return v17

    .line 1884
    :pswitch_75b
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1885
    .line 1886
    .line 1887
    const-string v0, "2.2"

    .line 1888
    .line 1889
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1890
    .line 1891
    .line 1892
    return v17

    .line 1893
    :pswitch_764
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1894
    .line 1895
    .line 1896
    const-wide/16 v0, 0xc2f

    .line 1897
    .line 1898
    invoke-virtual {v3, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1899
    .line 1900
    .line 1901
    return v17

    .line 1902
    :pswitch_76d
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1903
    .line 1904
    .line 1905
    move/from16 v0, v16

    .line 1906
    .line 1907
    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1908
    .line 1909
    .line 1910
    return v17

    :pswitch_data_776
    .packed-switch 0x1
        :pswitch_76d
        :pswitch_764
        :pswitch_75b
        :pswitch_74b
        :pswitch_742
        :pswitch_734
        :pswitch_721
        :pswitch_710
        :pswitch_6fa
        :pswitch_6ef
        :pswitch_6cd
        :pswitch_6bb
        :pswitch_69e
        :pswitch_65f
        :pswitch_5a9
        :pswitch_560
        :pswitch_553
        :pswitch_544
        :pswitch_539
        :pswitch_52a
        :pswitch_4d0
        :pswitch_4bb
        :pswitch_485
        :pswitch_471
        :pswitch_45d
        :pswitch_43a
        :pswitch_41f
        :pswitch_3e3
        :pswitch_359
        :pswitch_313
        :pswitch_2a9
        :pswitch_291
        :pswitch_27c
        :pswitch_1f1
        :pswitch_193
        :pswitch_146
        :pswitch_131
        :pswitch_e8
        :pswitch_bf
        :pswitch_ae
        :pswitch_71
        :pswitch_3f
    .end packed-switch
.end method
