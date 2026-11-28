.class public final Luk;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# instance fields
.field public final a:Lia;

.field public final b:Lg0;

.field public final c:Lb0;

.field public final d:Ljava/util/HashSet;

.field public final e:I

.field public final f:I

.field public final g:Ljava/util/OptionalInt;

.field public h:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lia;Lg0;Ljava/util/HashSet;Lb0;IILjava/util/OptionalInt;)V
    .registers 9

    .line 1
    sget v0, Lci;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Luk;->a:Lia;

    .line 7
    .line 8
    iput-object p2, p0, Luk;->b:Lg0;

    .line 9
    .line 10
    iput-object p3, p0, Luk;->d:Ljava/util/HashSet;

    .line 11
    .line 12
    iput-object p4, p0, Luk;->c:Lb0;

    .line 13
    .line 14
    iput p5, p0, Luk;->e:I

    .line 15
    .line 16
    iput p6, p0, Luk;->f:I

    .line 17
    .line 18
    iput-object p7, p0, Luk;->g:Ljava/util/OptionalInt;

    .line 19
    .line 20
    return-void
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
.end method


# virtual methods
.method public final a(Ljava/nio/ByteBuffer;Ljava/security/cert/CertificateFactory;La0;)V
    .registers 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p3

    .line 4
    .line 5
    sget-object v3, Lm0;->A0:Lm0;

    .line 6
    .line 7
    invoke-static/range {p1 .. p1}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    new-array v4, v4, [B

    .line 16
    .line 17
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 21
    .line 22
    .line 23
    iget-object v4, v2, La0;->g:Ljava/util/ArrayList;

    .line 24
    .line 25
    iget-object v5, v2, Lq;->b:Ljava/util/ArrayList;

    .line 26
    .line 27
    iget-object v6, v2, La0;->i:Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 30
    .line 31
    .line 32
    move-result v7

    .line 33
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 34
    .line 35
    .line 36
    move-result v8

    .line 37
    iput v7, v2, La0;->l:I

    .line 38
    .line 39
    iput v8, v2, La0;->m:I

    .line 40
    .line 41
    if-ltz v7, :cond_2c

    .line 42
    .line 43
    if-le v7, v8, :cond_3d

    .line 44
    .line 45
    :cond_2c
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v10

    .line 53
    filled-new-array {v9, v10}, [Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    sget-object v10, Lm0;->o0:Lm0;

    .line 58
    .line 59
    invoke-virtual {v2, v10, v9}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    :cond_3d
    invoke-static/range {p1 .. p1}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    invoke-static/range {p1 .. p1}, Lk6;->j(Ljava/nio/ByteBuffer;)[B

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    new-instance v11, Ljava/util/ArrayList;

    .line 71
    .line 72
    const/4 v12, 0x1

    .line 73
    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 74
    .line 75
    .line 76
    const/4 v14, 0x0

    .line 77
    :goto_4c
    invoke-virtual {v9}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 78
    .line 79
    .line 80
    move-result v15

    .line 81
    if-eqz v15, :cond_96

    .line 82
    .line 83
    add-int/2addr v14, v12

    .line 84
    :try_start_53
    invoke-static {v9}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 85
    .line 86
    .line 87
    move-result-object v15

    .line 88
    move/from16 p1, v12

    .line 89
    .line 90
    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->getInt()I

    .line 91
    .line 92
    .line 93
    move-result v12

    .line 94
    invoke-static {v15}, Lk6;->j(Ljava/nio/ByteBuffer;)[B

    .line 95
    .line 96
    .line 97
    move-result-object v15

    .line 98
    new-instance v13, Lz;

    .line 99
    .line 100
    invoke-direct {v13, v12}, Lz;-><init>(I)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    invoke-static {v12}, Loi;->a(I)Loi;

    .line 107
    .line 108
    .line 109
    move-result-object v13

    .line 110
    if-nez v13, :cond_7d

    .line 111
    .line 112
    sget-object v13, Lm0;->l0:Lm0;

    .line 113
    .line 114
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v12

    .line 118
    filled-new-array {v12}, [Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object v12

    .line 122
    invoke-virtual {v2, v13, v12}, La0;->g(Lm0;[Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    goto :goto_85

    .line 126
    :cond_7d
    new-instance v12, Ld0;

    .line 127
    .line 128
    invoke-direct {v12, v13, v15}, Lf0;-><init>(Loi;[B)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_85
    .catch Lo; {:try_start_53 .. :try_end_85} :catch_88
    .catch Ljava/nio/BufferUnderflowException; {:try_start_53 .. :try_end_85} :catch_88

    .line 132
    .line 133
    .line 134
    :goto_85
    move/from16 v12, p1

    .line 135
    .line 136
    goto :goto_4c

    .line 137
    :catch_88
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    sget-object v1, Lm0;->e0:Lm0;

    .line 146
    .line 147
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 148
    .line 149
    .line 150
    return-void

    .line 151
    :cond_96
    move/from16 p1, v12

    .line 152
    .line 153
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 154
    .line 155
    .line 156
    move-result v9

    .line 157
    if-eqz v9, :cond_a7

    .line 158
    .line 159
    sget-object v0, Lm0;->q0:Lm0;

    .line 160
    .line 161
    const/4 v9, 0x0

    .line 162
    new-array v1, v9, [Ljava/lang/Object;

    .line 163
    .line 164
    invoke-virtual {v2, v0, v1}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 165
    .line 166
    .line 167
    return-void

    .line 168
    :cond_a7
    const/4 v9, 0x0

    .line 169
    :try_start_a8
    iget v12, v2, La0;->l:I

    .line 170
    .line 171
    iget v13, v2, La0;->m:I
    :try_end_ac
    .catch Lw; {:try_start_a8 .. :try_end_ac} :catch_37f

    .line 172
    .line 173
    :try_start_ac
    invoke-static {v11, v12, v13, v9}, Lk6;->f(Ljava/util/ArrayList;IIZ)Ljava/util/ArrayList;

    .line 174
    .line 175
    .line 176
    move-result-object v11
    :try_end_b0
    .catch Ljg; {:try_start_ac .. :try_end_b0} :catch_374

    .line 177
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 178
    .line 179
    .line 180
    move-result v9

    .line 181
    const/4 v12, 0x0

    .line 182
    :goto_b5
    if-ge v12, v9, :cond_130

    .line 183
    .line 184
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v13

    .line 188
    add-int/lit8 v12, v12, 0x1

    .line 189
    .line 190
    check-cast v13, Ld0;

    .line 191
    .line 192
    iget-object v14, v13, Lf0;->a:Loi;

    .line 193
    .line 194
    iget-object v15, v14, Loi;->e:Lch;

    .line 195
    .line 196
    move/from16 v16, v9

    .line 197
    .line 198
    iget-object v9, v15, Lch;->a:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v9, Ljava/lang/String;

    .line 201
    .line 202
    iget-object v15, v15, Lch;->b:Ljava/lang/Object;

    .line 203
    .line 204
    check-cast v15, Ljava/security/spec/AlgorithmParameterSpec;

    .line 205
    .line 206
    move-object/from16 v17, v9

    .line 207
    .line 208
    iget-object v9, v14, Loi;->c:Ljava/lang/String;

    .line 209
    .line 210
    :try_start_d1
    invoke-static {v9}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 211
    .line 212
    .line 213
    move-result-object v9

    .line 214
    move-object/from16 v18, v11

    .line 215
    .line 216
    new-instance v11, Ljava/security/spec/X509EncodedKeySpec;

    .line 217
    .line 218
    invoke-direct {v11, v10}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v9, v11}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 222
    .line 223
    .line 224
    move-result-object v9
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_e0} :catch_125

    .line 225
    :try_start_e0
    invoke-static/range {v17 .. v17}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    .line 226
    .line 227
    .line 228
    move-result-object v11

    .line 229
    invoke-virtual {v11, v9}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 230
    .line 231
    .line 232
    if-eqz v15, :cond_ec

    .line 233
    .line 234
    invoke-virtual {v11, v15}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 235
    .line 236
    .line 237
    :cond_ec
    const/4 v9, 0x0

    .line 238
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v11, v0}, Ljava/security/Signature;->update(Ljava/nio/ByteBuffer;)V

    .line 242
    .line 243
    .line 244
    iget-object v9, v13, Lf0;->b:[B

    .line 245
    .line 246
    invoke-virtual {v11, v9}, Ljava/security/Signature;->verify([B)Z

    .line 247
    .line 248
    .line 249
    move-result v11

    .line 250
    if-nez v11, :cond_105

    .line 251
    .line 252
    sget-object v0, Lm0;->p0:Lm0;

    .line 253
    .line 254
    filled-new-array {v14}, [Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v1

    .line 258
    invoke-virtual {v2, v0, v1}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 259
    .line 260
    .line 261
    return-void

    .line 262
    :cond_105
    iget-object v11, v2, La0;->j:Ljava/util/HashMap;

    .line 263
    .line 264
    invoke-virtual {v11, v14, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    iget-object v9, v1, Luk;->d:Ljava/util/HashSet;

    .line 268
    .line 269
    iget-object v11, v14, Loi;->d:Lu7;

    .line 270
    .line 271
    invoke-virtual {v9, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_111
    .catch Ljava/security/InvalidKeyException; {:try_start_e0 .. :try_end_111} :catch_11a
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_e0 .. :try_end_111} :catch_118
    .catch Ljava/security/SignatureException; {:try_start_e0 .. :try_end_111} :catch_116

    .line 272
    .line 273
    .line 274
    move/from16 v9, v16

    .line 275
    .line 276
    move-object/from16 v11, v18

    .line 277
    .line 278
    goto :goto_b5

    .line 279
    :catch_116
    move-exception v0

    .line 280
    goto :goto_11b

    .line 281
    :catch_118
    move-exception v0

    .line 282
    goto :goto_11b

    .line 283
    :catch_11a
    move-exception v0

    .line 284
    :goto_11b
    sget-object v1, Lm0;->n0:Lm0;

    .line 285
    .line 286
    filled-new-array {v14, v0}, [Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 291
    .line 292
    .line 293
    return-void

    .line 294
    :catch_125
    move-exception v0

    .line 295
    sget-object v1, Lm0;->c0:Lm0;

    .line 296
    .line 297
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 302
    .line 303
    .line 304
    return-void

    .line 305
    :cond_130
    const/4 v9, 0x0

    .line 306
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 307
    .line 308
    .line 309
    invoke-static {v0}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 310
    .line 311
    .line 312
    move-result-object v9

    .line 313
    invoke-static {v0}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 314
    .line 315
    .line 316
    move-result-object v11

    .line 317
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 318
    .line 319
    .line 320
    move-result v12

    .line 321
    if-eq v12, v7, :cond_153

    .line 322
    .line 323
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 324
    .line 325
    .line 326
    move-result-object v7

    .line 327
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 328
    .line 329
    .line 330
    move-result-object v12

    .line 331
    filled-new-array {v7, v12}, [Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v7

    .line 335
    sget-object v12, Lm0;->t0:Lm0;

    .line 336
    .line 337
    invoke-virtual {v2, v12, v7}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 338
    .line 339
    .line 340
    :cond_153
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 341
    .line 342
    .line 343
    move-result v7

    .line 344
    if-eq v7, v8, :cond_16a

    .line 345
    .line 346
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 347
    .line 348
    .line 349
    move-result-object v8

    .line 350
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 351
    .line 352
    .line 353
    move-result-object v7

    .line 354
    filled-new-array {v8, v7}, [Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object v7

    .line 358
    sget-object v8, Lm0;->u0:Lm0;

    .line 359
    .line 360
    invoke-virtual {v2, v8, v7}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 361
    .line 362
    .line 363
    :cond_16a
    invoke-static {v0}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 364
    .line 365
    .line 366
    move-result-object v7

    .line 367
    const/4 v0, -0x1

    .line 368
    move v8, v0

    .line 369
    :goto_170
    invoke-virtual {v11}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 370
    .line 371
    .line 372
    move-result v0

    .line 373
    if-eqz v0, :cond_1a1

    .line 374
    .line 375
    add-int/lit8 v12, v8, 0x1

    .line 376
    .line 377
    invoke-static {v11}, Lk6;->j(Ljava/nio/ByteBuffer;)[B

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    move-object/from16 v13, p2

    .line 382
    .line 383
    :try_start_17e
    invoke-static {v0, v13}, Ljl;->b([BLjava/security/cert/CertificateFactory;)Ljava/security/cert/X509Certificate;

    .line 384
    .line 385
    .line 386
    move-result-object v8
    :try_end_182
    .catch Ljava/security/cert/CertificateException; {:try_start_17e .. :try_end_182} :catch_18c

    .line 387
    new-instance v14, Lgc;

    .line 388
    .line 389
    invoke-direct {v14, v8, v0}, Lgc;-><init>(Ljava/security/cert/X509Certificate;[B)V

    .line 390
    .line 391
    .line 392
    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    move v8, v12

    .line 396
    goto :goto_170

    .line 397
    :catch_18c
    move-exception v0

    .line 398
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 399
    .line 400
    .line 401
    move-result-object v1

    .line 402
    add-int/lit8 v8, v8, 0x2

    .line 403
    .line 404
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 405
    .line 406
    .line 407
    move-result-object v3

    .line 408
    filled-new-array {v1, v3, v0}, [Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    sget-object v1, Lm0;->d0:Lm0;

    .line 413
    .line 414
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 415
    .line 416
    .line 417
    return-void

    .line 418
    :cond_1a1
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 419
    .line 420
    .line 421
    move-result v0

    .line 422
    if-eqz v0, :cond_1b0

    .line 423
    .line 424
    sget-object v0, Lm0;->s0:Lm0;

    .line 425
    .line 426
    const/4 v8, 0x0

    .line 427
    new-array v1, v8, [Ljava/lang/Object;

    .line 428
    .line 429
    invoke-virtual {v2, v0, v1}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 430
    .line 431
    .line 432
    return-void

    .line 433
    :cond_1b0
    const/4 v8, 0x0

    .line 434
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 435
    .line 436
    .line 437
    move-result-object v0

    .line 438
    move-object v8, v0

    .line 439
    check-cast v8, Ljava/security/cert/X509Certificate;

    .line 440
    .line 441
    :try_start_1b8
    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    invoke-static {v0}, Lj6;->d(Ljava/security/PublicKey;)[B

    .line 446
    .line 447
    .line 448
    move-result-object v0
    :try_end_1c0
    .catch Ljava/security/InvalidKeyException; {:try_start_1b8 .. :try_end_1c0} :catch_1c1

    .line 449
    goto :goto_1e0

    .line 450
    :catch_1c1
    move-exception v0

    .line 451
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 452
    .line 453
    new-instance v12, Ljava/lang/StringBuilder;

    .line 454
    .line 455
    const-string v13, "Caught an exception encoding the public key: "

    .line 456
    .line 457
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 461
    .line 462
    .line 463
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 464
    .line 465
    .line 466
    move-result-object v12

    .line 467
    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    .line 474
    .line 475
    .line 476
    move-result-object v0

    .line 477
    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    .line 478
    .line 479
    .line 480
    move-result-object v0

    .line 481
    :goto_1e0
    invoke-static {v10, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 482
    .line 483
    .line 484
    move-result v8

    .line 485
    if-nez v8, :cond_1f8

    .line 486
    .line 487
    invoke-static {v0}, Lk6;->m([B)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    invoke-static {v10}, Lk6;->m([B)Ljava/lang/String;

    .line 492
    .line 493
    .line 494
    move-result-object v1

    .line 495
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    sget-object v1, Lm0;->v0:Lm0;

    .line 500
    .line 501
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 502
    .line 503
    .line 504
    return-void

    .line 505
    :cond_1f8
    const/4 v0, 0x0

    .line 506
    :goto_1f9
    invoke-virtual {v9}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 507
    .line 508
    .line 509
    move-result v8

    .line 510
    if-eqz v8, :cond_224

    .line 511
    .line 512
    add-int/lit8 v0, v0, 0x1

    .line 513
    .line 514
    :try_start_201
    invoke-static {v9}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 515
    .line 516
    .line 517
    move-result-object v8

    .line 518
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getInt()I

    .line 519
    .line 520
    .line 521
    move-result v10

    .line 522
    invoke-static {v8}, Lk6;->j(Ljava/nio/ByteBuffer;)[B

    .line 523
    .line 524
    .line 525
    move-result-object v8

    .line 526
    new-instance v11, Ly;

    .line 527
    .line 528
    invoke-direct {v11, v10, v8}, Ly;-><init>(I[B)V

    .line 529
    .line 530
    .line 531
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_215
    .catch Lo; {:try_start_201 .. :try_end_215} :catch_216
    .catch Ljava/nio/BufferUnderflowException; {:try_start_201 .. :try_end_215} :catch_216

    .line 532
    .line 533
    .line 534
    goto :goto_1f9

    .line 535
    :catch_216
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 540
    .line 541
    .line 542
    move-result-object v0

    .line 543
    sget-object v1, Lm0;->f0:Lm0;

    .line 544
    .line 545
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 546
    .line 547
    .line 548
    return-void

    .line 549
    :cond_224
    new-instance v0, Ljava/util/ArrayList;

    .line 550
    .line 551
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 552
    .line 553
    .line 554
    move-result v8

    .line 555
    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 556
    .line 557
    .line 558
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 559
    .line 560
    .line 561
    move-result v8

    .line 562
    const/4 v9, 0x0

    .line 563
    :goto_232
    if-ge v9, v8, :cond_246

    .line 564
    .line 565
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    move-result-object v10

    .line 569
    add-int/lit8 v9, v9, 0x1

    .line 570
    .line 571
    check-cast v10, Lz;

    .line 572
    .line 573
    iget v10, v10, Lz;->a:I

    .line 574
    .line 575
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 576
    .line 577
    .line 578
    move-result-object v10

    .line 579
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 580
    .line 581
    .line 582
    goto :goto_232

    .line 583
    :cond_246
    new-instance v6, Ljava/util/ArrayList;

    .line 584
    .line 585
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 586
    .line 587
    .line 588
    move-result v8

    .line 589
    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 590
    .line 591
    .line 592
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 593
    .line 594
    .line 595
    move-result v8

    .line 596
    const/4 v9, 0x0

    .line 597
    :goto_254
    if-ge v9, v8, :cond_268

    .line 598
    .line 599
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 600
    .line 601
    .line 602
    move-result-object v10

    .line 603
    add-int/lit8 v9, v9, 0x1

    .line 604
    .line 605
    check-cast v10, Ly;

    .line 606
    .line 607
    iget v10, v10, Ly;->a:I

    .line 608
    .line 609
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 610
    .line 611
    .line 612
    move-result-object v10

    .line 613
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 614
    .line 615
    .line 616
    goto :goto_254

    .line 617
    :cond_268
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    .line 618
    .line 619
    .line 620
    move-result v4

    .line 621
    if-nez v4, :cond_278

    .line 622
    .line 623
    sget-object v1, Lm0;->w0:Lm0;

    .line 624
    .line 625
    filled-new-array {v0, v6}, [Ljava/lang/Object;

    .line 626
    .line 627
    .line 628
    move-result-object v0

    .line 629
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 630
    .line 631
    .line 632
    return-void

    .line 633
    :cond_278
    const/4 v0, 0x0

    .line 634
    const/4 v9, 0x0

    .line 635
    :cond_27a
    :goto_27a
    invoke-virtual {v7}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 636
    .line 637
    .line 638
    move-result v4

    .line 639
    iget-object v6, v1, Luk;->g:Ljava/util/OptionalInt;

    .line 640
    .line 641
    if-eqz v4, :cond_35a

    .line 642
    .line 643
    add-int/lit8 v0, v0, 0x1

    .line 644
    .line 645
    :try_start_284
    invoke-static {v7}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 646
    .line 647
    .line 648
    move-result-object v4

    .line 649
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 650
    .line 651
    .line 652
    move-result v8

    .line 653
    invoke-virtual {v4}, Ljava/nio/Buffer;->remaining()I

    .line 654
    .line 655
    .line 656
    move-result v10

    .line 657
    new-array v10, v10, [B

    .line 658
    .line 659
    invoke-virtual {v4, v10}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 660
    .line 661
    .line 662
    iget-object v4, v2, La0;->k:Ljava/util/ArrayList;

    .line 663
    .line 664
    new-instance v11, Lx;

    .line 665
    .line 666
    invoke-direct {v11, v8, v10}, Lx;-><init>(I[B)V

    .line 667
    .line 668
    .line 669
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_29f
    .catch Lo; {:try_start_284 .. :try_end_29f} :catch_34c
    .catch Ljava/nio/BufferUnderflowException; {:try_start_284 .. :try_end_29f} :catch_34c

    .line 670
    .line 671
    .line 672
    const v4, 0x3ba06f8c

    .line 673
    .line 674
    .line 675
    if-ne v8, v4, :cond_2e5

    .line 676
    .line 677
    :try_start_2a4
    invoke-static {v10}, Lri;->c([B)Lri;

    .line 678
    .line 679
    .line 680
    move-result-object v4

    .line 681
    iput-object v4, v2, La0;->n:Lri;
    :try_end_2aa
    .catch Ljava/lang/SecurityException; {:try_start_2a4 .. :try_end_2aa} :catch_2dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2a4 .. :try_end_2aa} :catch_2d5
    .catch Ljava/lang/Exception; {:try_start_2a4 .. :try_end_2aa} :catch_2cc

    .line 682
    .line 683
    const/4 v8, 0x0

    .line 684
    :try_start_2ab
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 685
    .line 686
    .line 687
    move-result-object v6
    :try_end_2af
    .catch Ljava/lang/SecurityException; {:try_start_2ab .. :try_end_2af} :catch_2dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2ab .. :try_end_2af} :catch_2d6
    .catch Ljava/lang/Exception; {:try_start_2ab .. :try_end_2af} :catch_2cc

    .line 688
    :try_start_2af
    check-cast v6, Ljava/security/cert/X509Certificate;

    .line 689
    .line 690
    invoke-virtual {v4, v6}, Lri;->b(Ljava/security/cert/X509Certificate;)Lri;

    .line 691
    .line 692
    .line 693
    move-result-object v4

    .line 694
    iget-object v6, v2, La0;->n:Lri;

    .line 695
    .line 696
    iget-object v6, v6, Lri;->b:Ljava/util/ArrayList;

    .line 697
    .line 698
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 699
    .line 700
    .line 701
    move-result v6

    .line 702
    iget-object v4, v4, Lri;->b:Ljava/util/ArrayList;

    .line 703
    .line 704
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 705
    .line 706
    .line 707
    move-result v4
    :try_end_2c3
    .catch Ljava/lang/SecurityException; {:try_start_2af .. :try_end_2c3} :catch_2dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2af .. :try_end_2c3} :catch_2d5
    .catch Ljava/lang/Exception; {:try_start_2af .. :try_end_2c3} :catch_2cc

    .line 708
    if-eq v6, v4, :cond_27a

    .line 709
    .line 710
    const/4 v8, 0x0

    .line 711
    :try_start_2c6
    new-array v4, v8, [Ljava/lang/Object;
    :try_end_2c8
    .catch Ljava/lang/SecurityException; {:try_start_2c6 .. :try_end_2c8} :catch_2dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2c6 .. :try_end_2c8} :catch_2d6
    .catch Ljava/lang/Exception; {:try_start_2c6 .. :try_end_2c8} :catch_2cc

    .line 712
    .line 713
    :try_start_2c8
    invoke-virtual {v2, v3, v4}, La0;->f(Lm0;[Ljava/lang/Object;)V
    :try_end_2cb
    .catch Ljava/lang/SecurityException; {:try_start_2c8 .. :try_end_2cb} :catch_2dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2c8 .. :try_end_2cb} :catch_2d5
    .catch Ljava/lang/Exception; {:try_start_2c8 .. :try_end_2cb} :catch_2cc

    .line 714
    .line 715
    .line 716
    goto :goto_27a

    .line 717
    :catch_2cc
    :try_start_2cc
    sget-object v4, Lm0;->z0:Lm0;

    .line 718
    .line 719
    const/4 v8, 0x0

    .line 720
    new-array v6, v8, [Ljava/lang/Object;

    .line 721
    .line 722
    invoke-virtual {v2, v4, v6}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 723
    .line 724
    .line 725
    goto :goto_27a

    .line 726
    :catch_2d5
    const/4 v8, 0x0

    .line 727
    :catch_2d6
    new-array v4, v8, [Ljava/lang/Object;

    .line 728
    .line 729
    invoke-virtual {v2, v3, v4}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 730
    .line 731
    .line 732
    goto :goto_27a

    .line 733
    :catch_2dc
    sget-object v4, Lm0;->y0:Lm0;

    .line 734
    .line 735
    const/4 v8, 0x0

    .line 736
    new-array v6, v8, [Ljava/lang/Object;

    .line 737
    .line 738
    invoke-virtual {v2, v4, v6}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 739
    .line 740
    .line 741
    goto :goto_27a

    .line 742
    :cond_2e5
    const v4, 0x559f8b02

    .line 743
    .line 744
    .line 745
    if-ne v8, v4, :cond_327

    .line 746
    .line 747
    invoke-static {v10}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 748
    .line 749
    .line 750
    move-result-object v4

    .line 751
    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 752
    .line 753
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 754
    .line 755
    .line 756
    move-result-object v4

    .line 757
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 758
    .line 759
    .line 760
    move-result v4

    .line 761
    invoke-virtual {v6}, Ljava/util/OptionalInt;->isPresent()Z

    .line 762
    .line 763
    .line 764
    move-result v8

    .line 765
    if-eqz v8, :cond_316

    .line 766
    .line 767
    invoke-virtual {v6}, Ljava/util/OptionalInt;->getAsInt()I

    .line 768
    .line 769
    .line 770
    move-result v6

    .line 771
    if-eq v4, v6, :cond_323

    .line 772
    .line 773
    sget-object v8, Lm0;->F0:Lm0;

    .line 774
    .line 775
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 776
    .line 777
    .line 778
    move-result-object v4

    .line 779
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 780
    .line 781
    .line 782
    move-result-object v6

    .line 783
    filled-new-array {v4, v6}, [Ljava/lang/Object;

    .line 784
    .line 785
    .line 786
    move-result-object v4

    .line 787
    invoke-virtual {v2, v8, v4}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 788
    .line 789
    .line 790
    goto :goto_323

    .line 791
    :cond_316
    sget-object v6, Lm0;->E0:Lm0;

    .line 792
    .line 793
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 794
    .line 795
    .line 796
    move-result-object v4

    .line 797
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 798
    .line 799
    .line 800
    move-result-object v4

    .line 801
    invoke-virtual {v2, v6, v4}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 802
    .line 803
    .line 804
    :cond_323
    :goto_323
    move/from16 v9, p1

    .line 805
    .line 806
    goto/16 :goto_27a

    .line 807
    .line 808
    :cond_327
    const v4, -0x3d594c46

    .line 809
    .line 810
    .line 811
    if-ne v8, v4, :cond_33d

    .line 812
    .line 813
    iget v4, v1, Luk;->f:I

    .line 814
    .line 815
    const v6, 0x1b93ad61

    .line 816
    .line 817
    .line 818
    if-eq v4, v6, :cond_27a

    .line 819
    .line 820
    sget-object v4, Lm0;->I0:Lm0;

    .line 821
    .line 822
    const/4 v8, 0x0

    .line 823
    new-array v6, v8, [Ljava/lang/Object;

    .line 824
    .line 825
    invoke-virtual {v2, v4, v6}, La0;->g(Lm0;[Ljava/lang/Object;)V

    .line 826
    .line 827
    .line 828
    goto/16 :goto_27a

    .line 829
    .line 830
    :cond_33d
    sget-object v4, Lm0;->m0:Lm0;

    .line 831
    .line 832
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 833
    .line 834
    .line 835
    move-result-object v6

    .line 836
    filled-new-array {v6}, [Ljava/lang/Object;

    .line 837
    .line 838
    .line 839
    move-result-object v6

    .line 840
    invoke-virtual {v2, v4, v6}, La0;->g(Lm0;[Ljava/lang/Object;)V
    :try_end_34a
    .catch Lo; {:try_start_2cc .. :try_end_34a} :catch_34c
    .catch Ljava/nio/BufferUnderflowException; {:try_start_2cc .. :try_end_34a} :catch_34c

    .line 841
    .line 842
    .line 843
    goto/16 :goto_27a

    .line 844
    .line 845
    :catch_34c
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 846
    .line 847
    .line 848
    move-result-object v0

    .line 849
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 850
    .line 851
    .line 852
    move-result-object v0

    .line 853
    sget-object v1, Lm0;->g0:Lm0;

    .line 854
    .line 855
    invoke-virtual {v2, v1, v0}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 856
    .line 857
    .line 858
    return-void

    .line 859
    :cond_35a
    invoke-virtual {v6}, Ljava/util/OptionalInt;->isPresent()Z

    .line 860
    .line 861
    .line 862
    move-result v0

    .line 863
    if-eqz v0, :cond_373

    .line 864
    .line 865
    if-nez v9, :cond_373

    .line 866
    .line 867
    invoke-virtual {v6}, Ljava/util/OptionalInt;->getAsInt()I

    .line 868
    .line 869
    .line 870
    move-result v0

    .line 871
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 872
    .line 873
    .line 874
    move-result-object v0

    .line 875
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 876
    .line 877
    .line 878
    move-result-object v0

    .line 879
    sget-object v1, Lm0;->G0:Lm0;

    .line 880
    .line 881
    invoke-virtual {v2, v1, v0}, La0;->g(Lm0;[Ljava/lang/Object;)V

    .line 882
    .line 883
    .line 884
    :cond_373
    return-void

    .line 885
    :catch_374
    move-exception v0

    .line 886
    :try_start_375
    new-instance v1, Lw;

    .line 887
    .line 888
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 889
    .line 890
    .line 891
    move-result-object v0

    .line 892
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 893
    .line 894
    .line 895
    throw v1
    :try_end_37f
    .catch Lw; {:try_start_375 .. :try_end_37f} :catch_37f

    .line 896
    :catch_37f
    sget-object v0, Lm0;->r0:Lm0;

    .line 897
    .line 898
    const/4 v8, 0x0

    .line 899
    new-array v1, v8, [Ljava/lang/Object;

    .line 900
    .line 901
    invoke-virtual {v2, v0, v1}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 902
    .line 903
    .line 904
    return-void
.end method

.method public final b()Lb0;
    .registers 15

    .line 1
    iget v0, p0, Luk;->f:I

    .line 2
    .line 3
    iget-object v1, p0, Luk;->b:Lg0;

    .line 4
    .line 5
    iget-object v2, p0, Luk;->c:Lb0;

    .line 6
    .line 7
    iget-object v3, v2, Lb0;->g:Ljava/util/ArrayList;

    .line 8
    .line 9
    iget-object v4, p0, Luk;->a:Lia;

    .line 10
    .line 11
    :try_start_a
    invoke-static {v4, v1, v0}, Lk6;->b(Lia;Lg0;I)Lpi;

    .line 12
    .line 13
    .line 14
    move-result-object v5
    :try_end_e
    .catch Lqi; {:try_start_a .. :try_end_e} :catch_161

    .line 15
    iget-object v6, v5, Lpi;->a:Ljava/nio/ByteBuffer;

    .line 16
    .line 17
    iput-object v6, p0, Luk;->h:Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    const-wide/16 v6, 0x0

    .line 20
    .line 21
    iget-wide v8, v5, Lpi;->b:J

    .line 22
    .line 23
    invoke-virtual {v4, v6, v7, v8, v9}, Lia;->e(JJ)Lr8;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    iget-wide v7, v5, Lpi;->c:J

    .line 28
    .line 29
    iget-wide v9, v5, Lpi;->d:J

    .line 30
    .line 31
    sub-long/2addr v9, v7

    .line 32
    invoke-virtual {v4, v7, v8, v9, v10}, Lia;->e(JJ)Lr8;

    .line 33
    .line 34
    .line 35
    move-result-object v7

    .line 36
    iget-object v5, v5, Lpi;->e:Ljava/nio/ByteBuffer;

    .line 37
    .line 38
    const/4 v8, 0x0

    .line 39
    :try_start_26
    iget-object v9, p0, Luk;->h:Ljava/nio/ByteBuffer;
    :try_end_28
    .catch Lo; {:try_start_26 .. :try_end_28} :catch_83

    .line 40
    .line 41
    if-nez v9, :cond_3e

    .line 42
    .line 43
    :try_start_2a
    invoke-static {v4, v1, v0}, Lk6;->b(Lia;Lg0;I)Lpi;

    .line 44
    .line 45
    .line 46
    move-result-object v0
    :try_end_2e
    .catch Lqi; {:try_start_2a .. :try_end_2e} :catch_33
    .catch Lo; {:try_start_2a .. :try_end_2e} :catch_83

    .line 47
    :try_start_2e
    iget-object v9, v0, Lpi;->a:Ljava/nio/ByteBuffer;

    .line 48
    .line 49
    iput-object v9, p0, Luk;->h:Ljava/nio/ByteBuffer;

    .line 50
    .line 51
    goto :goto_3e

    .line 52
    :catch_33
    move-exception v0

    .line 53
    new-instance v1, Lc0;

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v1

    .line 63
    :cond_3e
    :goto_3e
    invoke-static {v9}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 64
    .line 65
    .line 66
    move-result-object v0
    :try_end_42
    .catch Lo; {:try_start_2e .. :try_end_42} :catch_83

    .line 67
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-nez v1, :cond_50

    .line 72
    .line 73
    sget-object v0, Lm0;->h0:Lm0;

    .line 74
    .line 75
    new-array v1, v8, [Ljava/lang/Object;

    .line 76
    .line 77
    invoke-virtual {v2, v0, v1}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    goto :goto_8a

    .line 81
    :cond_50
    :try_start_50
    const-string v1, "X.509"

    .line 82
    .line 83
    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 84
    .line 85
    .line 86
    move-result-object v1
    :try_end_56
    .catch Ljava/security/cert/CertificateException; {:try_start_50 .. :try_end_56} :catch_7a

    .line 87
    move v4, v8

    .line 88
    :goto_57
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 89
    .line 90
    .line 91
    move-result v9

    .line 92
    if-eqz v9, :cond_8a

    .line 93
    .line 94
    add-int/lit8 v9, v4, 0x1

    .line 95
    .line 96
    new-instance v10, La0;

    .line 97
    .line 98
    invoke-direct {v10}, La0;-><init>()V

    .line 99
    .line 100
    .line 101
    iput v4, v10, Lq;->a:I

    .line 102
    .line 103
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    :try_start_69
    invoke-static {v0}, Lk6;->e(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-virtual {p0, v4, v1, v10}, Luk;->a(Ljava/nio/ByteBuffer;Ljava/security/cert/CertificateFactory;La0;)V
    :try_end_70
    .catch Lo; {:try_start_69 .. :try_end_70} :catch_72
    .catch Ljava/nio/BufferUnderflowException; {:try_start_69 .. :try_end_70} :catch_72

    .line 111
    .line 112
    .line 113
    move v4, v9

    .line 114
    goto :goto_57

    .line 115
    :catch_72
    sget-object v0, Lm0;->b0:Lm0;

    .line 116
    .line 117
    new-array v1, v8, [Ljava/lang/Object;

    .line 118
    .line 119
    invoke-virtual {v10, v0, v1}, La0;->f(Lm0;[Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    goto :goto_8a

    .line 123
    :catch_7a
    move-exception p0

    .line 124
    new-instance v0, Ljava/lang/RuntimeException;

    .line 125
    .line 126
    const-string v1, "Failed to obtain X.509 CertificateFactory"

    .line 127
    .line 128
    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    .line 130
    .line 131
    throw v0

    .line 132
    :catch_83
    sget-object v0, Lm0;->a0:Lm0;

    .line 133
    .line 134
    new-array v1, v8, [Ljava/lang/Object;

    .line 135
    .line 136
    invoke-virtual {v2, v0, v1}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 137
    .line 138
    .line 139
    :cond_8a
    :goto_8a
    invoke-virtual {v2}, Lb0;->a()Z

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-nez v0, :cond_160

    .line 144
    .line 145
    sget v0, Lci;->a:I

    .line 146
    .line 147
    iget-object v0, p0, Luk;->d:Ljava/util/HashSet;

    .line 148
    .line 149
    invoke-static {v6, v7, v5, v0, v2}, Lj6;->s(Lr8;Lr8;Ljava/nio/ByteBuffer;Ljava/util/HashSet;Lb0;)V

    .line 150
    .line 151
    .line 152
    new-instance v0, Ljava/util/TreeMap;

    .line 153
    .line 154
    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    move v4, v8

    .line 162
    :goto_a1
    if-ge v4, v1, :cond_b5

    .line 163
    .line 164
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v5

    .line 168
    add-int/lit8 v4, v4, 0x1

    .line 169
    .line 170
    check-cast v5, La0;

    .line 171
    .line 172
    iget v6, v5, La0;->m:I

    .line 173
    .line 174
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 175
    .line 176
    .line 177
    move-result-object v6

    .line 178
    invoke-virtual {v0, v6, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    goto :goto_a1

    .line 182
    :cond_b5
    new-instance v1, Ljava/util/ArrayList;

    .line 183
    .line 184
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 185
    .line 186
    .line 187
    move-result v3

    .line 188
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    move v3, v8

    .line 200
    move v4, v3

    .line 201
    move v5, v4

    .line 202
    :goto_c9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 203
    .line 204
    .line 205
    move-result v6

    .line 206
    sget-object v7, Lm0;->D0:Lm0;

    .line 207
    .line 208
    const/4 v9, 0x1

    .line 209
    if-eqz v6, :cond_124

    .line 210
    .line 211
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v6

    .line 215
    check-cast v6, La0;

    .line 216
    .line 217
    iget v10, v6, La0;->l:I

    .line 218
    .line 219
    iget v11, v6, La0;->m:I

    .line 220
    .line 221
    if-nez v3, :cond_e0

    .line 222
    .line 223
    move v3, v10

    .line 224
    goto :goto_109

    .line 225
    :cond_e0
    add-int/lit8 v12, v4, 0x1

    .line 226
    .line 227
    if-eq v10, v12, :cond_109

    .line 228
    .line 229
    if-ne v10, v4, :cond_101

    .line 230
    .line 231
    iget-object v10, v6, La0;->k:Ljava/util/ArrayList;

    .line 232
    .line 233
    invoke-interface {v10}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    new-instance v12, Lj0;

    .line 238
    .line 239
    const/4 v13, 0x2

    .line 240
    invoke-direct {v12, v13}, Lj0;-><init>(B)V

    .line 241
    .line 242
    .line 243
    invoke-interface {v10, v12}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    .line 244
    .line 245
    .line 246
    move-result-object v10

    .line 247
    new-instance v12, Lr0;

    .line 248
    .line 249
    invoke-direct {v12, v9}, Lr0;-><init>(B)V

    .line 250
    .line 251
    .line 252
    invoke-interface {v10, v12}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    .line 253
    .line 254
    .line 255
    move-result v10

    .line 256
    if-nez v10, :cond_109

    .line 257
    .line 258
    :cond_101
    sget-object v0, Lm0;->B0:Lm0;

    .line 259
    .line 260
    new-array v5, v8, [Ljava/lang/Object;

    .line 261
    .line 262
    invoke-virtual {v2, v0, v5}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 263
    .line 264
    .line 265
    goto :goto_124

    .line 266
    :cond_109
    :goto_109
    iget-object v4, v6, La0;->n:Lri;

    .line 267
    .line 268
    if-eqz v4, :cond_122

    .line 269
    .line 270
    iget-object v4, v4, Lri;->b:Ljava/util/ArrayList;

    .line 271
    .line 272
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 273
    .line 274
    .line 275
    move-result v4

    .line 276
    if-ge v4, v5, :cond_11c

    .line 277
    .line 278
    new-array v0, v8, [Ljava/lang/Object;

    .line 279
    .line 280
    invoke-virtual {v2, v7, v0}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    move v4, v11

    .line 284
    goto :goto_124

    .line 285
    :cond_11c
    iget-object v5, v6, La0;->n:Lri;

    .line 286
    .line 287
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move v5, v4

    .line 291
    :cond_122
    move v4, v11

    .line 292
    goto :goto_c9

    .line 293
    :cond_124
    :goto_124
    iget v0, p0, Luk;->e:I

    .line 294
    .line 295
    if-gt v3, v0, :cond_13b

    .line 296
    .line 297
    iget-object p0, p0, Luk;->g:Ljava/util/OptionalInt;

    .line 298
    .line 299
    invoke-virtual {p0}, Ljava/util/OptionalInt;->isPresent()Z

    .line 300
    .line 301
    .line 302
    move-result v0

    .line 303
    if-eqz v0, :cond_136

    .line 304
    .line 305
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    .line 306
    .line 307
    .line 308
    move-result p0

    .line 309
    sub-int/2addr p0, v9

    .line 310
    goto :goto_139

    .line 311
    :cond_136
    const p0, 0x7fffffff

    .line 312
    .line 313
    .line 314
    :goto_139
    if-ge v4, p0, :cond_14c

    .line 315
    .line 316
    :cond_13b
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 317
    .line 318
    .line 319
    move-result-object p0

    .line 320
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 321
    .line 322
    .line 323
    move-result-object v0

    .line 324
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    .line 325
    .line 326
    .line 327
    move-result-object p0

    .line 328
    sget-object v0, Lm0;->C0:Lm0;

    .line 329
    .line 330
    invoke-virtual {v2, v0, p0}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 331
    .line 332
    .line 333
    :cond_14c
    :try_start_14c
    invoke-static {v1}, Lri;->a(Ljava/util/ArrayList;)Lri;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    iput-object p0, v2, Lb0;->f:Lri;
    :try_end_152
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14c .. :try_end_152} :catch_153

    .line 338
    .line 339
    goto :goto_158

    .line 340
    :catch_153
    new-array p0, v8, [Ljava/lang/Object;

    .line 341
    .line 342
    invoke-virtual {v2, v7, p0}, Lb0;->c(Lm0;[Ljava/lang/Object;)V

    .line 343
    .line 344
    .line 345
    :goto_158
    invoke-virtual {v2}, Lb0;->a()Z

    .line 346
    .line 347
    .line 348
    move-result p0

    .line 349
    if-nez p0, :cond_160

    .line 350
    .line 351
    iput-boolean v9, v2, Lp;->b:Z

    .line 352
    .line 353
    :cond_160
    return-object v2

    .line 354
    :catch_161
    move-exception p0

    .line 355
    new-instance v0, Lc0;

    .line 356
    .line 357
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object p0

    .line 361
    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    throw v0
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
    .line 476
    .line 477
    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    .line 486
    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    .line 568
    .line 569
    .line 570
    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    .line 578
    .line 579
    .line 580
    .line 581
    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    .line 587
    .line 588
    .line 589
    .line 590
    .line 591
    .line 592
    .line 593
    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    .line 850
    .line 851
    .line 852
    .line 853
    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    .line 859
    .line 860
    .line 861
    .line 862
    .line 863
    .line 864
    .line 865
    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    .line 873
    .line 874
    .line 875
    .line 876
    .line 877
    .line 878
    .line 879
    .line 880
    .line 881
    .line 882
    .line 883
    .line 884
    .line 885
    .line 886
    .line 887
    .line 888
    .line 889
    .line 890
    .line 891
    .line 892
    .line 893
    .line 894
    .line 895
    .line 896
    .line 897
    .line 898
    .line 899
    .line 900
    .line 901
    .line 902
    .line 903
    .line 904
    .line 905
    .line 906
    .line 907
    .line 908
    .line 909
    .line 910
    .line 911
    .line 912
    .line 913
    .line 914
    .line 915
    .line 916
    .line 917
    .line 918
    .line 919
    .line 920
    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    .line 926
    .line 927
    .line 928
    .line 929
    .line 930
    .line 931
    .line 932
    .line 933
    .line 934
    .line 935
    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    .line 1006
    .line 1007
    .line 1008
    .line 1009
    .line 1010
    .line 1011
    .line 1012
    .line 1013
    .line 1014
    .line 1015
    .line 1016
    .line 1017
    .line 1018
    .line 1019
    .line 1020
    .line 1021
    .line 1022
    .line 1023
    .line 1024
    .line 1025
    .line 1026
    .line 1027
    .line 1028
    .line 1029
    .line 1030
    .line 1031
    .line 1032
    .line 1033
    .line 1034
    .line 1035
    .line 1036
    .line 1037
    .line 1038
    .line 1039
    .line 1040
    .line 1041
    .line 1042
    .line 1043
    .line 1044
    .line 1045
    .line 1046
    .line 1047
    .line 1048
    .line 1049
    .line 1050
    .line 1051
    .line 1052
    .line 1053
    .line 1054
    .line 1055
    .line 1056
    .line 1057
    .line 1058
    .line 1059
    .line 1060
    .line 1061
    .line 1062
    .line 1063
    .line 1064
    .line 1065
    .line 1066
    .line 1067
    .line 1068
    .line 1069
    .line 1070
    .line 1071
    .line 1072
    .line 1073
    .line 1074
    .line 1075
    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    .line 1081
    .line 1082
    .line 1083
    .line 1084
    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    .line 1090
    .line 1091
    .line 1092
    .line 1093
    .line 1094
    .line 1095
    .line 1096
    .line 1097
    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    .line 1112
    .line 1113
    .line 1114
    .line 1115
    .line 1116
    .line 1117
    .line 1118
    .line 1119
    .line 1120
    .line 1121
    .line 1122
    .line 1123
    .line 1124
    .line 1125
    .line 1126
    .line 1127
    .line 1128
    .line 1129
    .line 1130
    .line 1131
    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    .line 1210
    .line 1211
    .line 1212
    .line 1213
    .line 1214
    .line 1215
    .line 1216
    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    .line 1222
    .line 1223
    .line 1224
    .line 1225
    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    .line 1231
    .line 1232
    .line 1233
    .line 1234
    .line 1235
    .line 1236
    .line 1237
    .line 1238
    .line 1239
    .line 1240
    .line 1241
    .line 1242
    .line 1243
    .line 1244
    .line 1245
    .line 1246
    .line 1247
    .line 1248
    .line 1249
    .line 1250
    .line 1251
    .line 1252
    .line 1253
    .line 1254
    .line 1255
    .line 1256
    .line 1257
    .line 1258
    .line 1259
    .line 1260
    .line 1261
    .line 1262
    .line 1263
    .line 1264
    .line 1265
    .line 1266
    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    .line 1272
    .line 1273
    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
.end method
