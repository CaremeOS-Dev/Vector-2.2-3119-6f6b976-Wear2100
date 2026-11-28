# Vector 7.1.1 移植版 — 构建说明

这份源码树就是产出 `Vector-7.1-arm-v9.zip` 的那一份，改动全在工作副本里，没有省略。
`patches/vector-7.1.patch` 是同一批改动对上游的 diff，两者内容一致。

## 1. 环境

| 项 | 值 | 说明 |
| :--- | :--- | :--- |
| JDK | 21（Corretto 21.0.13 实测） | `androidSourceCompatibility = VERSION_21`，17 起可编，21 是实测值 |
| Android SDK | compileSdk 37、buildTools 36.0.0 | 见 `build.gradle.kts` 里的 `androidCompileSdkVersion` |
| NDK | **30.0.16248370** | 必须完全一致，ABI 只出 `armeabi-v7a` |
| Gradle | 9.8.2 | 由 wrapper 自动下载，不用手装 |
| CMake | 3.22+ | 随 NDK 提供 |

`local.properties` 里的 `sdk.dir` 是构建机上的路径，换机器要改：

```properties
sdk.dir=/opt/android-sdk
```

## 2. 首次构建前必须 git init

版本号不是写死的，是三条 git 命令读出来的：

| 字段 | 来源 |
| :--- | :--- |
| `versionCode` | `git rev-list --count HEAD` |
| `versionName` | `git describe --tags --abbrev=0` |
| `versionHash` | `git rev-parse --short HEAD` |

源码包不含 `.git`，所以第一次构建会直接失败在上面的命令上。先建个仓库：

```bash
cd Vector-7.1-src
git init && git add -A
git -c user.email=dev@local -c user.name=dev commit -m "initial"
git tag v1.0
```

## 3. 构建

```bash
./gradlew :zygisk:zipRelease          # 出模块包
./gradlew :manager:assembleRelease    # 出管理器 APK（可选）
```

产物：`zygisk/release/Vector-v1.0-1-Release.zip`

冷启动第一次要编译 lsplant、Dobby、fmt、xz-embedded 等 native 依赖，单核大约 15–25 分钟；
之后的增量构建走缓存，改一个 .cpp 约 1–3 分钟。

`--offline` 可用，但前提是本机 `~/.gradle` 里已经缓存过全部依赖。

## 4. 打包后必须修 zip 内的权限位

**这一步不能省。** Gradle 的 `Zip` 任务把 `service.sh`、`daemon`、`cli` 写成 `0644`，
而 Magisk 29 起对模块脚本做 `execve`，没有执行位就等于没装——开机时 `service.sh` 会被静默跳过，
表现是"模块装好了但完全没反应"，日志里一个字都没有。

用同目录下的 `pack-module.py`：

```bash
python3 pack-module.py zygisk/release/Vector-v1.0-1-Release.zip Vector-7.1-arm.zip
```

它把 `service.sh` / `action.sh` / `uninstall.sh` / `customize.sh` / `daemon` / `cli` /
`update-binary` 置为 `0100755`，其余 `0100644`，目录 `040755`，然后校验包内每个 `.sha256`。

## 5. 编译与运行环境的两个硬约束

- **minSdk 25 / 只出 armeabi-v7a。** 目标机是 Wear 4100（careme / W4100 / msm8909w），32 位。
- **不要打开 `-Djava.class.path` 代替 `CLASSPATH`。** 7.1 的 `app_process` 只读环境变量
  `CLASSPATH`（见 `zygisk/module/daemon`），改回 `-D` 会让 daemon 秒退且 stderr 为空。

## 6. 这一版相对上游改了什么

分模块列，详细原因见 `README-7.1移植说明.md`（在工作目录，不在本包里）：

| 位置 | 改动 |
| :--- | :--- |
| `daemon/src/main/jni/logcat.cpp` | 自解析 `log_msg`（7.1 无 `android_log_processLogBuffer`），`android_logger_*` 全部 `dlsym`；`ERROR` 及以上不再受标签白名单过滤 |
| `daemon/.../BootGuard.kt` | 启动计数改按 `sys.boot_completed` 判活，隔次自愈，不再有"永久停"路径 |
| `daemon/.../data/FileSystem.kt` | `readDex()` 用可写 fd 分块 `write()`，不碰 mmap 与 `FileChannel.map` |
| `daemon/.../ipc/FrameworkService.kt` | DEX 回复手写 `VDX1` 魔数 + size + fd，绕开 AIDL 的 parcelable 自动序列化 |
| `daemon/.../utils/FakeContext.kt` | `openOrCreateDatabase` 第三参改 `CursorFactory?` |
| `zygisk/src/main/cpp/ipc_bridge.cpp` | 按同序裸读；`SetTableOverride` 无导出时直接写 `env->functions` |
| `zygisk/src/main/cpp/module.cpp` | API < 26 不置 `should_unmap`；`LoadDex` 走 `BaseDexClassLoader` |
| `zygisk/src/main/cpp/fatal_watch.cpp` | SIGABRT 观测器，采完栈后交还 debuggerd（保留 tombstone） |
| `native/src/jni/resources_hook.cpp` | dummy 父类加载器改 `BaseDexClassLoader`（`DexClassLoader` 在 API 25 对 null 优化目录抛 NPE） |
| `xposed/.../VectorModuleClassLoader.kt` | 同上，改 `PathClassLoader` |
| `xposed/.../VectorStartup.kt` | bootstrap 每阶段先打 `bootstrap: <阶段>`，阶段之间互相隔离 |
| `external/lsplant/.../lsplant.cc` | `Hook` / `BuildDex` / `DoHook` 逐步打点（release 下 `LOGV` 被 `NDEBUG` 编掉，这是"静默 abort"的真因） |
| `zygisk/module/*` | 脚本 0755、`CLASSPATH`、安装时清启动计数 |

## 7. 只改 armeabi-v7a 时的注意点

`zygisk/build.gradle.kts` 里的 ABI 过滤器已经只剩 `armeabi-v7a`。加回 `arm64-v8a` 前先确认
`external/lsplant` 与 `external/dobby` 的 64 位分支在 API 25 的 ART 上也能过——这两处对
`ArtMethod` 布局的假设是 32 位下逐个核对过的，64 位没验过。
