.class public final Lv0;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    sget-object v1, Lm0;->y0:Lm0;

    .line 4
    .line 5
    sget-object v2, Lm0;->A0:Lm0;

    .line 6
    .line 7
    sget-object v3, Lm0;->z0:Lm0;

    .line 8
    .line 9
    sget-object v4, Lm0;->D0:Lm0;

    .line 10
    .line 11
    filled-new-array {v3, v4, v1, v2}, [Lm0;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    new-instance v0, Ljava/util/HashMap;

    .line 23
    .line 24
    const/4 v1, 0x2

    .line 25
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 26
    .line 27
    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const-string v2, "APK Signature Scheme v2"

    .line 33
    .line 34
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x3

    .line 38
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    const-string v2, "APK Signature Scheme v3"

    .line 43
    .line 44
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    sput-object v0, Lv0;->a:Ljava/util/HashMap;

    .line 48
    .line 49
    return-void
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

.method public static a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lu0;)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    check-cast p0, Ljava/security/cert/X509Certificate;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-nez p0, :cond_22

    .line 27
    .line 28
    sget-object p0, Lm0;->L0:Lm0;

    .line 29
    .line 30
    new-array p1, v0, [Ljava/lang/Object;

    .line 31
    .line 32
    invoke-virtual {p2, p0, p1}, Lu0;->a(Lm0;[Ljava/lang/Object;)V
    :try_end_22
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_1 .. :try_end_22} :catch_23

    .line 33
    .line 34
    .line 35
    :cond_22
    return-void

    .line 36
    :catch_23
    move-exception p0

    .line 37
    new-instance p1, Ljava/lang/RuntimeException;

    .line 38
    .line 39
    const-string p2, "Failed to encode APK signer cert"

    .line 40
    .line 41
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    .line 43
    .line 44
    throw p1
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

.method public static b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLu0;)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-eq v0, v1, :cond_f

    .line 8
    .line 9
    sget-object v0, Lm0;->J0:Lm0;

    .line 10
    .line 11
    new-array v1, v2, [Ljava/lang/Object;

    .line 12
    .line 13
    invoke-virtual {p3, v0, v1}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    :cond_f
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Ls0;

    .line 21
    .line 22
    iget-object v0, v0, Ls0;->a:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-static {p1, v0, p3}, Lv0;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lu0;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Ls0;

    .line 32
    .line 33
    iget-object p0, p0, Ls0;->c:Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-static {p0}, Lv0;->e(Ljava/util/ArrayList;)[B

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p2, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-nez p1, :cond_42

    .line 44
    .line 45
    const/4 p1, 0x3

    .line 46
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-static {p0}, Lk6;->m([B)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-static {p2}, Lk6;->m([B)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    filled-new-array {p1, p0, p2}, [Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    sget-object p1, Lm0;->M0:Lm0;

    .line 63
    .line 64
    invoke-virtual {p3, p1, p0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    :cond_42
    return-void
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
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    .line 1454
    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    .line 1460
    .line 1461
    .line 1462
    .line 1463
    .line 1464
    .line 1465
    .line 1466
    .line 1467
    .line 1468
    .line 1469
    .line 1470
    .line 1471
    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    .line 1477
    .line 1478
    .line 1479
    .line 1480
    .line 1481
    .line 1482
    .line 1483
    .line 1484
    .line 1485
    .line 1486
    .line 1487
    .line 1488
    .line 1489
    .line 1490
    .line 1491
    .line 1492
    .line 1493
    .line 1494
    .line 1495
    .line 1496
    .line 1497
    .line 1498
    .line 1499
    .line 1500
    .line 1501
    .line 1502
    .line 1503
    .line 1504
    .line 1505
    .line 1506
    .line 1507
    .line 1508
    .line 1509
    .line 1510
    .line 1511
    .line 1512
    .line 1513
    .line 1514
    .line 1515
    .line 1516
    .line 1517
    .line 1518
    .line 1519
    .line 1520
    .line 1521
    .line 1522
    .line 1523
    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    .line 1529
    .line 1530
    .line 1531
    .line 1532
    .line 1533
    .line 1534
    .line 1535
    .line 1536
    .line 1537
    .line 1538
    .line 1539
    .line 1540
    .line 1541
    .line 1542
    .line 1543
    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    .line 1832
    .line 1833
    .line 1834
    .line 1835
    .line 1836
    .line 1837
    .line 1838
    .line 1839
    .line 1840
    .line 1841
    .line 1842
    .line 1843
    .line 1844
    .line 1845
    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
.end method

.method public static c(Ljava/util/ArrayList;Ljava/util/HashMap;)V
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :cond_5
    :goto_5
    if-ge v1, v0, :cond_1f

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    add-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    check-cast v2, Ly;

    .line 15
    .line 16
    iget v3, v2, Ly;->a:I

    .line 17
    .line 18
    invoke-static {v3}, Loi;->a(I)Loi;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    if-eqz v3, :cond_5

    .line 23
    .line 24
    iget-object v3, v3, Loi;->d:Lu7;

    .line 25
    .line 26
    iget-object v2, v2, Ly;->b:[B

    .line 27
    .line 28
    invoke-virtual {p1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    goto :goto_5

    .line 32
    :cond_1f
    return-void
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

.method public static d(Lb0;)Ljava/util/HashMap;
    .registers 5

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lb0;->g:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x0

    .line 13
    :goto_c
    if-ge v2, v1, :cond_1c

    .line 14
    .line 15
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    add-int/lit8 v2, v2, 0x1

    .line 20
    .line 21
    check-cast v3, La0;

    .line 22
    .line 23
    iget-object v3, v3, La0;->g:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-static {v3, v0}, Lv0;->c(Ljava/util/ArrayList;Ljava/util/HashMap;)V

    .line 26
    .line 27
    .line 28
    goto :goto_c

    .line 29
    :cond_1c
    return-object v0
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

.method public static e(Ljava/util/ArrayList;)[B
    .registers 5

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p0, v0}, Lv0;->c(Ljava/util/ArrayList;Ljava/util/HashMap;)V

    .line 7
    .line 8
    .line 9
    sget-object p0, Lj6;->a:[Lu7;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_b
    const/4 v2, 0x3

    .line 13
    if-ge v1, v2, :cond_20

    .line 14
    .line 15
    aget-object v2, p0, v1

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_1d

    .line 22
    .line 23
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, [B

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_b

    .line 33
    :cond_20
    const/4 p0, 0x0

    .line 34
    return-object p0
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
.method public final f(Lia;)Lu0;
    .registers 24

    .line 1
    const/4 v8, 0x3

    .line 2
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v9

    .line 6
    const/16 v0, 0x1f

    .line 7
    .line 8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v10

    .line 12
    const/4 v11, 0x2

    .line 13
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v12

    .line 17
    :try_start_10
    invoke-static/range {p1 .. p1}, Lfj;->b(Lia;)Lg0;

    .line 18
    .line 19
    .line 20
    move-result-object v2
    :try_end_14
    .catch Lkl; {:try_start_10 .. :try_end_14} :catch_626

    .line 21
    iget-wide v13, v2, Lg0;->a:J

    .line 22
    .line 23
    new-instance v15, Lu0;

    .line 24
    .line 25
    invoke-direct {v15}, Lu0;-><init>()V

    .line 26
    .line 27
    .line 28
    new-instance v1, Ljava/util/HashMap;

    .line 29
    .line 30
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 31
    .line 32
    .line 33
    sget-object v3, Lv0;->a:Ljava/util/HashMap;

    .line 34
    .line 35
    new-instance v4, Ljava/util/HashSet;

    .line 36
    .line 37
    invoke-direct {v4, v11}, Ljava/util/HashSet;-><init>(I)V

    .line 38
    .line 39
    .line 40
    sget v5, Lci;->a:I

    .line 41
    .line 42
    const/4 v5, 0x1

    .line 43
    const v7, 0x7fffffff

    .line 44
    .line 45
    .line 46
    move/from16 v16, v7

    .line 47
    .line 48
    :try_start_2f
    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    .line 49
    .line 50
    .line 51
    move-result-object v7
    :try_end_33
    .catch Lc0; {:try_start_2f .. :try_end_33} :catch_8e

    .line 52
    move-object/from16 v17, v4

    .line 53
    .line 54
    :try_start_35
    new-instance v4, Lb0;

    .line 55
    .line 56
    invoke-direct {v4, v0}, Lb0;-><init>(I)V
    :try_end_3a
    .catch Lc0; {:try_start_35 .. :try_end_3a} :catch_87

    .line 57
    .line 58
    .line 59
    move-object v0, v3

    .line 60
    :try_start_3b
    new-instance v3, Ljava/util/HashSet;

    .line 61
    .line 62
    invoke-direct {v3, v5}, Ljava/util/HashSet;-><init>(I)V
    :try_end_40
    .catch Lc0; {:try_start_3b .. :try_end_40} :catch_83

    .line 63
    .line 64
    .line 65
    move-object/from16 v18, v0

    .line 66
    .line 67
    :try_start_42
    new-instance v0, Luk;
    :try_end_44
    .catch Lc0; {:try_start_42 .. :try_end_44} :catch_7d

    .line 68
    .line 69
    const v6, 0x1b93ad61

    .line 70
    .line 71
    .line 72
    move-object v8, v1

    .line 73
    move/from16 v5, v16

    .line 74
    .line 75
    move-object/from16 v11, v17

    .line 76
    .line 77
    move-object/from16 v20, v18

    .line 78
    .line 79
    move-object/from16 v1, p1

    .line 80
    .line 81
    :try_start_50
    invoke-direct/range {v0 .. v7}, Luk;-><init>(Lia;Lg0;Ljava/util/HashSet;Lb0;IILjava/util/OptionalInt;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0}, Luk;->b()Lb0;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-virtual {v11, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    iget-object v1, v0, Lb0;->g:Ljava/util/ArrayList;

    .line 92
    .line 93
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    new-instance v3, Lj0;

    .line 98
    .line 99
    const/4 v4, 0x0

    .line 100
    invoke-direct {v3, v4}, Lj0;-><init>(B)V

    .line 101
    .line 102
    .line 103
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    invoke-interface {v1}, Ljava/util/stream/IntStream;->min()Ljava/util/OptionalInt;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-virtual {v1, v4}, Ljava/util/OptionalInt;->orElse(I)I

    .line 112
    .line 113
    .line 114
    move-result v6
    :try_end_72
    .catch Lc0; {:try_start_50 .. :try_end_72} :catch_8c

    .line 115
    :try_start_72
    invoke-virtual {v15, v0}, Lu0;->d(Lb0;)V

    .line 116
    .line 117
    .line 118
    invoke-static {v0}, Lv0;->d(Lb0;)Ljava/util/HashMap;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-virtual {v8, v10, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7c
    .catch Lc0; {:try_start_72 .. :try_end_7c} :catch_93

    .line 123
    .line 124
    .line 125
    goto :goto_93

    .line 126
    :catch_7d
    move-object v8, v1

    .line 127
    move-object/from16 v11, v17

    .line 128
    .line 129
    move-object/from16 v20, v18

    .line 130
    .line 131
    goto :goto_8c

    .line 132
    :catch_83
    move-object/from16 v20, v0

    .line 133
    .line 134
    move-object v8, v1

    .line 135
    goto :goto_8a

    .line 136
    :catch_87
    move-object v8, v1

    .line 137
    move-object/from16 v20, v3

    .line 138
    .line 139
    :goto_8a
    move-object/from16 v11, v17

    .line 140
    .line 141
    :catch_8c
    :goto_8c
    const/4 v6, 0x0

    .line 142
    goto :goto_93

    .line 143
    :catch_8e
    move-object v8, v1

    .line 144
    move-object/from16 v20, v3

    .line 145
    .line 146
    move-object v11, v4

    .line 147
    goto :goto_8c

    .line 148
    :catch_93
    :goto_93
    invoke-virtual {v15}, Lu0;->b()Z

    .line 149
    .line 150
    .line 151
    move-result v0

    .line 152
    if-nez v0, :cond_60c

    .line 153
    .line 154
    :try_start_99
    sget v0, Lci;->a:I

    .line 155
    .line 156
    invoke-static {}, Ljava/util/OptionalInt;->empty()Ljava/util/OptionalInt;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    if-lez v6, :cond_a5

    .line 161
    .line 162
    invoke-static {v6}, Ljava/util/OptionalInt;->of(I)Ljava/util/OptionalInt;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    :cond_a5
    move-object v7, v0

    .line 167
    new-instance v4, Lb0;

    .line 168
    .line 169
    const/4 v0, 0x3

    .line 170
    invoke-direct {v4, v0}, Lb0;-><init>(I)V

    .line 171
    .line 172
    .line 173
    new-instance v3, Ljava/util/HashSet;

    .line 174
    .line 175
    const/4 v0, 0x1

    .line 176
    invoke-direct {v3, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 177
    .line 178
    .line 179
    new-instance v0, Luk;
    :try_end_b4
    .catch Lc0; {:try_start_99 .. :try_end_b4} :catch_d0

    .line 180
    .line 181
    const v6, -0xfac9740

    .line 182
    .line 183
    .line 184
    const/16 v5, 0x1c

    .line 185
    .line 186
    move-object/from16 v1, p1

    .line 187
    .line 188
    :try_start_bb
    invoke-direct/range {v0 .. v7}, Luk;-><init>(Lia;Lg0;Ljava/util/HashSet;Lb0;IILjava/util/OptionalInt;)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {v0}, Luk;->b()Lb0;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-virtual {v11, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    invoke-virtual {v15, v0}, Lu0;->d(Lb0;)V

    .line 199
    .line 200
    .line 201
    invoke-static {v0}, Lv0;->d(Lb0;)Ljava/util/HashMap;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    invoke-virtual {v8, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_cf
    .catch Lc0; {:try_start_bb .. :try_end_cf} :catch_d2

    .line 206
    .line 207
    .line 208
    goto :goto_e0

    .line 209
    :catch_d0
    move-object/from16 v1, p1

    .line 210
    .line 211
    :catch_d2
    invoke-virtual {v11, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    move-result v0

    .line 215
    if-eqz v0, :cond_e0

    .line 216
    .line 217
    sget-object v0, Lm0;->H0:Lm0;

    .line 218
    .line 219
    const/4 v4, 0x0

    .line 220
    new-array v3, v4, [Ljava/lang/Object;

    .line 221
    .line 222
    invoke-virtual {v15, v0, v3}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 223
    .line 224
    .line 225
    :cond_e0
    :goto_e0
    invoke-virtual {v15}, Lu0;->b()Z

    .line 226
    .line 227
    .line 228
    move-result v0

    .line 229
    if-nez v0, :cond_60c

    .line 230
    .line 231
    const/16 v0, 0x1b

    .line 232
    .line 233
    move-object/from16 v3, v20

    .line 234
    .line 235
    :try_start_ea
    invoke-static {v1, v2, v3, v11, v0}, Lo2;->p(Lia;Lg0;Ljava/util/HashMap;Ljava/util/HashSet;I)Lb0;

    .line 236
    .line 237
    .line 238
    move-result-object v4

    .line 239
    invoke-virtual {v11, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    invoke-virtual {v15, v4}, Lu0;->d(Lb0;)V

    .line 243
    .line 244
    .line 245
    invoke-static {v4}, Lv0;->d(Lb0;)Ljava/util/HashMap;

    .line 246
    .line 247
    .line 248
    move-result-object v4

    .line 249
    invoke-virtual {v8, v12, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_fb
    .catch Lc0; {:try_start_ea .. :try_end_fb} :catch_fb

    .line 250
    .line 251
    .line 252
    :catch_fb
    invoke-virtual {v15}, Lu0;->b()Z

    .line 253
    .line 254
    .line 255
    move-result v4

    .line 256
    if-nez v4, :cond_60c

    .line 257
    .line 258
    sget-object v4, Ltk;->a:[Ljava/lang/String;

    .line 259
    .line 260
    invoke-static {v1, v2}, Lk6;->i(Lia;Lg0;)Ljava/util/ArrayList;

    .line 261
    .line 262
    .line 263
    move-result-object v4

    .line 264
    :try_start_107
    iget-wide v5, v2, Lg0;->a:J

    .line 265
    .line 266
    const-wide/16 v9, 0x0

    .line 267
    .line 268
    invoke-virtual {v1, v9, v10, v5, v6}, Lia;->e(JJ)Lr8;

    .line 269
    .line 270
    .line 271
    move-result-object v5

    .line 272
    const-string v6, "AndroidManifest.xml"

    .line 273
    .line 274
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 275
    .line 276
    .line 277
    move-result v7

    .line 278
    const/4 v9, 0x0

    .line 279
    :cond_116
    if-ge v9, v7, :cond_12b

    .line 280
    .line 281
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v17

    .line 285
    add-int/lit8 v9, v9, 0x1

    .line 286
    .line 287
    move-object/from16 v10, v17

    .line 288
    .line 289
    check-cast v10, Ln2;

    .line 290
    .line 291
    iget-object v0, v10, Ln2;->g:Ljava/lang/String;

    .line 292
    .line 293
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 294
    .line 295
    .line 296
    move-result v0

    .line 297
    if-eqz v0, :cond_116

    .line 298
    .line 299
    goto :goto_12c

    .line 300
    :cond_12b
    const/4 v10, 0x0

    .line 301
    :goto_12c
    if-eqz v10, :cond_615

    .line 302
    .line 303
    move-object v0, v5

    .line 304
    check-cast v0, Lia;

    .line 305
    .line 306
    invoke-virtual {v0}, Lia;->size()J

    .line 307
    .line 308
    .line 309
    move-result-wide v6

    .line 310
    invoke-static {v5, v10, v6, v7}, Lxe;->a(Lr8;Ln2;J)[B

    .line 311
    .line 312
    .line 313
    move-result-object v0

    .line 314
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 315
    .line 316
    .line 317
    move-result-object v0
    :try_end_13d
    .catch Lkl; {:try_start_107 .. :try_end_13d} :catch_61d

    .line 318
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 319
    .line 320
    .line 321
    move-result-object v4

    .line 322
    :try_start_141
    const-string v5, "manifest"

    .line 323
    .line 324
    const v6, 0x101054c

    .line 325
    .line 326
    .line 327
    invoke-static {v4, v5, v6}, Lfj;->c(Ljava/nio/ByteBuffer;Ljava/lang/String;I)I

    .line 328
    .line 329
    .line 330
    move-result v5
    :try_end_14a
    .catch Lo; {:try_start_141 .. :try_end_14a} :catch_14c

    .line 331
    :goto_14a
    const/4 v4, 0x1

    .line 332
    goto :goto_14e

    .line 333
    :catch_14c
    const/4 v5, 0x1

    .line 334
    goto :goto_14a

    .line 335
    :goto_14e
    if-le v5, v4, :cond_163

    .line 336
    .line 337
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    .line 338
    .line 339
    .line 340
    move-result v4

    .line 341
    if-eqz v4, :cond_163

    .line 342
    .line 343
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 344
    .line 345
    .line 346
    move-result-object v4

    .line 347
    filled-new-array {v4}, [Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    move-result-object v4

    .line 351
    sget-object v5, Lm0;->C:Lm0;

    .line 352
    .line 353
    invoke-virtual {v15, v5, v4}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 354
    .line 355
    .line 356
    :cond_163
    sget-object v4, Ltk;->a:[Ljava/lang/String;

    .line 357
    .line 358
    invoke-static {v1, v2}, Lk6;->i(Lia;Lg0;)Ljava/util/ArrayList;

    .line 359
    .line 360
    .line 361
    move-result-object v4

    .line 362
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    .line 363
    .line 364
    .line 365
    move-result v5

    .line 366
    const-string v6, "Failed to read APK"

    .line 367
    .line 368
    iget-object v7, v15, Lu0;->b:Ljava/util/ArrayList;

    .line 369
    .line 370
    iget-object v9, v15, Lu0;->d:Ljava/util/ArrayList;

    .line 371
    .line 372
    if-eqz v5, :cond_229

    .line 373
    .line 374
    const/16 v5, 0x1b

    .line 375
    .line 376
    invoke-static {v1, v2, v3, v11, v5}, Ltk;->c(Lia;Lg0;Ljava/util/HashMap;Ljava/util/HashSet;I)Lrk;

    .line 377
    .line 378
    .line 379
    move-result-object v3

    .line 380
    iget-boolean v5, v3, Lrk;->a:Z

    .line 381
    .line 382
    iput-boolean v5, v15, Lu0;->l:Z

    .line 383
    .line 384
    iget-object v5, v15, Lu0;->a:Ljava/util/ArrayList;

    .line 385
    .line 386
    iget-object v10, v3, Lrk;->e:Ljava/util/ArrayList;

    .line 387
    .line 388
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 389
    .line 390
    .line 391
    iget-object v5, v3, Lrk;->d:Ljava/util/ArrayList;

    .line 392
    .line 393
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 394
    .line 395
    .line 396
    iget-object v5, v3, Lrk;->b:Ljava/util/ArrayList;

    .line 397
    .line 398
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 399
    .line 400
    .line 401
    move-result v10

    .line 402
    const/4 v11, 0x0

    .line 403
    :goto_192
    if-ge v11, v10, :cond_1af

    .line 404
    .line 405
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    move-result-object v17

    .line 409
    add-int/lit8 v11, v11, 0x1

    .line 410
    .line 411
    move-object/from16 v20, v0

    .line 412
    .line 413
    move-object/from16 v0, v17

    .line 414
    .line 415
    check-cast v0, Lqk;

    .line 416
    .line 417
    move-object/from16 v17, v5

    .line 418
    .line 419
    new-instance v5, Lp0;

    .line 420
    .line 421
    invoke-direct {v5, v0}, Lp0;-><init>(Lqk;)V

    .line 422
    .line 423
    .line 424
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 425
    .line 426
    .line 427
    move-object/from16 v5, v17

    .line 428
    .line 429
    move-object/from16 v0, v20

    .line 430
    .line 431
    goto :goto_192

    .line 432
    :cond_1af
    move-object/from16 v20, v0

    .line 433
    .line 434
    iget-object v0, v3, Lrk;->c:Ljava/util/ArrayList;

    .line 435
    .line 436
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 437
    .line 438
    .line 439
    move-result v3

    .line 440
    const/4 v5, 0x0

    .line 441
    :goto_1b8
    if-ge v5, v3, :cond_1cd

    .line 442
    .line 443
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    move-result-object v10

    .line 447
    add-int/lit8 v5, v5, 0x1

    .line 448
    .line 449
    check-cast v10, Lqk;

    .line 450
    .line 451
    new-instance v11, Lp0;

    .line 452
    .line 453
    invoke-direct {v11, v10}, Lp0;-><init>(Lqk;)V

    .line 454
    .line 455
    .line 456
    iget-object v10, v15, Lu0;->e:Ljava/util/ArrayList;

    .line 457
    .line 458
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    goto :goto_1b8

    .line 462
    :cond_1cd
    const/16 v16, 0x1

    .line 463
    .line 464
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 465
    .line 466
    .line 467
    move-result-object v0

    .line 468
    new-instance v3, Ljava/util/EnumMap;

    .line 469
    .line 470
    const-class v5, Lu7;

    .line 471
    .line 472
    invoke-direct {v3, v5}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 473
    .line 474
    .line 475
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 476
    .line 477
    .line 478
    move-result v5

    .line 479
    const/4 v10, 0x0

    .line 480
    :goto_1df
    if-ge v10, v5, :cond_1fc

    .line 481
    .line 482
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 483
    .line 484
    .line 485
    move-result-object v11

    .line 486
    add-int/lit8 v10, v10, 0x1

    .line 487
    .line 488
    check-cast v11, Ln2;

    .line 489
    .line 490
    move/from16 v17, v5

    .line 491
    .line 492
    const-string v5, "META-INF/MANIFEST.MF"

    .line 493
    .line 494
    move/from16 v21, v10

    .line 495
    .line 496
    iget-object v10, v11, Ln2;->g:Ljava/lang/String;

    .line 497
    .line 498
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 499
    .line 500
    .line 501
    move-result v5

    .line 502
    if-nez v5, :cond_1fd

    .line 503
    .line 504
    move/from16 v5, v17

    .line 505
    .line 506
    move/from16 v10, v21

    .line 507
    .line 508
    goto :goto_1df

    .line 509
    :cond_1fc
    const/4 v11, 0x0

    .line 510
    :cond_1fd
    if-eqz v11, :cond_215

    .line 511
    .line 512
    :try_start_1ff
    invoke-static {v1, v11, v13, v14}, Lxe;->a(Lr8;Ln2;J)[B

    .line 513
    .line 514
    .line 515
    move-result-object v5

    .line 516
    sget-object v10, Lu7;->h:Lu7;
    :try_end_205
    .catch Lkl; {:try_start_1ff .. :try_end_205} :catch_222

    .line 517
    .line 518
    :try_start_205
    const-string v11, "SHA-256"

    .line 519
    .line 520
    invoke-static {v11}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 521
    .line 522
    .line 523
    move-result-object v11
    :try_end_20b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_205 .. :try_end_20b} :catch_219
    .catch Lkl; {:try_start_205 .. :try_end_20b} :catch_222

    .line 524
    :try_start_20b
    invoke-virtual {v11, v5}, Ljava/security/MessageDigest;->update([B)V

    .line 525
    .line 526
    .line 527
    invoke-virtual {v11}, Ljava/security/MessageDigest;->digest()[B

    .line 528
    .line 529
    .line 530
    move-result-object v5

    .line 531
    invoke-virtual {v3, v10, v5}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_215
    .catch Lkl; {:try_start_20b .. :try_end_215} :catch_222

    .line 532
    .line 533
    .line 534
    :cond_215
    invoke-virtual {v8, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    .line 536
    .line 537
    goto :goto_22b

    .line 538
    :catch_219
    move-exception v0

    .line 539
    :try_start_21a
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 540
    .line 541
    const-string v2, "SHA-256 is not found"

    .line 542
    .line 543
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 544
    .line 545
    .line 546
    throw v1
    :try_end_222
    .catch Lkl; {:try_start_21a .. :try_end_222} :catch_222

    .line 547
    :catch_222
    move-exception v0

    .line 548
    new-instance v1, Lo;

    .line 549
    .line 550
    invoke-direct {v1, v6, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 551
    .line 552
    .line 553
    throw v1

    .line 554
    :cond_229
    move-object/from16 v20, v0

    .line 555
    .line 556
    :goto_22b
    invoke-virtual {v15}, Lu0;->b()Z

    .line 557
    .line 558
    .line 559
    move-result v0

    .line 560
    if-nez v0, :cond_60c

    .line 561
    .line 562
    :try_start_231
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 563
    .line 564
    .line 565
    move-result v3

    .line 566
    const/4 v5, 0x0

    .line 567
    :cond_236
    if-ge v5, v3, :cond_24b

    .line 568
    .line 569
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 570
    .line 571
    .line 572
    move-result-object v10

    .line 573
    add-int/lit8 v5, v5, 0x1

    .line 574
    .line 575
    check-cast v10, Ln2;

    .line 576
    .line 577
    const-string v11, "stamp-cert-sha256"

    .line 578
    .line 579
    iget-object v0, v10, Ln2;->g:Ljava/lang/String;

    .line 580
    .line 581
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 582
    .line 583
    .line 584
    move-result v0

    .line 585
    if-eqz v0, :cond_236

    .line 586
    .line 587
    goto :goto_24c

    .line 588
    :cond_24b
    const/4 v10, 0x0

    .line 589
    :goto_24c
    if-eqz v10, :cond_270

    .line 590
    .line 591
    invoke-static {v1, v10, v13, v14}, Lxe;->a(Lr8;Ln2;J)[B

    .line 592
    .line 593
    .line 594
    move-result-object v0

    .line 595
    const/16 v3, 0x1e

    .line 596
    .line 597
    invoke-static {v1, v2, v0, v8, v3}, Lj6;->r(Lia;Lg0;[BLjava/util/HashMap;I)Lp;

    .line 598
    .line 599
    .line 600
    move-result-object v0

    .line 601
    invoke-virtual {v15, v0}, Lu0;->c(Lp;)V
    :try_end_25b
    .catch Lqi; {:try_start_231 .. :try_end_25b} :catch_263
    .catch Lkl; {:try_start_231 .. :try_end_25b} :catch_25c

    .line 602
    .line 603
    .line 604
    goto :goto_270

    .line 605
    :catch_25c
    move-exception v0

    .line 606
    new-instance v1, Lo;

    .line 607
    .line 608
    invoke-direct {v1, v6, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 609
    .line 610
    .line 611
    throw v1

    .line 612
    :catch_263
    const/4 v4, 0x0

    .line 613
    new-array v0, v4, [Ljava/lang/Object;

    .line 614
    .line 615
    new-instance v1, Ln0;

    .line 616
    .line 617
    sget-object v2, Lm0;->P0:Lm0;

    .line 618
    .line 619
    invoke-direct {v1, v2, v0}, Ln0;-><init>(Lm0;[Ljava/lang/Object;)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    :cond_270
    :goto_270
    invoke-virtual {v15}, Lu0;->b()Z

    .line 626
    .line 627
    .line 628
    move-result v0

    .line 629
    if-nez v0, :cond_60c

    .line 630
    .line 631
    iget-boolean v0, v15, Lu0;->l:Z

    .line 632
    .line 633
    iget-object v1, v15, Lu0;->f:Ljava/util/ArrayList;

    .line 634
    .line 635
    if-eqz v0, :cond_37e

    .line 636
    .line 637
    iget-boolean v0, v15, Lu0;->m:Z

    .line 638
    .line 639
    if-eqz v0, :cond_37e

    .line 640
    .line 641
    new-instance v0, Ljava/util/ArrayList;

    .line 642
    .line 643
    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 644
    .line 645
    .line 646
    new-instance v2, Ljava/util/ArrayList;

    .line 647
    .line 648
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 649
    .line 650
    .line 651
    new-instance v3, Ljava/util/ArrayList;

    .line 652
    .line 653
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 654
    .line 655
    .line 656
    new-instance v4, Ljava/util/ArrayList;

    .line 657
    .line 658
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 659
    .line 660
    .line 661
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 662
    .line 663
    .line 664
    move-result v5

    .line 665
    const/4 v6, 0x0

    .line 666
    :goto_299
    if-ge v6, v5, :cond_2dd

    .line 667
    .line 668
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 669
    .line 670
    .line 671
    move-result-object v7

    .line 672
    add-int/lit8 v6, v6, 0x1

    .line 673
    .line 674
    check-cast v7, Lp0;

    .line 675
    .line 676
    :try_start_2a3
    new-instance v8, Ll0;

    .line 677
    .line 678
    iget-object v10, v7, Lp0;->b:Ljava/util/ArrayList;

    .line 679
    .line 680
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 681
    .line 682
    .line 683
    move-result v11

    .line 684
    if-eqz v11, :cond_2af

    .line 685
    .line 686
    const/4 v10, 0x0

    .line 687
    goto :goto_2b6

    .line 688
    :cond_2af
    const/4 v11, 0x0

    .line 689
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v10

    .line 693
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 694
    .line 695
    :goto_2b6
    invoke-virtual {v10}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 696
    .line 697
    .line 698
    move-result-object v10

    .line 699
    invoke-direct {v8, v10}, Ll0;-><init>([B)V

    .line 700
    .line 701
    .line 702
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2c0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_2a3 .. :try_end_2c0} :catch_2c1

    .line 703
    .line 704
    .line 705
    goto :goto_299

    .line 706
    :catch_2c1
    move-exception v0

    .line 707
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 708
    .line 709
    iget-object v2, v7, Lp0;->a:Ljava/lang/String;

    .line 710
    .line 711
    new-instance v3, Ljava/lang/StringBuilder;

    .line 712
    .line 713
    const-string v4, "Failed to encode JAR signer "

    .line 714
    .line 715
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 716
    .line 717
    .line 718
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 719
    .line 720
    .line 721
    const-string v2, " certs"

    .line 722
    .line 723
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    .line 725
    .line 726
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 727
    .line 728
    .line 729
    move-result-object v2

    .line 730
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 731
    .line 732
    .line 733
    throw v1

    .line 734
    :cond_2dd
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 735
    .line 736
    .line 737
    move-result v5

    .line 738
    const/4 v6, 0x0

    .line 739
    :goto_2e2
    if-ge v6, v5, :cond_326

    .line 740
    .line 741
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 742
    .line 743
    .line 744
    move-result-object v7

    .line 745
    add-int/lit8 v6, v6, 0x1

    .line 746
    .line 747
    check-cast v7, Lq0;

    .line 748
    .line 749
    :try_start_2ec
    new-instance v8, Ll0;

    .line 750
    .line 751
    iget-object v10, v7, Lq0;->b:Ljava/util/ArrayList;

    .line 752
    .line 753
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 754
    .line 755
    .line 756
    move-result v11

    .line 757
    if-eqz v11, :cond_2f8

    .line 758
    .line 759
    const/4 v10, 0x0

    .line 760
    goto :goto_2ff

    .line 761
    :cond_2f8
    const/4 v11, 0x0

    .line 762
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 763
    .line 764
    .line 765
    move-result-object v10

    .line 766
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 767
    .line 768
    :goto_2ff
    invoke-virtual {v10}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 769
    .line 770
    .line 771
    move-result-object v10

    .line 772
    invoke-direct {v8, v10}, Ll0;-><init>([B)V

    .line 773
    .line 774
    .line 775
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_309
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_2ec .. :try_end_309} :catch_30a

    .line 776
    .line 777
    .line 778
    goto :goto_2e2

    .line 779
    :catch_30a
    move-exception v0

    .line 780
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 781
    .line 782
    iget v2, v7, Lq0;->a:I

    .line 783
    .line 784
    new-instance v3, Ljava/lang/StringBuilder;

    .line 785
    .line 786
    const-string v4, "Failed to encode APK Signature Scheme v2 signer (index: "

    .line 787
    .line 788
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 789
    .line 790
    .line 791
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 792
    .line 793
    .line 794
    const-string v2, ") certs"

    .line 795
    .line 796
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 797
    .line 798
    .line 799
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 800
    .line 801
    .line 802
    move-result-object v2

    .line 803
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 804
    .line 805
    .line 806
    throw v1

    .line 807
    :cond_326
    const/4 v6, 0x0

    .line 808
    :goto_327
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 809
    .line 810
    .line 811
    move-result v5

    .line 812
    if-ge v6, v5, :cond_352

    .line 813
    .line 814
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 815
    .line 816
    .line 817
    move-result-object v5

    .line 818
    check-cast v5, Ll0;

    .line 819
    .line 820
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 821
    .line 822
    .line 823
    move-result v5

    .line 824
    if-nez v5, :cond_34f

    .line 825
    .line 826
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 827
    .line 828
    .line 829
    move-result-object v0

    .line 830
    check-cast v0, Lp0;

    .line 831
    .line 832
    const/4 v11, 0x0

    .line 833
    new-array v5, v11, [Ljava/lang/Object;

    .line 834
    .line 835
    iget-object v0, v0, Lp0;->c:Ljava/util/ArrayList;

    .line 836
    .line 837
    new-instance v6, Ln0;

    .line 838
    .line 839
    sget-object v7, Lm0;->E:Lm0;

    .line 840
    .line 841
    invoke-direct {v6, v7, v5}, Ln0;-><init>(Lm0;[Ljava/lang/Object;)V

    .line 842
    .line 843
    .line 844
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 845
    .line 846
    .line 847
    goto :goto_352

    .line 848
    :cond_34f
    add-int/lit8 v6, v6, 0x1

    .line 849
    .line 850
    goto :goto_327

    .line 851
    :cond_352
    :goto_352
    const/4 v6, 0x0

    .line 852
    :goto_353
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 853
    .line 854
    .line 855
    move-result v0

    .line 856
    if-ge v6, v0, :cond_37e

    .line 857
    .line 858
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    check-cast v0, Ll0;

    .line 863
    .line 864
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 865
    .line 866
    .line 867
    move-result v0

    .line 868
    if-nez v0, :cond_37b

    .line 869
    .line 870
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 871
    .line 872
    .line 873
    move-result-object v0

    .line 874
    check-cast v0, Lq0;

    .line 875
    .line 876
    const/4 v4, 0x0

    .line 877
    new-array v2, v4, [Ljava/lang/Object;

    .line 878
    .line 879
    iget-object v0, v0, Lq0;->c:Ljava/util/ArrayList;

    .line 880
    .line 881
    new-instance v3, Ln0;

    .line 882
    .line 883
    sget-object v4, Lm0;->B:Lm0;

    .line 884
    .line 885
    invoke-direct {v3, v4, v2}, Ln0;-><init>(Lm0;[Ljava/lang/Object;)V

    .line 886
    .line 887
    .line 888
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 889
    .line 890
    .line 891
    goto :goto_37e

    .line 892
    :cond_37b
    add-int/lit8 v6, v6, 0x1

    .line 893
    .line 894
    goto :goto_353

    .line 895
    :cond_37e
    :goto_37e
    iget-boolean v0, v15, Lu0;->n:Z

    .line 896
    .line 897
    iget-object v2, v15, Lu0;->g:Ljava/util/ArrayList;

    .line 898
    .line 899
    if-eqz v0, :cond_421

    .line 900
    .line 901
    iget-boolean v0, v15, Lu0;->l:Z

    .line 902
    .line 903
    if-nez v0, :cond_38c

    .line 904
    .line 905
    iget-boolean v3, v15, Lu0;->m:Z

    .line 906
    .line 907
    if-eqz v3, :cond_421

    .line 908
    .line 909
    :cond_38c
    iget-object v3, v15, Lu0;->q:Lri;

    .line 910
    .line 911
    sget-object v4, Lm0;->j0:Lm0;

    .line 912
    .line 913
    if-eqz v0, :cond_3ae

    .line 914
    .line 915
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 916
    .line 917
    .line 918
    move-result v0

    .line 919
    const/4 v5, 0x1

    .line 920
    const/4 v11, 0x0

    .line 921
    if-eq v0, v5, :cond_39f

    .line 922
    .line 923
    new-array v0, v11, [Ljava/lang/Object;

    .line 924
    .line 925
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 926
    .line 927
    .line 928
    :cond_39f
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    check-cast v0, Lp0;

    .line 933
    .line 934
    iget-object v0, v0, Lp0;->b:Ljava/util/ArrayList;

    .line 935
    .line 936
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 937
    .line 938
    .line 939
    move-result-object v0

    .line 940
    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 941
    .line 942
    goto :goto_3c9

    .line 943
    :cond_3ae
    const/4 v11, 0x0

    .line 944
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 945
    .line 946
    .line 947
    move-result v0

    .line 948
    const/4 v5, 0x1

    .line 949
    if-eq v0, v5, :cond_3bb

    .line 950
    .line 951
    new-array v0, v11, [Ljava/lang/Object;

    .line 952
    .line 953
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 954
    .line 955
    .line 956
    :cond_3bb
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 957
    .line 958
    .line 959
    move-result-object v0

    .line 960
    check-cast v0, Lq0;

    .line 961
    .line 962
    iget-object v0, v0, Lq0;->b:Ljava/util/ArrayList;

    .line 963
    .line 964
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 965
    .line 966
    .line 967
    move-result-object v0

    .line 968
    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 969
    .line 970
    :goto_3c9
    sget-object v4, Lm0;->k0:Lm0;

    .line 971
    .line 972
    if-nez v3, :cond_406

    .line 973
    .line 974
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 975
    .line 976
    .line 977
    move-result v3

    .line 978
    const/4 v5, 0x1

    .line 979
    if-eq v3, v5, :cond_3db

    .line 980
    .line 981
    sget-object v3, Lm0;->i0:Lm0;

    .line 982
    .line 983
    new-array v5, v11, [Ljava/lang/Object;

    .line 984
    .line 985
    invoke-virtual {v15, v3, v5}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 986
    .line 987
    .line 988
    :cond_3db
    :try_start_3db
    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 989
    .line 990
    .line 991
    move-result-object v0

    .line 992
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 993
    .line 994
    .line 995
    move-result-object v3

    .line 996
    check-cast v3, Ls0;

    .line 997
    .line 998
    iget-object v3, v3, Ls0;->a:Ljava/util/ArrayList;

    .line 999
    .line 1000
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v3

    .line 1004
    check-cast v3, Ljava/security/cert/X509Certificate;

    .line 1005
    .line 1006
    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 1007
    .line 1008
    .line 1009
    move-result-object v3

    .line 1010
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1011
    .line 1012
    .line 1013
    move-result v0

    .line 1014
    if-nez v0, :cond_421

    .line 1015
    .line 1016
    new-array v0, v11, [Ljava/lang/Object;

    .line 1017
    .line 1018
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V
    :try_end_3fc
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_3db .. :try_end_3fc} :catch_3fd

    .line 1019
    .line 1020
    .line 1021
    goto :goto_421

    .line 1022
    :catch_3fd
    move-exception v0

    .line 1023
    new-instance v1, Ljava/lang/RuntimeException;

    .line 1024
    .line 1025
    const-string v2, "Failed to encode APK Signature Scheme v3 signer cert"

    .line 1026
    .line 1027
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1028
    .line 1029
    .line 1030
    throw v1

    .line 1031
    :cond_406
    :try_start_406
    invoke-virtual {v3, v0}, Lri;->b(Ljava/security/cert/X509Certificate;)Lri;

    .line 1032
    .line 1033
    .line 1034
    move-result-object v0

    .line 1035
    iget-object v0, v0, Lri;->b:Ljava/util/ArrayList;

    .line 1036
    .line 1037
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 1038
    .line 1039
    .line 1040
    move-result v0
    :try_end_410
    .catch Ljava/lang/IllegalArgumentException; {:try_start_406 .. :try_end_410} :catch_41a

    .line 1041
    const/4 v5, 0x1

    .line 1042
    if-eq v0, v5, :cond_421

    .line 1043
    .line 1044
    const/4 v11, 0x0

    .line 1045
    :try_start_414
    new-array v0, v11, [Ljava/lang/Object;
    :try_end_416
    .catch Ljava/lang/IllegalArgumentException; {:try_start_414 .. :try_end_416} :catch_41b

    .line 1046
    .line 1047
    :try_start_416
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V
    :try_end_419
    .catch Ljava/lang/IllegalArgumentException; {:try_start_416 .. :try_end_419} :catch_41a

    .line 1048
    .line 1049
    .line 1050
    goto :goto_421

    .line 1051
    :catch_41a
    const/4 v11, 0x0

    .line 1052
    :catch_41b
    new-array v0, v11, [Ljava/lang/Object;

    .line 1053
    .line 1054
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1055
    .line 1056
    .line 1057
    goto :goto_422

    .line 1058
    :cond_421
    :goto_421
    const/4 v11, 0x0

    .line 1059
    :goto_422
    iget-boolean v0, v15, Lu0;->p:Z

    .line 1060
    .line 1061
    iget-object v3, v15, Lu0;->h:Ljava/util/ArrayList;

    .line 1062
    .line 1063
    if-eqz v0, :cond_51a

    .line 1064
    .line 1065
    iget-object v0, v15, Lu0;->i:Ljava/util/ArrayList;

    .line 1066
    .line 1067
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v4

    .line 1071
    check-cast v4, Lt0;

    .line 1072
    .line 1073
    iget-object v4, v4, Lt0;->b:Ljava/util/ArrayList;

    .line 1074
    .line 1075
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1076
    .line 1077
    .line 1078
    move-result v5

    .line 1079
    sget-object v6, Lm0;->N0:Lm0;

    .line 1080
    .line 1081
    const/4 v7, 0x1

    .line 1082
    if-eq v5, v7, :cond_450

    .line 1083
    .line 1084
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1085
    .line 1086
    .line 1087
    move-result v5

    .line 1088
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v5

    .line 1092
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 1093
    .line 1094
    .line 1095
    move-result-object v5

    .line 1096
    invoke-virtual {v15, v6, v5}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1097
    .line 1098
    .line 1099
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1100
    .line 1101
    .line 1102
    move-result v5

    .line 1103
    if-nez v5, :cond_60c

    .line 1104
    .line 1105
    :cond_450
    const/4 v11, 0x0

    .line 1106
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v4

    .line 1110
    check-cast v4, Ly;

    .line 1111
    .line 1112
    iget-object v4, v4, Ly;->b:[B

    .line 1113
    .line 1114
    iget-boolean v5, v15, Lu0;->n:Z

    .line 1115
    .line 1116
    sget-object v7, Lm0;->J0:Lm0;

    .line 1117
    .line 1118
    if-eqz v5, :cond_4bf

    .line 1119
    .line 1120
    iget-boolean v5, v15, Lu0;->o:Z

    .line 1121
    .line 1122
    if-eqz v5, :cond_465

    .line 1123
    .line 1124
    const/4 v8, 0x2

    .line 1125
    goto :goto_466

    .line 1126
    :cond_465
    const/4 v8, 0x1

    .line 1127
    :goto_466
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1128
    .line 1129
    .line 1130
    move-result v10

    .line 1131
    if-eq v10, v8, :cond_477

    .line 1132
    .line 1133
    if-eqz v5, :cond_470

    .line 1134
    .line 1135
    sget-object v7, Lm0;->K0:Lm0;

    .line 1136
    .line 1137
    :cond_470
    const/4 v11, 0x0

    .line 1138
    new-array v0, v11, [Ljava/lang/Object;

    .line 1139
    .line 1140
    invoke-virtual {v15, v7, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1141
    .line 1142
    .line 1143
    return-object v15

    .line 1144
    :cond_477
    const/4 v11, 0x0

    .line 1145
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1146
    .line 1147
    .line 1148
    move-result-object v7

    .line 1149
    check-cast v7, Lt0;

    .line 1150
    .line 1151
    iget-object v7, v7, Lt0;->a:Ljava/util/ArrayList;

    .line 1152
    .line 1153
    invoke-static {v2, v7, v4, v15}, Lv0;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLu0;)V

    .line 1154
    .line 1155
    .line 1156
    if-eqz v5, :cond_51a

    .line 1157
    .line 1158
    const/4 v5, 0x1

    .line 1159
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v4

    .line 1163
    check-cast v4, Lt0;

    .line 1164
    .line 1165
    iget-object v4, v4, Lt0;->b:Ljava/util/ArrayList;

    .line 1166
    .line 1167
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1168
    .line 1169
    .line 1170
    move-result v7

    .line 1171
    if-eq v7, v5, :cond_4a9

    .line 1172
    .line 1173
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1174
    .line 1175
    .line 1176
    move-result v5

    .line 1177
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1178
    .line 1179
    .line 1180
    move-result-object v5

    .line 1181
    filled-new-array {v5}, [Ljava/lang/Object;

    .line 1182
    .line 1183
    .line 1184
    move-result-object v5

    .line 1185
    invoke-virtual {v15, v6, v5}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1186
    .line 1187
    .line 1188
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1189
    .line 1190
    .line 1191
    move-result v5

    .line 1192
    if-nez v5, :cond_60c

    .line 1193
    .line 1194
    :cond_4a9
    const/4 v11, 0x0

    .line 1195
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v4

    .line 1199
    check-cast v4, Ly;

    .line 1200
    .line 1201
    iget-object v4, v4, Ly;->b:[B

    .line 1202
    .line 1203
    const/4 v5, 0x1

    .line 1204
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1205
    .line 1206
    .line 1207
    move-result-object v0

    .line 1208
    check-cast v0, Lt0;

    .line 1209
    .line 1210
    iget-object v0, v0, Lt0;->a:Ljava/util/ArrayList;

    .line 1211
    .line 1212
    invoke-static {v3, v0, v4, v15}, Lv0;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;[BLu0;)V

    .line 1213
    .line 1214
    .line 1215
    goto :goto_51a

    .line 1216
    :cond_4bf
    const/4 v5, 0x1

    .line 1217
    iget-boolean v6, v15, Lu0;->m:Z

    .line 1218
    .line 1219
    if-eqz v6, :cond_512

    .line 1220
    .line 1221
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1222
    .line 1223
    .line 1224
    move-result v6

    .line 1225
    const/4 v11, 0x0

    .line 1226
    if-eq v6, v5, :cond_4d0

    .line 1227
    .line 1228
    new-array v6, v11, [Ljava/lang/Object;

    .line 1229
    .line 1230
    invoke-virtual {v15, v7, v6}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1231
    .line 1232
    .line 1233
    :cond_4d0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1234
    .line 1235
    .line 1236
    move-result v6

    .line 1237
    if-eq v6, v5, :cond_4db

    .line 1238
    .line 1239
    new-array v5, v11, [Ljava/lang/Object;

    .line 1240
    .line 1241
    invoke-virtual {v15, v7, v5}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1242
    .line 1243
    .line 1244
    :cond_4db
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v0

    .line 1248
    check-cast v0, Lt0;

    .line 1249
    .line 1250
    iget-object v0, v0, Lt0;->a:Ljava/util/ArrayList;

    .line 1251
    .line 1252
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1253
    .line 1254
    .line 1255
    move-result-object v5

    .line 1256
    check-cast v5, Lq0;

    .line 1257
    .line 1258
    iget-object v5, v5, Lq0;->b:Ljava/util/ArrayList;

    .line 1259
    .line 1260
    invoke-static {v0, v5, v15}, Lv0;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lu0;)V

    .line 1261
    .line 1262
    .line 1263
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1264
    .line 1265
    .line 1266
    move-result-object v0

    .line 1267
    check-cast v0, Lq0;

    .line 1268
    .line 1269
    iget-object v0, v0, Lq0;->d:Ljava/util/ArrayList;

    .line 1270
    .line 1271
    invoke-static {v0}, Lv0;->e(Ljava/util/ArrayList;)[B

    .line 1272
    .line 1273
    .line 1274
    move-result-object v0

    .line 1275
    invoke-static {v4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1276
    .line 1277
    .line 1278
    move-result v5

    .line 1279
    if-nez v5, :cond_51a

    .line 1280
    .line 1281
    invoke-static {v0}, Lk6;->m([B)Ljava/lang/String;

    .line 1282
    .line 1283
    .line 1284
    move-result-object v0

    .line 1285
    invoke-static {v4}, Lk6;->m([B)Ljava/lang/String;

    .line 1286
    .line 1287
    .line 1288
    move-result-object v4

    .line 1289
    filled-new-array {v12, v0, v4}, [Ljava/lang/Object;

    .line 1290
    .line 1291
    .line 1292
    move-result-object v0

    .line 1293
    sget-object v4, Lm0;->M0:Lm0;

    .line 1294
    .line 1295
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1296
    .line 1297
    .line 1298
    goto :goto_51a

    .line 1299
    :cond_512
    new-instance v0, Ljava/lang/RuntimeException;

    .line 1300
    .line 1301
    const-string v1, "V4 signature must be also verified with V2/V3"

    .line 1302
    .line 1303
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 1304
    .line 1305
    .line 1306
    throw v0

    .line 1307
    :cond_51a
    :goto_51a
    invoke-virtual/range {v20 .. v20}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v0

    .line 1311
    :try_start_51e
    const-string v4, "uses-sdk"

    .line 1312
    .line 1313
    const v5, 0x1010270

    .line 1314
    .line 1315
    .line 1316
    invoke-static {v0, v4, v5}, Lfj;->c(Ljava/nio/ByteBuffer;Ljava/lang/String;I)I

    .line 1317
    .line 1318
    .line 1319
    move-result v0
    :try_end_527
    .catch Lo; {:try_start_51e .. :try_end_527} :catch_52a

    .line 1320
    :goto_527
    const/16 v4, 0x1e

    .line 1321
    .line 1322
    goto :goto_535

    .line 1323
    :catch_52a
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 1324
    .line 1325
    .line 1326
    :try_start_52d
    invoke-static {v0}, Lfj;->g(Ljava/nio/ByteBuffer;)I

    .line 1327
    .line 1328
    .line 1329
    move-result v5
    :try_end_531
    .catch Lo; {:try_start_52d .. :try_end_531} :catch_532

    .line 1330
    goto :goto_533

    .line 1331
    :catch_532
    const/4 v5, 0x1

    .line 1332
    :goto_533
    move v0, v5

    .line 1333
    goto :goto_527

    .line 1334
    :goto_535
    if-lt v0, v4, :cond_53a

    .line 1335
    .line 1336
    const/4 v5, 0x2

    .line 1337
    :goto_538
    const/4 v4, 0x1

    .line 1338
    goto :goto_53c

    .line 1339
    :cond_53a
    const/4 v5, 0x1

    .line 1340
    goto :goto_538

    .line 1341
    :goto_53c
    if-le v5, v4, :cond_563

    .line 1342
    .line 1343
    const v4, 0x7fffffff

    .line 1344
    .line 1345
    .line 1346
    if-lt v4, v0, :cond_563

    .line 1347
    .line 1348
    const/4 v4, 0x2

    .line 1349
    if-ne v5, v4, :cond_563

    .line 1350
    .line 1351
    iget-boolean v4, v15, Lu0;->m:Z

    .line 1352
    .line 1353
    if-nez v4, :cond_563

    .line 1354
    .line 1355
    iget-boolean v4, v15, Lu0;->n:Z

    .line 1356
    .line 1357
    if-nez v4, :cond_563

    .line 1358
    .line 1359
    iget-boolean v4, v15, Lu0;->o:Z

    .line 1360
    .line 1361
    if-nez v4, :cond_563

    .line 1362
    .line 1363
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1364
    .line 1365
    .line 1366
    move-result-object v0

    .line 1367
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1368
    .line 1369
    .line 1370
    move-result-object v4

    .line 1371
    filled-new-array {v0, v4}, [Ljava/lang/Object;

    .line 1372
    .line 1373
    .line 1374
    move-result-object v0

    .line 1375
    sget-object v4, Lm0;->D:Lm0;

    .line 1376
    .line 1377
    invoke-virtual {v15, v4, v0}, Lu0;->a(Lm0;[Ljava/lang/Object;)V

    .line 1378
    .line 1379
    .line 1380
    :cond_563
    invoke-virtual {v15}, Lu0;->b()Z

    .line 1381
    .line 1382
    .line 1383
    move-result v0

    .line 1384
    if-nez v0, :cond_60c

    .line 1385
    .line 1386
    const/4 v5, 0x1

    .line 1387
    iput-boolean v5, v15, Lu0;->k:Z

    .line 1388
    .line 1389
    iget-boolean v0, v15, Lu0;->o:Z

    .line 1390
    .line 1391
    iget-object v4, v15, Lu0;->c:Ljava/util/ArrayList;

    .line 1392
    .line 1393
    if-eqz v0, :cond_594

    .line 1394
    .line 1395
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1396
    .line 1397
    .line 1398
    move-result v0

    .line 1399
    sub-int/2addr v0, v5

    .line 1400
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1401
    .line 1402
    .line 1403
    move-result-object v0

    .line 1404
    check-cast v0, Ls0;

    .line 1405
    .line 1406
    iget-object v0, v0, Ls0;->a:Ljava/util/ArrayList;

    .line 1407
    .line 1408
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1409
    .line 1410
    .line 1411
    move-result v1

    .line 1412
    if-eqz v1, :cond_587

    .line 1413
    .line 1414
    const/4 v10, 0x0

    .line 1415
    goto :goto_58f

    .line 1416
    :cond_587
    const/4 v11, 0x0

    .line 1417
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v0

    .line 1421
    move-object v10, v0

    .line 1422
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 1423
    .line 1424
    :goto_58f
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1425
    .line 1426
    .line 1427
    goto/16 :goto_60c

    .line 1428
    .line 1429
    :cond_594
    iget-boolean v0, v15, Lu0;->n:Z

    .line 1430
    .line 1431
    if-eqz v0, :cond_5bc

    .line 1432
    .line 1433
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 1434
    .line 1435
    .line 1436
    move-result v0

    .line 1437
    const/16 v16, 0x1

    .line 1438
    .line 1439
    add-int/lit8 v0, v0, -0x1

    .line 1440
    .line 1441
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1442
    .line 1443
    .line 1444
    move-result-object v0

    .line 1445
    check-cast v0, Ls0;

    .line 1446
    .line 1447
    iget-object v0, v0, Ls0;->a:Ljava/util/ArrayList;

    .line 1448
    .line 1449
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1450
    .line 1451
    .line 1452
    move-result v1

    .line 1453
    if-eqz v1, :cond_5b0

    .line 1454
    .line 1455
    const/4 v10, 0x0

    .line 1456
    goto :goto_5b8

    .line 1457
    :cond_5b0
    const/4 v11, 0x0

    .line 1458
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1459
    .line 1460
    .line 1461
    move-result-object v0

    .line 1462
    move-object v10, v0

    .line 1463
    check-cast v10, Ljava/security/cert/X509Certificate;

    .line 1464
    .line 1465
    :goto_5b8
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1466
    .line 1467
    .line 1468
    goto :goto_60c

    .line 1469
    :cond_5bc
    iget-boolean v0, v15, Lu0;->m:Z

    .line 1470
    .line 1471
    if-eqz v0, :cond_5e4

    .line 1472
    .line 1473
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1474
    .line 1475
    .line 1476
    move-result v0

    .line 1477
    const/4 v6, 0x0

    .line 1478
    :goto_5c5
    if-ge v6, v0, :cond_60c

    .line 1479
    .line 1480
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1481
    .line 1482
    .line 1483
    move-result-object v2

    .line 1484
    add-int/lit8 v6, v6, 0x1

    .line 1485
    .line 1486
    check-cast v2, Lq0;

    .line 1487
    .line 1488
    iget-object v2, v2, Lq0;->b:Ljava/util/ArrayList;

    .line 1489
    .line 1490
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1491
    .line 1492
    .line 1493
    move-result v3

    .line 1494
    if-eqz v3, :cond_5d9

    .line 1495
    .line 1496
    const/4 v2, 0x0

    .line 1497
    goto :goto_5e0

    .line 1498
    :cond_5d9
    const/4 v11, 0x0

    .line 1499
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1500
    .line 1501
    .line 1502
    move-result-object v2

    .line 1503
    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 1504
    .line 1505
    :goto_5e0
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1506
    .line 1507
    .line 1508
    goto :goto_5c5

    .line 1509
    :cond_5e4
    iget-boolean v0, v15, Lu0;->l:Z

    .line 1510
    .line 1511
    if-eqz v0, :cond_60d

    .line 1512
    .line 1513
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 1514
    .line 1515
    .line 1516
    move-result v0

    .line 1517
    const/4 v6, 0x0

    .line 1518
    :goto_5ed
    if-ge v6, v0, :cond_60c

    .line 1519
    .line 1520
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1521
    .line 1522
    .line 1523
    move-result-object v1

    .line 1524
    add-int/lit8 v6, v6, 0x1

    .line 1525
    .line 1526
    check-cast v1, Lp0;

    .line 1527
    .line 1528
    iget-object v1, v1, Lp0;->b:Ljava/util/ArrayList;

    .line 1529
    .line 1530
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1531
    .line 1532
    .line 1533
    move-result v2

    .line 1534
    if-eqz v2, :cond_601

    .line 1535
    .line 1536
    const/4 v1, 0x0

    .line 1537
    goto :goto_608

    .line 1538
    :cond_601
    const/4 v11, 0x0

    .line 1539
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1540
    .line 1541
    .line 1542
    move-result-object v1

    .line 1543
    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 1544
    .line 1545
    :goto_608
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1546
    .line 1547
    .line 1548
    goto :goto_5ed

    .line 1549
    :cond_60c
    :goto_60c
    return-object v15

    .line 1550
    :cond_60d
    new-instance v0, Ljava/lang/RuntimeException;

    .line 1551
    .line 1552
    const-string v1, "APK verified, but has not verified using any of v1, v2 or v3 schemes"

    .line 1553
    .line 1554
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 1555
    .line 1556
    .line 1557
    throw v0

    .line 1558
    :cond_615
    :try_start_615
    new-instance v0, Lo;

    .line 1559
    .line 1560
    const-string v1, "Missing AndroidManifest.xml"

    .line 1561
    .line 1562
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 1563
    .line 1564
    .line 1565
    throw v0
    :try_end_61d
    .catch Lkl; {:try_start_615 .. :try_end_61d} :catch_61d

    .line 1566
    :catch_61d
    move-exception v0

    .line 1567
    new-instance v1, Lo;

    .line 1568
    .line 1569
    const-string v2, "Failed to read AndroidManifest.xml"

    .line 1570
    .line 1571
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1572
    .line 1573
    .line 1574
    throw v1

    .line 1575
    :catch_626
    move-exception v0

    .line 1576
    new-instance v1, Lo;

    .line 1577
    .line 1578
    const-string v2, "Malformed APK: not a ZIP archive"

    .line 1579
    .line 1580
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1581
    .line 1582
    .line 1583
    throw v1
.end method
