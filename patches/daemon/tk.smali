.class public abstract Ltk;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:Ljava/util/HashMap;

.field public static final c:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    const-string v0, "SHA-512"

    .line 2
    .line 3
    const-string v1, "SHA-384"

    .line 4
    .line 5
    const-string v2, "SHA-256"

    .line 6
    .line 7
    const-string v3, "SHA-1"

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    sput-object v4, Ltk;->a:[Ljava/lang/String;

    .line 14
    .line 15
    new-instance v4, Ljava/util/HashMap;

    .line 16
    .line 17
    const/16 v5, 0x8

    .line 18
    .line 19
    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(I)V

    .line 20
    .line 21
    .line 22
    sput-object v4, Ltk;->b:Ljava/util/HashMap;

    .line 23
    .line 24
    const-string v5, "MD5"

    .line 25
    .line 26
    invoke-virtual {v4, v5, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v6, "SHA"

    .line 30
    .line 31
    invoke-virtual {v4, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    const-string v6, "SHA1"

    .line 35
    .line 36
    invoke-virtual {v4, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v4, v3, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v4, v2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v4, v1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4, v0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    new-instance v4, Ljava/util/HashMap;

    .line 52
    .line 53
    const/4 v6, 0x5

    .line 54
    invoke-direct {v4, v6}, Ljava/util/HashMap;-><init>(I)V

    .line 55
    .line 56
    .line 57
    sput-object v4, Ltk;->c:Ljava/util/HashMap;

    .line 58
    .line 59
    const/4 v6, 0x0

    .line 60
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v6

    .line 64
    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v4, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v4, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    const/16 v2, 0x9

    .line 74
    .line 75
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    invoke-virtual {v4, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    return-void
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

.method public static a(Lmf;Ljava/lang/String;I)Ljava/util/ArrayList;
    .registers 10

    .line 1
    invoke-static {}, Log;->f()Ljava/util/Base64$Decoder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/16 v2, 0x12

    .line 12
    .line 13
    if-ge p2, v2, :cond_76

    .line 14
    .line 15
    const-string v2, "Digest-Algorithms"

    .line 16
    .line 17
    invoke-virtual {p0, v2}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    if-nez v2, :cond_18

    .line 22
    .line 23
    const-string v2, "SHA SHA1"

    .line 24
    .line 25
    :cond_18
    new-instance v3, Ljava/util/StringTokenizer;

    .line 26
    .line 27
    invoke-direct {v3, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    :cond_1d
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_70

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    new-instance v4, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {p0, v4}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    if-eqz v4, :cond_1d

    .line 60
    .line 61
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 62
    .line 63
    invoke-virtual {v2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    sget-object v6, Ltk;->b:Ljava/util/HashMap;

    .line 68
    .line 69
    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    check-cast v2, Ljava/lang/String;

    .line 74
    .line 75
    if-eqz v2, :cond_1d

    .line 76
    .line 77
    sget-object v6, Ltk;->c:Ljava/util/HashMap;

    .line 78
    .line 79
    invoke-virtual {v2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v5

    .line 87
    check-cast v5, Ljava/lang/Integer;

    .line 88
    .line 89
    if-eqz v5, :cond_5f

    .line 90
    .line 91
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 92
    .line 93
    .line 94
    move-result v5

    .line 95
    goto :goto_62

    .line 96
    :cond_5f
    const v5, 0x7fffffff

    .line 97
    .line 98
    .line 99
    :goto_62
    if-gt v5, p2, :cond_1d

    .line 100
    .line 101
    new-instance p2, Lpk;

    .line 102
    .line 103
    invoke-static {v0, v4}, Log;->j(Ljava/util/Base64$Decoder;Ljava/lang/String;)[B

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-direct {p2, v2, v3}, Lpk;-><init>(Ljava/lang/String;[B)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    :cond_70
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 114
    .line 115
    .line 116
    move-result p2

    .line 117
    if-nez p2, :cond_d4

    .line 118
    .line 119
    :cond_76
    const/4 p2, 0x0

    .line 120
    move v2, p2

    .line 121
    :goto_78
    const/4 v3, 0x4

    .line 122
    if-ge v2, v3, :cond_d4

    .line 123
    .line 124
    sget-object v3, Ltk;->a:[Ljava/lang/String;

    .line 125
    .line 126
    aget-object v3, v3, v2

    .line 127
    .line 128
    const-string v4, "SHA-1"

    .line 129
    .line 130
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_8e

    .line 135
    .line 136
    const-string v4, "SHA1"

    .line 137
    .line 138
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v4

    .line 142
    goto :goto_9d

    .line 143
    :cond_8e
    new-instance v4, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v4

    .line 158
    :goto_9d
    invoke-virtual {p0, v4}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v4

    .line 162
    if-nez v4, :cond_a6

    .line 163
    .line 164
    add-int/lit8 v2, v2, 0x1

    .line 165
    .line 166
    goto :goto_78

    .line 167
    :cond_a6
    invoke-static {v0, v4}, Log;->j(Ljava/util/Base64$Decoder;Ljava/lang/String;)[B

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 172
    .line 173
    .line 174
    move-result p1

    .line 175
    :cond_ae
    if-ge p2, p1, :cond_c3

    .line 176
    .line 177
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    add-int/lit8 p2, p2, 0x1

    .line 182
    .line 183
    check-cast v0, Lpk;

    .line 184
    .line 185
    iget-object v2, v0, Lpk;->a:Ljava/lang/String;

    .line 186
    .line 187
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 188
    .line 189
    .line 190
    move-result v2

    .line 191
    if-eqz v2, :cond_ae

    .line 192
    .line 193
    iget-object p1, v0, Lpk;->b:[B

    .line 194
    .line 195
    goto :goto_c4

    .line 196
    :cond_c3
    const/4 p1, 0x0

    .line 197
    :goto_c4
    if-eqz p1, :cond_cc

    .line 198
    .line 199
    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 200
    .line 201
    .line 202
    move-result p1

    .line 203
    if-nez p1, :cond_d4

    .line 204
    .line 205
    :cond_cc
    new-instance p1, Lpk;

    .line 206
    .line 207
    invoke-direct {p1, v3, p0}, Lpk;-><init>(Ljava/lang/String;[B)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    :cond_d4
    return-object v1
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
.end method

.method public static b(Ljava/util/ArrayList;)Ljava/util/List;
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x0

    .line 24
    :goto_17
    if-ge v2, v1, :cond_27

    .line 25
    .line 26
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    add-int/lit8 v2, v2, 0x1

    .line 31
    .line 32
    check-cast v3, Lsk;

    .line 33
    .line 34
    iget-object v3, v3, Lsk;->a:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_17

    .line 40
    :cond_27
    return-object v0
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

.method public static c(Lia;Lg0;Ljava/util/HashMap;Ljava/util/HashSet;I)Lrk;
    .registers 50

    move-object/from16 v1, p0

    move/from16 v2, p4

    .line 1
    const-string v3, "Malformed ZIP entry: "

    const v0, 0x7fffffff

    if-gt v2, v0, :cond_84b

    .line 2
    new-instance v5, Lrk;

    invoke-direct {v5}, Lrk;-><init>()V

    .line 3
    invoke-static/range {p0 .. p1}, Lk6;->i(Lia;Lg0;)Ljava/util/ArrayList;

    move-result-object v6

    .line 4
    new-instance v0, Ljava/util/HashSet;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v0, v7}, Ljava/util/HashSet;-><init>(I)V

    .line 5
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :cond_23
    :goto_23
    if-ge v10, v7, :cond_4c

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ln2;

    .line 6
    iget-object v11, v11, Ln2;->g:Ljava/lang/String;

    .line 7
    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_23

    if-nez v9, :cond_3c

    .line 8
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 9
    :cond_3c
    invoke-interface {v9, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_23

    .line 10
    sget-object v12, Lm0;->f:Lm0;

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 11
    invoke-virtual {v5, v12, v11}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_23

    .line 12
    :cond_4c
    invoke-virtual {v5}, Lrk;->b()Z

    move-result v7

    if-nez v7, :cond_7a5

    move-object/from16 v7, p1

    .line 13
    iget-wide v9, v7, Lg0;->a:J

    .line 14
    new-instance v7, Ljava/util/HashMap;

    const/4 v11, 0x1

    invoke-direct {v7, v11}, Ljava/util/HashMap;-><init>(I)V

    .line 15
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 16
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_69
    const-string v4, ".SF"

    move/from16 p1, v11

    const-string v11, "META-INF/MANIFEST.MF"

    const-string v8, "META-INF/"

    if-ge v15, v13, :cond_c1

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v15, v15, 0x1

    move/from16 v19, v13

    move-object/from16 v13, v18

    check-cast v13, Ln2;

    move/from16 v18, v15

    .line 17
    iget-object v15, v13, Ln2;->g:Ljava/lang/String;

    .line 18
    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_be

    if-nez v14, :cond_99

    .line 19
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_99

    move/from16 v11, p1

    move-object v14, v13

    :goto_94
    move/from16 v15, v18

    move/from16 v13, v19

    goto :goto_69

    .line 20
    :cond_99
    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a3

    .line 21
    invoke-virtual {v7, v15, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_be

    .line 22
    :cond_a3
    const-string v4, ".RSA"

    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_bb

    const-string v4, ".DSA"

    .line 23
    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_bb

    const-string v4, ".EC"

    .line 24
    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_be

    .line 25
    :cond_bb
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_be
    :goto_be
    move/from16 v11, p1

    goto :goto_94

    :cond_c1
    if-nez v14, :cond_cc

    .line 26
    sget-object v0, Lm0;->j:Lm0;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 27
    invoke-virtual {v5, v0, v1}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    return-object v5

    .line 28
    :cond_cc
    :try_start_cc
    invoke-static {v1, v14, v9, v10}, Lxe;->a(Lr8;Ln2;J)[B

    move-result-object v13
    :try_end_d0
    .catch Lkl; {:try_start_cc .. :try_end_d0} :catch_83d

    .line 29
    new-instance v15, Lnf;

    invoke-direct {v15, v13}, Lnf;-><init>([B)V

    move-object/from16 v18, v15

    .line 30
    invoke-virtual/range {v18 .. v18}, Lnf;->d()Lmf;

    move-result-object v15

    move-object/from16 v19, v14

    .line 31
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v20, v3

    .line 32
    :goto_e4
    invoke-virtual/range {v18 .. v18}, Lnf;->d()Lmf;

    move-result-object v3

    if-eqz v3, :cond_ee

    .line 33
    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e4

    .line 34
    :cond_ee
    new-instance v3, Ljava/util/HashMap;

    .line 35
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v3, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 36
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v1

    move-wide/from16 v21, v9

    const/4 v9, 0x0

    const/16 v18, 0x0

    :goto_100
    if-ge v9, v1, :cond_142

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lmf;

    add-int/lit8 v18, v18, 0x1

    move/from16 v23, v1

    .line 37
    iget-object v1, v10, Lmf;->c:Ljava/lang/String;

    if-nez v1, :cond_120

    .line 38
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 39
    sget-object v10, Lm0;->h:Lm0;

    invoke-virtual {v5, v10, v1}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_13f

    .line 40
    :cond_120
    invoke-virtual {v3, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_130

    .line 41
    sget-object v10, Lm0;->g:Lm0;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 42
    invoke-virtual {v5, v10, v1}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_13f

    .line 43
    :cond_130
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_13f

    .line 44
    sget-object v10, Lm0;->k:Lm0;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 45
    invoke-virtual {v5, v10, v1}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    :cond_13f
    :goto_13f
    move/from16 v1, v23

    goto :goto_100

    .line 46
    :cond_142
    invoke-virtual {v5}, Lrk;->b()Z

    move-result v0

    if-nez v0, :cond_7a5

    .line 47
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v9, 0x0

    :goto_156
    iget-object v10, v5, Lrk;->d:Ljava/util/ArrayList;

    if-ge v9, v0, :cond_1c3

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v14, v18

    check-cast v14, Ln2;

    move/from16 v18, v0

    .line 49
    iget-object v0, v14, Ln2;->g:Ljava/lang/String;

    move/from16 v24, v9

    const/16 v9, 0x2e

    .line 50
    invoke-virtual {v0, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    move-object/from16 v25, v12

    const/4 v12, -0x1

    if-eq v9, v12, :cond_1b7

    const/4 v12, 0x0

    .line 51
    invoke-virtual {v0, v12, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 52
    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ln2;

    if-nez v12, :cond_19b

    .line 53
    filled-new-array {v0, v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 54
    new-instance v9, Ln0;

    sget-object v12, Lm0;->u:Lm0;

    invoke-direct {v9, v12, v0}, Ln0;-><init>(Lm0;[Ljava/lang/Object;)V

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v0, v18

    :goto_196
    move/from16 v9, v24

    move-object/from16 v12, v25

    goto :goto_156

    :cond_19b
    const/16 v9, 0x9

    .line 55
    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 56
    new-instance v10, Lqk;

    move-object/from16 v23, v4

    .line 57
    iget-object v4, v12, Ln2;->g:Ljava/lang/String;

    .line 58
    invoke-direct {v10, v9, v0, v4}, Lqk;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v0, Lsk;

    .line 60
    invoke-direct {v0, v9, v14, v12, v10}, Lsk;-><init>(Ljava/lang/String;Ln2;Ln2;Lqk;)V

    .line 61
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v0, v18

    move-object/from16 v4, v23

    goto :goto_196

    .line 62
    :cond_1b7
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Signature block file name does not contain extension: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 63
    :cond_1c3
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    sget-object v4, Lm0;->c:Lm0;

    if-eqz v0, :cond_1d2

    const/4 v12, 0x0

    .line 64
    new-array v0, v12, [Ljava/lang/Object;

    .line 65
    invoke-virtual {v5, v4, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    return-object v5

    .line 66
    :cond_1d2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v7, 0xa

    if-le v0, v7, :cond_1f0

    .line 67
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 68
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 69
    sget-object v1, Lm0;->d:Lm0;

    invoke-virtual {v5, v1, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    return-object v5

    .line 70
    :cond_1f0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v0, 0x0

    :goto_1f5
    iget-object v12, v5, Lrk;->b:Ljava/util/ArrayList;

    if-lt v0, v9, :cond_7a6

    .line 71
    invoke-virtual {v5}, Lrk;->b()Z

    move-result v0

    if-nez v0, :cond_7a5

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 73
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v14, 0x0

    :goto_20d
    sget-object v7, Lm0;->p:Lm0;

    move-object/from16 v24, v10

    const-string v10, "-Digest"

    move-object/from16 v25, v8

    iget-object v8, v5, Lrk;->c:Ljava/util/ArrayList;

    if-ge v14, v9, :cond_53a

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    add-int/lit8 v14, v14, 0x1

    move/from16 v27, v9

    move-object/from16 v9, v26

    check-cast v9, Lsk;

    move/from16 v26, v14

    .line 74
    iget-object v14, v9, Lsk;->c:Ln2;

    iget-object v14, v14, Ln2;->g:Ljava/lang/String;

    move-object/from16 v28, v1

    iget-object v1, v9, Lsk;->b:Lqk;

    move-object/from16 v29, v6

    .line 75
    new-instance v6, Lnf;

    move-object/from16 v30, v4

    iget-object v4, v9, Lsk;->f:[B

    invoke-direct {v6, v4}, Lnf;-><init>([B)V

    .line 76
    invoke-virtual {v6}, Lnf;->d()Lmf;

    move-result-object v4

    .line 77
    sget-object v31, Ljava/util/jar/Attributes$Name;->SIGNATURE_VERSION:Ljava/util/jar/Attributes$Name;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v32, v6

    .line 78
    invoke-virtual/range {v31 .. v31}, Ljava/util/jar/Attributes$Name;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_266

    .line 79
    sget-object v4, Lm0;->x:Lm0;

    .line 80
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v6

    .line 81
    invoke-virtual {v1, v4, v6}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    move/from16 v4, p1

    .line 82
    iput-boolean v4, v9, Lsk;->e:Z

    move-object/from16 v33, v0

    move-object/from16 v31, v5

    move-object/from16 v35, v8

    move-object/from16 v34, v12

    goto/16 :goto_501

    .line 83
    :cond_266
    const-string v6, "X-Android-APK-Signed"

    .line 84
    invoke-virtual {v4, v6}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_28a

    .line 85
    invoke-virtual/range {p3 .. p3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_287

    .line 86
    sget-object v6, Lm0;->t:Lm0;

    move-object/from16 v31, v5

    .line 87
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 88
    invoke-virtual {v1, v6, v5}, Lqk;->b(Lm0;[Ljava/lang/Object;)V

    :cond_27f
    :goto_27f
    move-object/from16 v33, v0

    move-object/from16 v35, v8

    move-object/from16 v34, v12

    goto/16 :goto_315

    :cond_287
    move-object/from16 v31, v5

    goto :goto_27f

    :cond_28a
    move-object/from16 v31, v5

    .line 89
    invoke-virtual/range {p2 .. p2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_27f

    .line 90
    invoke-virtual/range {p2 .. p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    move-object/from16 v33, v0

    .line 91
    new-instance v0, Ljava/util/HashSet;

    move-object/from16 v34, v12

    const/4 v12, 0x1

    invoke-direct {v0, v12}, Ljava/util/HashSet;-><init>(I)V

    .line 92
    new-instance v12, Ljava/util/StringTokenizer;

    move-object/from16 v35, v8

    const-string v8, ","

    invoke-direct {v12, v6, v8}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :catch_2a9
    :cond_2a9
    :goto_2a9
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v6

    if-eqz v6, :cond_2e1

    .line 94
    invoke-virtual {v12}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 95
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2a9

    .line 96
    :try_start_2bd
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_2c1
    .catch Ljava/lang/Exception; {:try_start_2bd .. :try_end_2c1} :catch_2a9

    .line 97
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2d3

    .line 98
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2a9

    .line 99
    :cond_2d3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v14, v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 100
    sget-object v8, Lm0;->y:Lm0;

    invoke-virtual {v1, v8, v6}, Lqk;->b(Lm0;[Ljava/lang/Object;)V

    goto :goto_2a9

    .line 101
    :cond_2e1
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2e5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_315

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v6, p3

    .line 102
    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_310

    move-object/from16 v8, p2

    .line 103
    invoke-virtual {v8, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object/from16 v36, v0

    .line 104
    sget-object v0, Lm0;->z:Lm0;

    .line 105
    filled-new-array {v14, v5, v12}, [Ljava/lang/Object;

    move-result-object v5

    .line 106
    invoke-virtual {v1, v0, v5}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_312

    :cond_310
    move-object/from16 v36, v0

    :goto_312
    move-object/from16 v0, v36

    goto :goto_2e5

    .line 107
    :cond_315
    :goto_315
    invoke-virtual {v1}, Lqk;->c()Z

    move-result v0

    if-nez v0, :cond_501

    .line 108
    const-string v0, "Created-By"

    invoke-virtual {v4, v0}, Lmf;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32e

    .line 109
    const-string v5, "signtool"

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v12, -0x1

    if-eq v0, v12, :cond_32e

    const/4 v0, 0x1

    goto :goto_32f

    :cond_32e
    const/4 v0, 0x0

    :goto_32f
    if-eqz v0, :cond_333

    move-object v5, v10

    goto :goto_335

    .line 110
    :cond_333
    const-string v5, "-Digest-Manifest"

    .line 111
    :goto_335
    invoke-static {v4, v5, v2}, Ltk;->a(Lmf;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v5

    .line 112
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v23

    if-eqz v23, :cond_34d

    .line 113
    sget-object v5, Lm0;->s:Lm0;

    .line 114
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v7

    .line 115
    invoke-virtual {v1, v5, v7}, Lqk;->b(Lm0;[Ljava/lang/Object;)V

    move/from16 v37, v0

    const/16 v36, 0x0

    goto :goto_396

    .line 116
    :cond_34d
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    move/from16 v37, v0

    const/4 v0, 0x0

    const/16 v36, 0x1

    :goto_356
    if-ge v0, v12, :cond_396

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v38

    add-int/lit8 v0, v0, 0x1

    move/from16 v39, v0

    move-object/from16 v0, v38

    check-cast v0, Lpk;

    move-object/from16 v38, v5

    .line 117
    iget-object v5, v0, Lpk;->a:Ljava/lang/String;

    .line 118
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    .line 119
    invoke-virtual {v6, v13}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v6

    .line 120
    iget-object v0, v0, Lpk;->b:[B

    .line 121
    invoke-static {v0, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v40

    if-nez v40, :cond_391

    .line 122
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-static {v8, v6}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v6

    .line 123
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-static {v8, v0}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v11, v5, v14, v6, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 124
    invoke-virtual {v1, v7, v0}, Lqk;->b(Lm0;[Ljava/lang/Object;)V

    const/16 v36, 0x0

    :cond_391
    move-object/from16 v5, v38

    move/from16 v0, v39

    goto :goto_356

    :cond_396
    :goto_396
    if-nez v37, :cond_3ea

    .line 125
    const-string v0, "-Digest-Manifest-Main-Attributes"

    .line 126
    invoke-static {v4, v0, v2}, Ltk;->a(Lmf;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3ea

    .line 128
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_3a9
    if-ge v5, v4, :cond_3ea

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lpk;

    .line 129
    iget-object v7, v6, Lpk;->a:Ljava/lang/String;

    .line 130
    iget v8, v15, Lmf;->a:I

    .line 131
    iget v12, v15, Lmf;->b:I

    move-object/from16 v38, v0

    .line 132
    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 133
    invoke-virtual {v0, v13, v8, v12}, Ljava/security/MessageDigest;->update([BII)V

    .line 134
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 135
    iget-object v6, v6, Lpk;->b:[B

    .line 136
    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-nez v8, :cond_3e7

    .line 137
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-static {v8, v0}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v0

    .line 138
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-static {v8, v6}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v7, v14, v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 139
    sget-object v6, Lm0;->q:Lm0;

    invoke-virtual {v1, v6, v0}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    :cond_3e7
    move-object/from16 v0, v38

    goto :goto_3a9

    .line 140
    :cond_3ea
    invoke-virtual {v1}, Lqk;->c()Z

    move-result v0

    if-nez v0, :cond_501

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    :goto_3f5
    invoke-virtual/range {v32 .. v32}, Lnf;->d()Lmf;

    move-result-object v4

    if-eqz v4, :cond_3ff

    .line 143
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3f5

    .line 144
    :cond_3ff
    new-instance v4, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    .line 145
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_40e
    if-ge v7, v5, :cond_4ff

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lmf;

    const/4 v12, 0x1

    add-int/2addr v6, v12

    .line 146
    iget-object v12, v8, Lmf;->c:Ljava/lang/String;

    if-nez v12, :cond_430

    .line 147
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v14, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 148
    sget-object v4, Lm0;->i:Lm0;

    invoke-virtual {v1, v4, v0}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    const/4 v4, 0x1

    .line 149
    iput-boolean v4, v9, Lsk;->e:Z

    goto/16 :goto_501

    :cond_430
    move/from16 v32, v5

    const/4 v5, 0x1

    .line 150
    invoke-virtual {v4, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v38

    if-nez v38, :cond_446

    .line 151
    sget-object v0, Lm0;->w:Lm0;

    .line 152
    filled-new-array {v14, v12}, [Ljava/lang/Object;

    move-result-object v4

    .line 153
    invoke-virtual {v1, v0, v4}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    .line 154
    iput-boolean v5, v9, Lsk;->e:Z

    goto/16 :goto_501

    :cond_446
    if-eqz v36, :cond_450

    move-object/from16 v38, v0

    :goto_44a
    move/from16 v40, v6

    move/from16 v39, v7

    goto/16 :goto_4f5

    .line 155
    :cond_450
    invoke-virtual {v3, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v38

    move-object/from16 v5, v38

    check-cast v5, Lmf;

    move-object/from16 v38, v0

    .line 156
    sget-object v0, Lm0;->m:Lm0;

    if-nez v5, :cond_469

    .line 157
    filled-new-array {v12, v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 158
    invoke-virtual {v1, v0, v5}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    const/4 v12, 0x1

    .line 159
    iput-boolean v12, v9, Lsk;->e:Z

    goto :goto_44a

    .line 160
    :cond_469
    iget-object v12, v8, Lmf;->c:Ljava/lang/String;

    .line 161
    invoke-static {v8, v10, v2}, Ltk;->a(Lmf;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v8

    .line 162
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v39

    if-eqz v39, :cond_47d

    .line 163
    filled-new-array {v12, v14}, [Ljava/lang/Object;

    move-result-object v5

    .line 164
    invoke-virtual {v1, v0, v5}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_44a

    .line 165
    :cond_47d
    iget v0, v5, Lmf;->a:I

    .line 166
    iget v5, v5, Lmf;->b:I

    if-eqz v37, :cond_49a

    add-int v39, v0, v5

    add-int/lit8 v40, v39, -0x1

    move/from16 v41, v5

    .line 167
    aget-byte v5, v13, v40

    move/from16 v40, v6

    const/16 v6, 0xa

    if-ne v5, v6, :cond_49e

    add-int/lit8 v39, v39, -0x2

    aget-byte v5, v13, v39

    if-ne v5, v6, :cond_49e

    add-int/lit8 v5, v41, -0x1

    goto :goto_4a0

    :cond_49a
    move/from16 v41, v5

    move/from16 v40, v6

    :cond_49e
    move/from16 v5, v41

    .line 168
    :goto_4a0
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v39, v7

    const/4 v7, 0x0

    :goto_4a7
    if-ge v7, v6, :cond_4f5

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v41

    add-int/lit8 v7, v7, 0x1

    move/from16 v42, v6

    move-object/from16 v6, v41

    check-cast v6, Lpk;

    move/from16 v41, v7

    .line 169
    iget-object v7, v6, Lpk;->a:Ljava/lang/String;

    move-object/from16 v43, v8

    .line 170
    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v8

    .line 171
    invoke-virtual {v8, v13, v0, v5}, Ljava/security/MessageDigest;->update([BII)V

    .line 172
    invoke-virtual {v8}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v8

    .line 173
    iget-object v6, v6, Lpk;->b:[B

    .line 174
    invoke-static {v6, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v44

    if-nez v44, :cond_4ea

    move/from16 v44, v0

    .line 175
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-static {v0, v8}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v8

    invoke-static {v8, v6}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v12, v7, v14, v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 177
    sget-object v6, Lm0;->r:Lm0;

    invoke-virtual {v1, v6, v0}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_4ec

    :cond_4ea
    move/from16 v44, v0

    :goto_4ec
    move/from16 v7, v41

    move/from16 v6, v42

    move-object/from16 v8, v43

    move/from16 v0, v44

    goto :goto_4a7

    :cond_4f5
    :goto_4f5
    move/from16 v5, v32

    move-object/from16 v0, v38

    move/from16 v7, v39

    move/from16 v6, v40

    goto/16 :goto_40e

    .line 178
    :cond_4ff
    iput-object v4, v9, Lsk;->g:Ljava/util/HashSet;

    .line 179
    :cond_501
    :goto_501
    iget-boolean v0, v9, Lsk;->e:Z

    if-eqz v0, :cond_50f

    move-object/from16 v0, v35

    .line 180
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v33

    move-object/from16 v4, v34

    goto :goto_524

    .line 181
    :cond_50f
    invoke-virtual {v1}, Lqk;->c()Z

    move-result v0

    if-eqz v0, :cond_51d

    move-object/from16 v4, v34

    .line 182
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v33

    goto :goto_524

    :cond_51d
    move-object/from16 v1, v33

    move-object/from16 v4, v34

    .line 183
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_524
    move-object v0, v1

    move-object v12, v4

    move-object/from16 v10, v24

    move-object/from16 v8, v25

    move/from16 v14, v26

    move/from16 v9, v27

    move-object/from16 v1, v28

    move-object/from16 v6, v29

    move-object/from16 v4, v30

    move-object/from16 v5, v31

    const/16 p1, 0x1

    goto/16 :goto_20d

    :cond_53a
    move-object v1, v0

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object/from16 v29, v6

    move-object v0, v8

    move-object v4, v12

    .line 184
    invoke-virtual/range {v31 .. v31}, Lrk;->b()Z

    move-result v5

    if-eqz v5, :cond_54d

    move-object/from16 v5, v31

    goto/16 :goto_7a5

    .line 185
    :cond_54d
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_55f

    const/4 v12, 0x0

    .line 186
    new-array v0, v12, [Ljava/lang/Object;

    move-object/from16 v1, v30

    move-object/from16 v5, v31

    .line 187
    invoke-virtual {v5, v1, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto/16 :goto_7a5

    :cond_55f
    move-object/from16 v5, v31

    .line 188
    new-instance v6, Ljava/util/ArrayList;

    move-object/from16 v8, v29

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 189
    sget-object v9, Ln2;->i:Lk1;

    invoke-static {v6, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 190
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    move-object/from16 v13, v16

    move-object v14, v13

    const/4 v12, 0x0

    :goto_575
    const-string v15, "/"

    if-ge v12, v9, :cond_6e7

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v12, v12, 0x1

    move-object/from16 p2, v6

    move-object/from16 v6, v16

    check-cast v6, Ln2;

    move/from16 p3, v9

    .line 191
    iget-object v9, v6, Ln2;->g:Ljava/lang/String;

    move/from16 v16, v12

    move-object/from16 v12, v25

    .line 192
    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_595

    const/4 v15, 0x0

    goto :goto_59d

    .line 193
    :cond_595
    invoke-virtual {v9, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    const/16 v18, 0x1

    xor-int/lit8 v15, v15, 0x1

    :goto_59d
    if-nez v15, :cond_5a9

    move-object/from16 v35, v0

    move-object/from16 v25, v3

    :goto_5a3
    move-object/from16 v34, v4

    move-object/from16 v26, v12

    goto/16 :goto_61f

    .line 194
    :cond_5a9
    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lmf;

    move-object/from16 v25, v3

    .line 195
    sget-object v3, Lm0;->l:Lm0;

    if-nez v15, :cond_5bf

    .line 196
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v6

    .line 197
    invoke-virtual {v5, v3, v6}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    move-object/from16 v35, v0

    goto :goto_5a3

    :cond_5bf
    move-object/from16 v35, v0

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    move-object/from16 v34, v4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 199
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    move-object/from16 v26, v12

    const/4 v12, 0x0

    :goto_5d3
    if-ge v12, v4, :cond_5f3

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v12, v12, 0x1

    move/from16 v23, v4

    move-object/from16 v4, v18

    check-cast v4, Lsk;

    move/from16 v18, v12

    .line 200
    iget-object v12, v4, Lsk;->g:Ljava/util/HashSet;

    .line 201
    invoke-virtual {v12, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5ee

    .line 202
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5ee
    move/from16 v12, v18

    move/from16 v4, v23

    goto :goto_5d3

    .line 203
    :cond_5f3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_603

    .line 204
    sget-object v0, Lm0;->n:Lm0;

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v3

    .line 205
    invoke-virtual {v5, v0, v3}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_61f

    :cond_603
    if-nez v13, :cond_608

    move-object v13, v0

    move-object v14, v9

    goto :goto_62f

    .line 206
    :cond_608
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_62f

    .line 207
    invoke-static {v13}, Ltk;->b(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v3

    .line 208
    invoke-static {v0}, Ltk;->b(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v0

    filled-new-array {v14, v3, v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 209
    sget-object v3, Lm0;->o:Lm0;

    invoke-virtual {v5, v3, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    :goto_61f
    move-object/from16 v6, p2

    move/from16 v9, p3

    move/from16 v12, v16

    :goto_625
    move-object/from16 v3, v25

    move-object/from16 v25, v26

    move-object/from16 v4, v34

    move-object/from16 v0, v35

    goto/16 :goto_575

    .line 210
    :cond_62f
    :goto_62f
    new-instance v0, Ljava/util/ArrayList;

    .line 211
    invoke-static {v15, v10, v2}, Ltk;->a(Lmf;Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 212
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_64c

    .line 213
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 214
    invoke-virtual {v5, v3, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    move-object v15, v13

    move-object/from16 v18, v14

    move-wide/from16 v13, v21

    goto/16 :goto_6c0

    .line 215
    :cond_64c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Ljava/security/MessageDigest;

    const/4 v4, 0x0

    .line 216
    :goto_653
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v4, v12, :cond_66a

    .line 217
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lpk;

    iget-object v12, v12, Lpk;->a:Ljava/lang/String;

    .line 218
    invoke-static {v12}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v12

    .line 219
    aput-object v12, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_653

    .line 220
    :cond_66a
    :try_start_66a
    new-instance v4, Lo0;

    const/4 v12, 0x5

    invoke-direct {v4, v3, v12}, Lo0;-><init>(Ljava/lang/Object;B)V

    move-object/from16 v12, p0

    move-object v15, v13

    move-object/from16 v18, v14

    move-wide/from16 v13, v21

    .line 221
    invoke-static {v12, v6, v13, v14, v4}, Lxe;->b(Lr8;Ln2;JLq8;)V
    :try_end_67a
    .catch Lkl; {:try_start_66a .. :try_end_67a} :catch_6da
    .catch Ljava/io/IOException; {:try_start_66a .. :try_end_67a} :catch_6cd

    const/4 v4, 0x0

    .line 222
    :goto_67b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_6c0

    .line 223
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lpk;

    .line 224
    aget-object v21, v3, v4

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v21}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    move-object/from16 v21, v3

    .line 225
    iget-object v3, v6, Lpk;->b:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_6b7

    .line 226
    iget-object v3, v6, Lpk;->a:Ljava/lang/String;

    move/from16 v23, v4

    .line 227
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v4

    invoke-static {v4, v0}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v0

    .line 228
    invoke-static {}, Log;->g()Ljava/util/Base64$Encoder;

    move-result-object v4

    iget-object v6, v6, Lpk;->b:[B

    invoke-static {v4, v6}, Log;->e(Ljava/util/Base64$Encoder;[B)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v9, v3, v11, v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 229
    invoke-virtual {v5, v7, v0}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    goto :goto_6b9

    :cond_6b7
    move/from16 v23, v4

    :goto_6b9
    add-int/lit8 v4, v23, 0x1

    move-object/from16 v3, v21

    move-object/from16 v0, v22

    goto :goto_67b

    :cond_6c0
    :goto_6c0
    move-object/from16 v6, p2

    move/from16 v9, p3

    move-wide/from16 v21, v13

    move-object v13, v15

    move/from16 v12, v16

    move-object/from16 v14, v18

    goto/16 :goto_625

    :catch_6cd
    move-exception v0

    .line 230
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Failed to read entry: "

    invoke-virtual {v2, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_6da
    move-exception v0

    .line 231
    new-instance v1, Lo;

    move-object/from16 v3, v20

    invoke-virtual {v3, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 233
    throw v1

    :cond_6e7
    move-object/from16 v35, v0

    move-object/from16 v34, v4

    move-object/from16 v26, v25

    if-nez v13, :cond_6fa

    .line 234
    sget-object v0, Lm0;->e:Lm0;

    const/4 v4, 0x0

    new-array v2, v4, [Ljava/lang/Object;

    .line 235
    invoke-virtual {v5, v0, v2}, Lrk;->a(Lm0;[Ljava/lang/Object;)V

    .line 236
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    goto :goto_700

    :cond_6fa
    const/4 v4, 0x0

    .line 237
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v13}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 238
    :goto_700
    invoke-virtual {v5}, Lrk;->b()Z

    move-result v2

    if-nez v2, :cond_7a5

    .line 239
    new-instance v2, Ljava/util/HashSet;

    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v12, 0x1

    shl-int/2addr v3, v12

    add-int/2addr v3, v12

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    move-object/from16 v6, v19

    .line 240
    iget-object v3, v6, Ln2;->g:Ljava/lang/String;

    .line 241
    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_71d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_738

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lsk;

    .line 243
    iget-object v7, v6, Lsk;->d:Ln2;

    .line 244
    iget-object v7, v7, Ln2;->g:Ljava/lang/String;

    .line 245
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 246
    iget-object v6, v6, Lsk;->c:Ln2;

    .line 247
    iget-object v6, v6, Ln2;->g:Ljava/lang/String;

    .line 248
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_71d

    .line 249
    :cond_738
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v6, v4

    :goto_73d
    if-ge v6, v3, :cond_775

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ln2;

    .line 250
    iget-object v7, v7, Ln2;->g:Ljava/lang/String;

    move-object/from16 v10, v26

    .line 251
    invoke-virtual {v7, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_76e

    .line 252
    invoke-virtual {v7, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_76e

    .line 253
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_76e

    .line 254
    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 255
    new-instance v9, Ln0;

    sget-object v11, Lm0;->A:Lm0;

    invoke-direct {v9, v11, v7}, Ln0;-><init>(Lm0;[Ljava/lang/Object;)V

    move-object/from16 v7, v24

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_770

    :cond_76e
    move-object/from16 v7, v24

    :goto_770
    move-object/from16 v24, v7

    move-object/from16 v26, v10

    goto :goto_73d

    .line 256
    :cond_775
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v8, v4

    :goto_77a
    if-ge v8, v2, :cond_7a2

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v8, v8, 0x1

    check-cast v3, Lsk;

    .line 257
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_794

    .line 258
    iget-object v3, v3, Lsk;->b:Lqk;

    move-object/from16 v4, v34

    .line 259
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v35

    goto :goto_79d

    :cond_794
    move-object/from16 v4, v34

    .line 260
    iget-object v3, v3, Lsk;->b:Lqk;

    move-object/from16 v6, v35

    .line 261
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_79d
    move-object/from16 v34, v4

    move-object/from16 v35, v6

    goto :goto_77a

    :cond_7a2
    const/4 v3, 0x1

    .line 262
    iput-boolean v3, v5, Lrk;->a:Z

    :cond_7a5
    :goto_7a5
    return-object v5

    :cond_7a6
    move-object/from16 v25, v3

    move-object/from16 v30, v4

    move-object v7, v10

    move-object/from16 v17, v13

    move-object/from16 v3, v20

    move-wide/from16 v13, v21

    move/from16 v20, p1

    move-object v4, v1

    move-object v10, v8

    move-object v1, v12

    move-object/from16 v12, p0

    move-object v8, v6

    move-object/from16 v6, v19

    .line 263
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    add-int/lit8 v22, v0, 0x1

    move-object/from16 v0, v21

    check-cast v0, Lsk;

    move-object/from16 v28, v4

    .line 264
    iget-object v4, v0, Lsk;->c:Ln2;

    move-object/from16 v31, v5

    iget-object v5, v0, Lsk;->b:Lqk;

    move-object/from16 v24, v7

    .line 265
    iget-object v7, v0, Lsk;->d:Ln2;

    move-object/from16 v29, v8

    iget-object v8, v7, Ln2;->g:Ljava/lang/String;

    .line 266
    :try_start_7d5
    invoke-static {v12, v7, v13, v14}, Lxe;->a(Lr8;Ln2;J)[B

    move-result-object v7
    :try_end_7d9
    .catch Lkl; {:try_start_7d5 .. :try_end_7d9} :catch_832

    move-object/from16 p1, v7

    .line 267
    :try_start_7db
    invoke-static {v12, v4, v13, v14}, Lxe;->a(Lr8;Ln2;J)[B

    move-result-object v7

    iput-object v7, v0, Lsk;->f:[B
    :try_end_7e1
    .catch Lkl; {:try_start_7db .. :try_end_7e1} :catch_825

    .line 268
    :try_start_7e1
    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-class v4, Lv7;

    invoke-static {v0, v4}, Lj6;->m(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7eb
    .catch Li1; {:try_start_7e1 .. :try_end_7eb} :catch_7f4

    if-nez v0, :cond_7ee

    .line 269
    throw v16

    .line 270
    :cond_7ee
    :try_start_7ee
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
    :try_end_7f4
    .catch Li1; {:try_start_7ee .. :try_end_7f4} :catch_7f4

    :catch_7f4
    move-exception v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 272
    sget-object v4, Lm0;->v:Lm0;

    .line 273
    filled-new-array {v8, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 274
    invoke-virtual {v5, v4, v0}, Lqk;->a(Lm0;[Ljava/lang/Object;)V

    .line 275
    invoke-virtual {v5}, Lqk;->c()Z

    move-result v0

    if-eqz v0, :cond_80a

    .line 276
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_80a
    move-object/from16 v19, v6

    move-object v8, v10

    move/from16 p1, v20

    move/from16 v0, v22

    move-object/from16 v10, v24

    move-object/from16 v1, v28

    move-object/from16 v6, v29

    move-object/from16 v4, v30

    move-object/from16 v5, v31

    move-object/from16 v20, v3

    move-wide/from16 v21, v13

    move-object/from16 v13, v17

    move-object/from16 v3, v25

    goto/16 :goto_1f5

    :catch_825
    move-exception v0

    .line 277
    new-instance v1, Lo;

    .line 278
    iget-object v2, v4, Ln2;->g:Ljava/lang/String;

    .line 279
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 280
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 281
    throw v1

    :catch_832
    move-exception v0

    .line 282
    new-instance v1, Lo;

    .line 283
    invoke-virtual {v3, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 285
    throw v1

    :catch_83d
    move-exception v0

    move-object v6, v14

    .line 286
    new-instance v1, Lo;

    .line 287
    iget-object v2, v6, Ln2;->g:Ljava/lang/String;

    .line 288
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 289
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 290
    throw v1

    :cond_84b
    const/16 v16, 0x0

    .line 291
    const-string v0, "minSdkVersion ("

    const-string v1, ") > maxSdkVersion (2147483647)"

    invoke-static {v0, v2, v1}, Lbg;->d(Ljava/lang/String;ILjava/lang/Object;)V

    return-object v16
.end method
