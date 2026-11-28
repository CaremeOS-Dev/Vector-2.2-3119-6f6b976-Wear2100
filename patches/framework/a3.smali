.class public abstract La3;
.super Ljava/lang/Object;
.source "r8-map-id-ecdb02d2c98a620f572695733c79af59978960720ef1b2462a8a313d838753dc"


# static fields
.field public static final a:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, La3;->a:Ljava/util/LinkedHashMap;

    .line 7
    .line 8
    new-instance v1, Ll2;

    .line 9
    .line 10
    const-class v7, Ljava/lang/ClassLoader;

    .line 11
    .line 12
    const-class v8, Ljava/lang/String;

    .line 13
    .line 14
    const-class v2, Landroid/content/Context;

    .line 15
    .line 16
    filled-new-array {v7, v8, v2}, [Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    const-string v4, "android.app.Instrumentation"

    .line 21
    .line 22
    const-string v5, "newApplication"

    .line 23
    .line 24
    invoke-direct {v1, v4, v5, v3}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 25
    .line 26
    .line 27
    new-instance v3, Ll2;

    .line 28
    .line 29
    filled-new-array {v7, v2}, [Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-direct {v3, v4, v5, v2}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 34
    .line 35
    .line 36
    move-object v2, v3

    .line 37
    new-instance v3, Ll2;

    .line 38
    .line 39
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 40
    .line 41
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    const-class v5, Landroid/app/Instrumentation;

    .line 45
    .line 46
    filled-new-array {v4, v5, v4}, [Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    const-string v9, "android.app.LoadedApk"

    .line 51
    .line 52
    const-string v10, "makeApplicationInner"

    .line 53
    .line 54
    invoke-direct {v3, v9, v10, v6}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 55
    .line 56
    .line 57
    new-instance v6, Ll2;

    .line 58
    .line 59
    filled-new-array {v4, v5}, [Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    move-result-object v11

    .line 63
    invoke-direct {v6, v9, v10, v11}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 64
    .line 65
    .line 66
    new-instance v10, Ll2;

    .line 67
    .line 68
    const-string v11, "makeApplication"

    .line 69
    .line 70
    filled-new-array {v4, v5}, [Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    invoke-direct {v10, v9, v11, v4}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 75
    .line 76
    .line 77
    move-object v4, v6

    .line 78
    new-instance v6, Ll2;

    .line 79
    .line 80
    const-string v5, "getSharedPreferencesPath"

    .line 81
    .line 82
    filled-new-array {v8}, [Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    move-result-object v11

    .line 86
    const-string v12, "android.app.ContextImpl"

    .line 87
    .line 88
    invoke-direct {v6, v12, v5, v11}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 89
    .line 90
    .line 91
    move-object v5, v10

    .line 92
    filled-new-array/range {v1 .. v6}, [Ll2;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-static {v1}, Lq;->m([Ljava/lang/Object;)Ljava/util/List;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    const-string v2, "boot_image"

    .line 101
    .line 102
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    new-instance v13, Ll2;

    .line 106
    .line 107
    const-string v1, "init"

    .line 108
    .line 109
    filled-new-array {v8}, [Ljava/lang/Class;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    const-string v3, "android.content.res.MiuiResources"

    .line 114
    .line 115
    invoke-direct {v13, v3, v1, v2}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 116
    .line 117
    .line 118
    new-instance v14, Ll2;

    .line 119
    .line 120
    const/4 v1, 0x0

    .line 121
    new-array v2, v1, [Ljava/lang/Class;

    .line 122
    .line 123
    const-string v4, "updateMiuiImpl"

    .line 124
    .line 125
    invoke-direct {v14, v3, v4, v2}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 126
    .line 127
    .line 128
    new-instance v15, Ll2;

    .line 129
    .line 130
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 131
    .line 132
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    const-class v4, Landroid/util/TypedValue;

    .line 136
    .line 137
    filled-new-array {v4, v2}, [Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    const-string v4, "loadOverlayValue"

    .line 142
    .line 143
    invoke-direct {v15, v3, v4, v2}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 144
    .line 145
    .line 146
    new-instance v2, Ll2;

    .line 147
    .line 148
    const-class v4, Ljava/lang/CharSequence;

    .line 149
    .line 150
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    move-result-object v4

    .line 154
    const-string v5, "getThemeString"

    .line 155
    .line 156
    invoke-direct {v2, v3, v5, v4}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 157
    .line 158
    .line 159
    new-instance v4, Ll2;

    .line 160
    .line 161
    filled-new-array {v7}, [Ljava/lang/Class;

    .line 162
    .line 163
    .line 164
    move-result-object v5

    .line 165
    const-string v6, "<init>"

    .line 166
    .line 167
    invoke-direct {v4, v3, v6, v5}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 168
    .line 169
    .line 170
    new-instance v5, Ll2;

    .line 171
    .line 172
    new-array v1, v1, [Ljava/lang/Class;

    .line 173
    .line 174
    invoke-direct {v5, v3, v6, v1}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 175
    .line 176
    .line 177
    new-instance v1, Ll2;

    .line 178
    .line 179
    const-class v7, Landroid/util/DisplayMetrics;

    .line 180
    .line 181
    const-class v10, Landroid/content/res/Configuration;

    .line 182
    .line 183
    const-class v11, Landroid/content/res/AssetManager;

    .line 184
    .line 185
    filled-new-array {v11, v7, v10}, [Ljava/lang/Class;

    .line 186
    .line 187
    .line 188
    move-result-object v7

    .line 189
    invoke-direct {v1, v3, v6, v7}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 190
    .line 191
    .line 192
    new-instance v3, Ll2;

    .line 193
    .line 194
    const-class v6, Landroid/content/res/Resources;

    .line 195
    .line 196
    filled-new-array {v6, v8}, [Ljava/lang/Class;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    const-string v8, "android.miui.ResourcesManager"

    .line 201
    .line 202
    const-string v10, "initMiuiResource"

    .line 203
    .line 204
    invoke-direct {v3, v8, v10, v7}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 205
    .line 206
    .line 207
    new-instance v7, Ll2;

    .line 208
    .line 209
    const-string v8, "getResources"

    .line 210
    .line 211
    filled-new-array {v6}, [Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    move-result-object v10

    .line 215
    invoke-direct {v7, v9, v8, v10}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 216
    .line 217
    .line 218
    new-instance v8, Ll2;

    .line 219
    .line 220
    const-string v9, "getSystem"

    .line 221
    .line 222
    filled-new-array {v6}, [Ljava/lang/Class;

    .line 223
    .line 224
    .line 225
    move-result-object v10

    .line 226
    const-string v11, "android.content.res.Resources"

    .line 227
    .line 228
    invoke-direct {v8, v11, v9, v10}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 229
    .line 230
    .line 231
    new-instance v9, Ll2;

    .line 232
    .line 233
    const-class v10, Landroid/content/pm/ApplicationInfo;

    .line 234
    .line 235
    filled-new-array {v10}, [Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    move-result-object v10

    .line 239
    const-string v11, "android.app.ApplicationPackageManager"

    .line 240
    .line 241
    move-object/from16 v19, v1

    .line 242
    .line 243
    const-string v1, "getResourcesForApplication"

    .line 244
    .line 245
    invoke-direct {v9, v11, v1, v10}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 246
    .line 247
    .line 248
    new-instance v1, Ll2;

    .line 249
    .line 250
    const-string v10, "setResources"

    .line 251
    .line 252
    filled-new-array {v6}, [Ljava/lang/Class;

    .line 253
    .line 254
    .line 255
    move-result-object v6

    .line 256
    invoke-direct {v1, v12, v10, v6}, Ll2;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)V

    .line 257
    .line 258
    .line 259
    move-object/from16 v24, v1

    .line 260
    .line 261
    move-object/from16 v16, v2

    .line 262
    .line 263
    move-object/from16 v20, v3

    .line 264
    .line 265
    move-object/from16 v17, v4

    .line 266
    .line 267
    move-object/from16 v18, v5

    .line 268
    .line 269
    move-object/from16 v21, v7

    .line 270
    .line 271
    move-object/from16 v22, v8

    .line 272
    .line 273
    move-object/from16 v23, v9

    .line 274
    .line 275
    filled-new-array/range {v13 .. v24}, [Ll2;

    .line 276
    .line 277
    .line 278
    move-result-object v1

    .line 279
    invoke-static {v1}, Lq;->m([Ljava/lang/Object;)Ljava/util/List;

    .line 280
    .line 281
    .line 282
    move-result-object v1

    .line 283
    const-string v2, "boot_image_miui_res"

    .line 284
    .line 285
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    const-string v1, "system_server"

    .line 289
    .line 290
    sget-object v2, Lc0;->a:Lc0;

    .line 291
    .line 292
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    return-void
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
.end method
