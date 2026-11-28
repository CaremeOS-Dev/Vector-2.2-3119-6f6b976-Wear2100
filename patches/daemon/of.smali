.class public final Lof;
.super Lak;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# instance fields
.field public final synthetic a:B

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lf3;Lq5;Ljava/lang/reflect/Type;Lak;Ljava/lang/reflect/Type;Lak;Lwg;)V
    .registers 8

    const/4 p1, 0x0

    iput-byte p1, p0, Lof;->a:B

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance p1, Lof;

    invoke-direct {p1, p2, p4, p3}, Lof;-><init>(Lq5;Lak;Ljava/lang/reflect/Type;)V

    iput-object p1, p0, Lof;->b:Ljava/lang/Object;

    .line 133
    new-instance p1, Lof;

    invoke-direct {p1, p2, p6, p5}, Lof;-><init>(Lq5;Lak;Ljava/lang/reflect/Type;)V

    iput-object p1, p0, Lof;->c:Ljava/lang/Object;

    .line 134
    iput-object p7, p0, Lof;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .registers 13

    .line 1
    const/4 v0, 0x2

    .line 2
    iput-byte v0, p0, Lof;->a:B

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lof;->b:Ljava/lang/Object;

    .line 13
    .line 14
    new-instance v0, Ljava/util/HashMap;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lof;->c:Ljava/lang/Object;

    .line 20
    .line 21
    new-instance v0, Ljava/util/HashMap;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lof;->d:Ljava/lang/Object;

    .line 27
    .line 28
    :try_start_1b
    new-instance v0, Ldk;

    .line 29
    .line 30
    invoke-direct {v0, p1}, Ldk;-><init>(Ljava/lang/Class;)V

    .line 31
    .line 32
    .line 33
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    check-cast p1, [Ljava/lang/reflect/Field;

    .line 38
    .line 39
    array-length v0, p1

    .line 40
    const/4 v1, 0x0

    .line 41
    move v2, v1

    .line 42
    :goto_29
    if-ge v2, v0, :cond_76

    .line 43
    .line 44
    aget-object v3, p1, v2

    .line 45
    .line 46
    const/4 v4, 0x0

    .line 47
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Ljava/lang/Enum;

    .line 52
    .line 53
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    invoke-virtual {v4}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    const-class v7, Lji;

    .line 62
    .line 63
    invoke-virtual {v3, v7}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    check-cast v3, Lji;

    .line 68
    .line 69
    if-eqz v3, :cond_5e

    .line 70
    .line 71
    invoke-interface {v3}, Lji;->value()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    invoke-interface {v3}, Lji;->alternate()[Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    array-length v7, v3

    .line 80
    move v8, v1

    .line 81
    :goto_50
    if-ge v8, v7, :cond_5e

    .line 82
    .line 83
    aget-object v9, v3, v8

    .line 84
    .line 85
    iget-object v10, p0, Lof;->b:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast v10, Ljava/util/HashMap;

    .line 88
    .line 89
    invoke-virtual {v10, v9, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    add-int/lit8 v8, v8, 0x1

    .line 93
    .line 94
    goto :goto_50

    .line 95
    :cond_5e
    iget-object v3, p0, Lof;->b:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast v3, Ljava/util/HashMap;

    .line 98
    .line 99
    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    iget-object v3, p0, Lof;->c:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v3, Ljava/util/HashMap;

    .line 105
    .line 106
    invoke-virtual {v3, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    iget-object v3, p0, Lof;->d:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v3, Ljava/util/HashMap;

    .line 112
    .line 113
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_73
    .catch Ljava/lang/IllegalAccessException; {:try_start_1b .. :try_end_73} :catch_77

    .line 114
    .line 115
    .line 116
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_29

    .line 119
    :cond_76
    return-void

    .line 120
    :catch_77
    move-exception p0

    .line 121
    new-instance p1, Ljava/lang/AssertionError;

    .line 122
    .line 123
    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    throw p1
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

.method public constructor <init>(Lq5;Lak;Ljava/lang/reflect/Type;)V
    .registers 5

    const/4 v0, 0x1

    iput-byte v0, p0, Lof;->a:B

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput-object p1, p0, Lof;->b:Ljava/lang/Object;

    .line 129
    iput-object p2, p0, Lof;->c:Ljava/lang/Object;

    .line 130
    iput-object p3, p0, Lof;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lae;)Ljava/lang/Object;
    .registers 9

    .line 1
    iget-byte v0, p0, Lof;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lof;->b:Ljava/lang/Object;

    .line 4
    .line 5
    const/16 v2, 0x9

    .line 6
    .line 7
    iget-object v3, p0, Lof;->c:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    packed-switch v0, :pswitch_data_f6

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1}, Lae;->v()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-ne p0, v2, :cond_16

    .line 18
    .line 19
    invoke-virtual {p1}, Lae;->r()V

    .line 20
    .line 21
    .line 22
    goto :goto_2e

    .line 23
    :cond_16
    invoke-virtual {p1}, Lae;->t()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast v1, Ljava/util/HashMap;

    .line 28
    .line 29
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    move-object v4, p1

    .line 34
    check-cast v4, Ljava/lang/Enum;

    .line 35
    .line 36
    if-nez v4, :cond_2e

    .line 37
    .line 38
    check-cast v3, Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-virtual {v3, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    move-object v4, p0

    .line 45
    check-cast v4, Ljava/lang/Enum;

    .line 46
    .line 47
    :cond_2e
    :goto_2e
    return-object v4

    .line 48
    :pswitch_2f
    check-cast v3, Lak;

    .line 49
    .line 50
    invoke-virtual {v3, p1}, Lak;->a(Lae;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :pswitch_36
    check-cast v3, Lof;

    .line 56
    .line 57
    iget-object v0, v3, Lof;->c:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v0, Lak;

    .line 60
    .line 61
    check-cast v1, Lof;

    .line 62
    .line 63
    iget-object v1, v1, Lof;->c:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v1, Lak;

    .line 66
    .line 67
    invoke-virtual {p1}, Lae;->v()I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    if-ne v3, v2, :cond_4d

    .line 72
    .line 73
    invoke-virtual {p1}, Lae;->r()V

    .line 74
    .line 75
    .line 76
    goto/16 :goto_f5

    .line 77
    .line 78
    :cond_4d
    iget-object p0, p0, Lof;->d:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast p0, Lwg;

    .line 81
    .line 82
    invoke-interface {p0}, Lwg;->c()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    check-cast p0, Ljava/util/Map;

    .line 87
    .line 88
    const/4 v5, 0x1

    .line 89
    const-string v6, "duplicate key: "

    .line 90
    .line 91
    if-ne v3, v5, :cond_91

    .line 92
    .line 93
    invoke-virtual {p1}, Lae;->a()V

    .line 94
    .line 95
    .line 96
    :goto_5f
    invoke-virtual {p1}, Lae;->i()Z

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    if-eqz v2, :cond_8c

    .line 101
    .line 102
    invoke-virtual {p1}, Lae;->a()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, p1}, Lak;->a(Lae;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    invoke-virtual {v0, p1}, Lak;->a(Lae;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v3

    .line 113
    invoke-interface {p0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    if-nez v3, :cond_7a

    .line 118
    .line 119
    invoke-virtual {p1}, Lae;->e()V

    .line 120
    .line 121
    .line 122
    goto :goto_5f

    .line 123
    :cond_7a
    new-instance p0, Lwd;

    .line 124
    .line 125
    new-instance p1, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    throw p0

    .line 141
    :cond_8c
    invoke-virtual {p1}, Lae;->e()V

    .line 142
    .line 143
    .line 144
    :goto_8f
    move-object v4, p0

    .line 145
    goto :goto_f5

    .line 146
    :cond_91
    invoke-virtual {p1}, Lae;->b()V

    .line 147
    .line 148
    .line 149
    :cond_94
    invoke-virtual {p1}, Lae;->i()Z

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    if-eqz v3, :cond_f1

    .line 154
    .line 155
    sget-object v3, Ly7;->j:Ly7;

    .line 156
    .line 157
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    iget-byte v3, p1, Lae;->i:B

    .line 161
    .line 162
    if-nez v3, :cond_a7

    .line 163
    .line 164
    invoke-virtual {p1}, Lae;->d()I

    .line 165
    .line 166
    .line 167
    move-result v3

    .line 168
    :cond_a7
    const/16 v5, 0xd

    .line 169
    .line 170
    if-ne v3, v5, :cond_ae

    .line 171
    .line 172
    iput-byte v2, p1, Lae;->i:B

    .line 173
    .line 174
    goto :goto_bf

    .line 175
    :cond_ae
    const/16 v5, 0xc

    .line 176
    .line 177
    if-ne v3, v5, :cond_b7

    .line 178
    .line 179
    const/16 v3, 0x8

    .line 180
    .line 181
    iput-byte v3, p1, Lae;->i:B

    .line 182
    .line 183
    goto :goto_bf

    .line 184
    :cond_b7
    const/16 v5, 0xe

    .line 185
    .line 186
    if-ne v3, v5, :cond_df

    .line 187
    .line 188
    const/16 v3, 0xa

    .line 189
    .line 190
    iput-byte v3, p1, Lae;->i:B

    .line 191
    .line 192
    :goto_bf
    invoke-virtual {v1, p1}, Lak;->a(Lae;)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object v3

    .line 196
    invoke-virtual {v0, p1}, Lak;->a(Lae;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    move-result-object v5

    .line 200
    invoke-interface {p0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v5

    .line 204
    if-eqz v5, :cond_94

    .line 205
    .line 206
    new-instance p0, Lwd;

    .line 207
    .line 208
    new-instance p1, Ljava/lang/StringBuilder;

    .line 209
    .line 210
    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object p1

    .line 220
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    throw p0

    .line 224
    :cond_df
    invoke-virtual {p1}, Lae;->v()I

    .line 225
    .line 226
    .line 227
    move-result p0

    .line 228
    invoke-static {p0}, Lb2;->m(I)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    invoke-virtual {p1}, Lae;->k()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    const-string v0, "Expected a name but was "

    .line 237
    .line 238
    invoke-static {v0, p0, p1}, Lx0;->j(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 239
    .line 240
    .line 241
    goto :goto_f5

    .line 242
    :cond_f1
    invoke-virtual {p1}, Lae;->f()V

    .line 243
    .line 244
    .line 245
    goto :goto_8f

    .line 246
    :goto_f5
    return-object v4

    .line 247
    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_36
        :pswitch_2f
    .end packed-switch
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

.method public final b(Lbe;Ljava/lang/Object;)V
    .registers 6

    .line 1
    iget-byte v0, p0, Lof;->a:B

    .line 2
    .line 3
    iget-object v1, p0, Lof;->c:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lof;->d:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_9a

    .line 8
    .line 9
    .line 10
    check-cast p2, Ljava/lang/Enum;

    .line 11
    .line 12
    if-nez p2, :cond_f

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    goto :goto_17

    .line 16
    :cond_f
    check-cast v2, Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Ljava/lang/String;

    .line 23
    .line 24
    :goto_17
    invoke-virtual {p1, p0}, Lbe;->o(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_1b
    check-cast v1, Lak;

    .line 29
    .line 30
    check-cast v2, Ljava/lang/reflect/Type;

    .line 31
    .line 32
    if-eqz p2, :cond_2e

    .line 33
    .line 34
    instance-of v0, v2, Ljava/lang/Class;

    .line 35
    .line 36
    if-nez v0, :cond_29

    .line 37
    .line 38
    instance-of v0, v2, Ljava/lang/reflect/TypeVariable;

    .line 39
    .line 40
    if-eqz v0, :cond_2e

    .line 41
    .line 42
    :cond_29
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    goto :goto_2f

    .line 47
    :cond_2e
    move-object v0, v2

    .line 48
    :goto_2f
    if-eq v0, v2, :cond_5d

    .line 49
    .line 50
    iget-object p0, p0, Lof;->b:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast p0, Lq5;

    .line 53
    .line 54
    new-instance v2, Lfk;

    .line 55
    .line 56
    invoke-direct {v2, v0}, Lfk;-><init>(Ljava/lang/reflect/Type;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, v2}, Lq5;->c(Lfk;)Lak;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    instance-of v0, p0, Lsh;

    .line 64
    .line 65
    if-eqz v0, :cond_5c

    .line 66
    .line 67
    move-object v0, v1

    .line 68
    :goto_43
    instance-of v2, v0, Lfc;

    .line 69
    .line 70
    if-eqz v2, :cond_58

    .line 71
    .line 72
    move-object v2, v0

    .line 73
    check-cast v2, Lfc;

    .line 74
    .line 75
    iget-object v2, v2, Lfc;->a:Lak;

    .line 76
    .line 77
    if-eqz v2, :cond_52

    .line 78
    .line 79
    if-eq v2, v0, :cond_58

    .line 80
    .line 81
    move-object v0, v2

    .line 82
    goto :goto_43

    .line 83
    :cond_52
    const-string p0, "Adapter for type with cyclic dependency has been used before dependency has been resolved"

    .line 84
    .line 85
    invoke-static {p0}, Lx0;->g(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    goto :goto_60

    .line 89
    :cond_58
    instance-of v0, v0, Lsh;

    .line 90
    .line 91
    if-eqz v0, :cond_5d

    .line 92
    .line 93
    :cond_5c
    move-object v1, p0

    .line 94
    :cond_5d
    invoke-virtual {v1, p1, p2}, Lak;->b(Lbe;Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    :goto_60
    return-void

    .line 98
    :pswitch_61
    check-cast p2, Ljava/util/Map;

    .line 99
    .line 100
    check-cast v1, Lof;

    .line 101
    .line 102
    if-nez p2, :cond_6b

    .line 103
    .line 104
    invoke-virtual {p1}, Lbe;->i()Lbe;

    .line 105
    .line 106
    .line 107
    goto :goto_98

    .line 108
    :cond_6b
    invoke-virtual {p1}, Lbe;->c()V

    .line 109
    .line 110
    .line 111
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    :goto_76
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 120
    .line 121
    .line 122
    move-result p2

    .line 123
    if-eqz p2, :cond_95

    .line 124
    .line 125
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p2

    .line 129
    check-cast p2, Ljava/util/Map$Entry;

    .line 130
    .line 131
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-virtual {p1, v0}, Lbe;->g(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object p2

    .line 146
    invoke-virtual {v1, p1, p2}, Lof;->b(Lbe;Ljava/lang/Object;)V

    .line 147
    .line 148
    .line 149
    goto :goto_76

    .line 150
    :cond_95
    invoke-virtual {p1}, Lbe;->f()V

    .line 151
    .line 152
    .line 153
    :goto_98
    return-void

    .line 154
    nop

    .line 155
    :pswitch_data_9a
    .packed-switch 0x0
        :pswitch_61
        :pswitch_1b
    .end packed-switch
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
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    .line 416
    .line 417
    .line 418
    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    .line 427
    .line 428
    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    .line 434
    .line 435
    .line 436
    .line 437
    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    .line 469
    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    .line 475
.end method
