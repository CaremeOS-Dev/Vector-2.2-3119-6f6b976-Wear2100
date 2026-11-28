.class public final Lq7;
.super Ld2;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# instance fields
.field public final p:La2;


# direct methods
.method public constructor <init>(La2;)V
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Ld2;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lq7;->p:La2;

    .line 6
    .line 7
    sget-object p0, La2;->b:La2;

    .line 8
    .line 9
    if-eq p1, p0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string p1, "This implementation does not support suspension for senders, use "

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    sget-object p1, Lmh;->a:Lnh;

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    new-instance p1, Lz2;

    .line 25
    .line 26
    const-class p1, Ld2;

    .line 27
    .line 28
    invoke-virtual {p1}, Ljava/lang/Class;->isAnonymousClass()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    const/4 v2, 0x0

    .line 33
    if-nez v1, :cond_af

    .line 34
    .line 35
    invoke-virtual {p1}, Ljava/lang/Class;->isLocalClass()Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-eqz v1, :cond_7d

    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-virtual {p1}, Ljava/lang/Class;->getEnclosingMethod()Ljava/lang/reflect/Method;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const/16 v3, 0x24

    .line 50
    .line 51
    if-nez v1, :cond_65

    .line 52
    .line 53
    invoke-virtual {p1}, Ljava/lang/Class;->getEnclosingConstructor()Ljava/lang/reflect/Constructor;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    if-nez p1, :cond_4d

    .line 58
    .line 59
    const/4 p1, 0x0

    .line 60
    const/4 v1, 0x6

    .line 61
    invoke-static {v2, v3, p1, v1}, Lej;->v(Ljava/lang/CharSequence;CII)I

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    const/4 v1, -0x1

    .line 66
    if-eq p1, v1, :cond_af

    .line 67
    .line 68
    add-int/2addr p1, v0

    .line 69
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    invoke-virtual {v2, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    goto :goto_af

    .line 78
    :cond_4d
    new-instance v0, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Ljava/lang/reflect/Constructor;->getName()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    invoke-static {v2, p1}, Lej;->H(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    goto :goto_af

    .line 102
    :cond_65
    new-instance p1, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-static {v2, p1}, Lej;->H(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    goto :goto_af

    .line 126
    :cond_7d
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    .line 127
    .line 128
    .line 129
    move-result v0

    .line 130
    if-eqz v0, :cond_a1

    .line 131
    .line 132
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    .line 137
    .line 138
    .line 139
    move-result v0

    .line 140
    const-string v1, "Array"

    .line 141
    .line 142
    if-eqz v0, :cond_9d

    .line 143
    .line 144
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-static {p1}, Lfj;->j(Ljava/lang/String;)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    if-eqz p1, :cond_9d

    .line 153
    .line 154
    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    :cond_9d
    if-nez v2, :cond_af

    .line 159
    .line 160
    move-object v2, v1

    .line 161
    goto :goto_af

    .line 162
    :cond_a1
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    invoke-static {v0}, Lfj;->j(Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    if-nez v2, :cond_af

    .line 171
    .line 172
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    :cond_af
    :goto_af
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    const-string p1, " instead"

    .line 180
    .line 181
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 189
    .line 190
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    throw p1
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


# virtual methods
.method public final o()Z
    .registers 2

    .line 1
    iget-object p0, p0, Lq7;->p:La2;

    .line 2
    .line 3
    sget-object v0, La2;->c:La2;

    .line 4
    .line 5
    if-ne p0, v0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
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

.method public final u()Ljava/lang/Object;
    .registers 15

    .line 1
    iget-object v0, p0, Lq7;->p:La2;

    .line 2
    .line 3
    sget-object v1, La2;->d:La2;

    .line 4
    .line 5
    sget-object v2, Lik;->a:Lik;

    .line 6
    .line 7
    if-ne v0, v1, :cond_15

    .line 8
    .line 9
    invoke-super {p0}, Ld2;->u()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    instance-of v0, p0, Ls2;

    .line 14
    .line 15
    if-eqz v0, :cond_14

    .line 16
    .line 17
    instance-of v0, p0, Lr2;

    .line 18
    .line 19
    if-eqz v0, :cond_b2

    .line 20
    .line 21
    :cond_14
    return-object p0

    .line 22
    :cond_15
    sget-object v8, Lf2;->d:Ls7;

    .line 23
    .line 24
    sget-object v0, Ld2;->f:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 25
    .line 26
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lt2;

    .line 31
    .line 32
    :cond_1f
    :goto_1f
    sget-object v1, Ld2;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    .line 33
    .line 34
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    .line 35
    .line 36
    .line 37
    move-result-wide v3

    .line 38
    const-wide v5, 0xfffffffffffffffL

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    and-long v6, v3, v5

    .line 44
    .line 45
    const/4 v1, 0x0

    .line 46
    invoke-virtual {p0, v3, v4, v1}, Ld2;->m(JZ)Z

    .line 47
    .line 48
    .line 49
    move-result v9

    .line 50
    sget v1, Lf2;->b:I

    .line 51
    .line 52
    int-to-long v10, v1

    .line 53
    div-long v3, v6, v10

    .line 54
    .line 55
    rem-long v12, v6, v10

    .line 56
    .line 57
    long-to-int v5, v12

    .line 58
    iget-wide v12, v0, Lei;->d:J

    .line 59
    .line 60
    cmp-long v12, v12, v3

    .line 61
    .line 62
    if-eqz v12, :cond_54

    .line 63
    .line 64
    invoke-virtual {p0, v3, v4, v0}, Ld2;->f(JLt2;)Lt2;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    if-nez v3, :cond_51

    .line 69
    .line 70
    if-eqz v9, :cond_1f

    .line 71
    .line 72
    invoke-virtual {p0}, Ld2;->i()Ljava/lang/Throwable;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    new-instance v0, Lr2;

    .line 77
    .line 78
    invoke-direct {v0, p0}, Lr2;-><init>(Ljava/lang/Throwable;)V

    .line 79
    .line 80
    .line 81
    return-object v0

    .line 82
    :cond_51
    move-object v4, v3

    .line 83
    :goto_52
    move-object v3, p0

    .line 84
    goto :goto_56

    .line 85
    :cond_54
    move-object v4, v0

    .line 86
    goto :goto_52

    .line 87
    :goto_56
    invoke-virtual/range {v3 .. v9}, Ld2;->w(Lt2;IJLs7;Z)I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    move-object v0, v4

    .line 92
    if-eqz p0, :cond_b3

    .line 93
    .line 94
    const/4 v4, 0x1

    .line 95
    if-eq p0, v4, :cond_b2

    .line 96
    .line 97
    const/4 v4, 0x2

    .line 98
    const/4 v12, 0x0

    .line 99
    if-eq p0, v4, :cond_8d

    .line 100
    .line 101
    const/4 v1, 0x3

    .line 102
    if-eq p0, v1, :cond_87

    .line 103
    .line 104
    const/4 v1, 0x4

    .line 105
    if-eq p0, v1, :cond_72

    .line 106
    .line 107
    const/4 v1, 0x5

    .line 108
    if-ne p0, v1, :cond_70

    .line 109
    .line 110
    invoke-virtual {v0}, Ln7;->a()V

    .line 111
    .line 112
    .line 113
    :cond_70
    move-object p0, v3

    .line 114
    goto :goto_1f

    .line 115
    :cond_72
    invoke-virtual {v3}, Ld2;->h()J

    .line 116
    .line 117
    .line 118
    move-result-wide v1

    .line 119
    cmp-long p0, v6, v1

    .line 120
    .line 121
    if-gez p0, :cond_7d

    .line 122
    .line 123
    invoke-virtual {v0}, Ln7;->a()V

    .line 124
    .line 125
    .line 126
    :cond_7d
    invoke-virtual {v3}, Ld2;->i()Ljava/lang/Throwable;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    new-instance v0, Lr2;

    .line 131
    .line 132
    invoke-direct {v0, p0}, Lr2;-><init>(Ljava/lang/Throwable;)V

    .line 133
    .line 134
    .line 135
    return-object v0

    .line 136
    :cond_87
    const-string p0, "unexpected"

    .line 137
    .line 138
    invoke-static {p0}, Lx0;->g(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    return-object v12

    .line 142
    :cond_8d
    if-eqz v9, :cond_9c

    .line 143
    .line 144
    invoke-virtual {v0}, Lei;->h()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v3}, Ld2;->i()Ljava/lang/Throwable;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    new-instance v0, Lr2;

    .line 152
    .line 153
    invoke-direct {v0, p0}, Lr2;-><init>(Ljava/lang/Throwable;)V

    .line 154
    .line 155
    .line 156
    return-object v0

    .line 157
    :cond_9c
    instance-of p0, v8, Lfl;

    .line 158
    .line 159
    if-eqz p0, :cond_a3

    .line 160
    .line 161
    move-object v12, v8

    .line 162
    check-cast v12, Lfl;

    .line 163
    .line 164
    :cond_a3
    if-eqz v12, :cond_aa

    .line 165
    .line 166
    add-int p0, v5, v1

    .line 167
    .line 168
    invoke-interface {v12, v0, p0}, Lfl;->b(Lt2;I)V

    .line 169
    .line 170
    .line 171
    :cond_aa
    iget-wide v0, v0, Lei;->d:J

    .line 172
    .line 173
    mul-long/2addr v0, v10

    .line 174
    int-to-long v4, v5

    .line 175
    add-long/2addr v0, v4

    .line 176
    invoke-virtual {v3, v0, v1}, Ld2;->c(J)V

    .line 177
    .line 178
    .line 179
    :cond_b2
    return-object v2

    .line 180
    :cond_b3
    invoke-virtual {v0}, Ln7;->a()V

    .line 181
    .line 182
    .line 183
    return-object v2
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
