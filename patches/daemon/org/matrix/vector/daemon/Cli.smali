.class public final Lorg/matrix/vector/daemon/Cli;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation

.annotation runtime Lw3;
    description = {
        "A fast, scriptable CLI for configuring the Vector Framework daemon."
    }
    mixinStandardHelpOptions = true
    name = "vector-cli"
    subcommands = {
        Lorg/matrix/vector/daemon/StatusCommand;,
        Lorg/matrix/vector/daemon/ModulesCommand;,
        Lorg/matrix/vector/daemon/ScopeCommand;,
        Lorg/matrix/vector/daemon/ConfigCommand;,
        Lorg/matrix/vector/daemon/DatabaseCommand;,
        Lorg/matrix/vector/daemon/LogCommand;
    }
    version = {
        "Vector CLI 1.0"
    }
.end annotation


# instance fields
.field private json:Z
    .annotation runtime Ln6;
        description = {
            "Output structured JSON for scripting"
        }
        names = {
            "--json"
        }
        scope = .enum Lb7;->c:Lb7;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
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

.method public static final main([Ljava/lang/String;)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/os/Process;->myUid()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const-string v1, "System.exit returned normally, while it was supposed to halt JVM."

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    if-eqz v0, :cond_1c

    .line 12
    .line 13
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 14
    .line 15
    const-string v0, "Permission denied: Vector CLI must run as root."

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 21
    .line 22
    .line 23
    new-instance p0, Ljava/lang/RuntimeException;

    .line 24
    .line 25
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw p0

    .line 29
    :cond_1c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    new-instance v4, Ljava/lang/Thread;

    .line 38
    .line 39
    new-instance v5, La3;

    .line 40
    .line 41
    invoke-direct {v5, v0}, La3;-><init>(Ljava/lang/Thread;)V

    .line 42
    .line 43
    .line 44
    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    .line 48
    .line 49
    .line 50
    new-instance v0, Li7;

    .line 51
    .line 52
    new-instance v3, Lorg/matrix/vector/daemon/Cli;

    .line 53
    .line 54
    invoke-direct {v3}, Lorg/matrix/vector/daemon/Cli;-><init>()V

    .line 55
    .line 56
    .line 57
    invoke-direct {v0, v3}, Li7;-><init>(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    array-length v3, p0

    .line 61
    invoke-static {p0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    check-cast p0, [Ljava/lang/String;

    .line 66
    .line 67
    new-array v3, v2, [Lv6;

    .line 68
    .line 69
    invoke-virtual {v0}, Li7;->d()V

    .line 70
    .line 71
    .line 72
    :try_start_47
    invoke-virtual {v0, p0}, Li7;->w([Ljava/lang/String;)Lv6;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    const/4 v4, 0x0

    .line 77
    aput-object p0, v3, v4

    .line 78
    .line 79
    iget-object p0, v0, Li7;->h:La7;

    .line 80
    .line 81
    invoke-virtual {v0, p0}, Li7;->h(La7;)V

    .line 82
    .line 83
    .line 84
    aget-object v3, v3, v4

    .line 85
    .line 86
    invoke-virtual {p0, v3}, La7;->a(Lv6;)I

    .line 87
    .line 88
    .line 89
    move-result p0
    :try_end_59
    .catch Lo6; {:try_start_47 .. :try_end_59} :catch_92
    .catch La4; {:try_start_47 .. :try_end_59} :catch_6a
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_59} :catch_5a

    .line 90
    goto :goto_b0

    .line 91
    :catch_5a
    move-exception p0

    .line 92
    iget-object v3, v0, Li7;->a:Lpicocli/a;

    .line 93
    .line 94
    iget-object v3, v3, Lpicocli/a;->J:Ljava/lang/Integer;

    .line 95
    .line 96
    if-eqz v3, :cond_65

    .line 97
    .line 98
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    :cond_65
    invoke-static {p0, v0, v2}, Li7;->p(Ljava/lang/Exception;Li7;I)V

    .line 103
    .line 104
    .line 105
    :goto_68
    move p0, v2

    .line 106
    goto :goto_b0

    .line 107
    :catch_6a
    move-exception p0

    .line 108
    :try_start_6b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    instance-of v3, v3, Ljava/lang/Exception;

    .line 113
    .line 114
    if-eqz v3, :cond_7a

    .line 115
    .line 116
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 117
    .line 118
    .line 119
    move-result-object v3

    .line 120
    check-cast v3, Ljava/lang/Exception;

    .line 121
    .line 122
    goto :goto_7b

    .line 123
    :cond_7a
    move-object v3, p0

    .line 124
    :goto_7b
    iget-object v0, v0, Li7;->j:Ly7;

    .line 125
    .line 126
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    throw v3
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_81} :catch_81

    .line 130
    :catch_81
    move-exception v0

    .line 131
    iget-object p0, p0, La4;->b:Li7;

    .line 132
    .line 133
    iget-object v3, p0, Li7;->a:Lpicocli/a;

    .line 134
    .line 135
    iget-object v3, v3, Lpicocli/a;->J:Ljava/lang/Integer;

    .line 136
    .line 137
    if-eqz v3, :cond_8e

    .line 138
    .line 139
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    :cond_8e
    invoke-static {v0, p0, v2}, Li7;->p(Ljava/lang/Exception;Li7;I)V

    .line 144
    .line 145
    .line 146
    goto :goto_68

    .line 147
    :catch_92
    move-exception p0

    .line 148
    :try_start_93
    iget-object v0, v0, Li7;->i:Ly7;

    .line 149
    .line 150
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    invoke-static {p0}, Ly7;->i(Lo6;)I

    .line 154
    .line 155
    .line 156
    move-result p0
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_9c} :catch_9d

    .line 157
    goto :goto_b0

    .line 158
    :catch_9d
    move-exception v0

    .line 159
    iget-object p0, p0, Lo6;->b:Li7;

    .line 160
    .line 161
    iget-object v2, p0, Li7;->a:Lpicocli/a;

    .line 162
    .line 163
    iget-object v2, v2, Lpicocli/a;->I:Ljava/lang/Integer;

    .line 164
    .line 165
    if-nez v2, :cond_a8

    .line 166
    .line 167
    const/4 v2, 0x2

    .line 168
    goto :goto_ac

    .line 169
    :cond_a8
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 170
    .line 171
    .line 172
    move-result v2

    .line 173
    :goto_ac
    invoke-static {v0, p0, v2}, Li7;->p(Ljava/lang/Exception;Li7;I)V

    .line 174
    .line 175
    .line 176
    goto :goto_68

    .line 177
    :goto_b0
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 178
    .line 179
    .line 180
    new-instance p0, Ljava/lang/RuntimeException;

    .line 181
    .line 182
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    throw p0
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
.method public final a()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lorg/matrix/vector/daemon/Cli;->json:Z

    .line 2
    .line 3
    return p0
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

.method public final call()Ljava/lang/Object;
    .registers 3

    .line 1
    new-instance v0, Li7;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Li7;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 7
    .line 8
    iget-object v1, v0, Li7;->g:Lj4;

    .line 9
    .line 10
    invoke-virtual {v0, p0, v1}, Li7;->F(Ljava/io/PrintStream;Lj4;)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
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
