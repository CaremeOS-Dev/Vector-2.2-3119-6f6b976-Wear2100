# Vector 7.1 backport

把 [Vector](https://github.com/JingMatrix/Vector)（LSPosed 系 Xposed 框架）移植到
**Android 7.1.1 / API 25 / armeabi-v7a**，并修掉「模块显示已启用但 hook 不生效」这一整条故障链。

面向小天才（XTC）一类停留在 7.1 的定制系统。

---

## 这个仓库有什么

| 目录 | 内容 |
| :--- | :--- |
| 根目录 | Vector 完整 Gradle 工程（C++ / Kotlin / Java），即 7.1 移植版源码 |
| `patches/daemon/` | `daemon.apk` 的 `classes.dex` 反编译源，含全部修复 |
| `patches/framework/` | `framework/vector.dex` 反编译源，含全部修复 |
| `patches/backup/` | 各阶段 `.bak` 回滚基线 |
| `tools/` | smali 构建、补丁、整包打包脚本 |
| `BUILD-7.1.md` | 完整构建环境与参数 |

**注意**：Gradle 工程对应的是 **v9**。v10 → v16 的修复全部在 `patches/` 里，
因为这些问题都落在 R8 混淆后的字节码语义层，Java 源码里没有对应写法。

---

## 修了什么

症状：模块在管理器里显示已启用，目标 App 里 hook 完全不动。

底层是一条断在中间的 binder 链：

```
App 进程 loadLegacyModules()
  → i0.g() transact(code=2)
  → nc.onTransact :pswitch_1a2
  → eb.e() 查 map<gh(uid,pkg), ve>
  → gd.m(Parcel, list) → ve.writeToParcel → j6.t → ag.writeToParcel
  → k9.writeToParcel → ni.n → ParcelFileDescriptor.writeToParcel(flags=1)
  → 写完立刻 close()          ← 断点在这里
  → binder reply 中断 → 客户端 createTypedArrayList 得到空表
  → recv size=0 → 模块永不加载
```

`ag` 是 daemon 里缓存复用的对象，所以**第一次下发就把重写 dex 的所有 fd 关死**，
之后每次查询都返回 `kept=0`。

### 七处修复

| 文件 | 问题 |
| :--- | :--- |
| `k9.smali` | `ParcelFileDescriptor` 序列化传 `PARCELABLE_WRITE_RETURN_VALUE`，写完即 `close()` 自身。改为 `flags=0` |
| `ag.smali` | `writeToParcel` 只序列化仍然打开的 fd；`v71` 过滤条件极性写反 |
| `m2.smali` | 模块 ClassLoader 的 `dexPath` 为空时回退到 APK 路径 |
| `j3.smali` | `loadClass` 走 `Object.class.getClassLoader()`（ART 上恒 null），异常被上层 catchall 吞掉后返回 `null`，导致 `isAssignableFrom(null)` NPE |
| `q71.smali` | 新增。框架 API 类桥接表 + 框架 ClassLoader 兜底，应对运行时包名随机重写 |
| `o3.smali` | `loadClass` 结果为 `null` 时不再 NPE |
| `XposedInit.smali` | 父加载器缺失时回退系统加载器 |

`q71` 存在的原因：Vector 注入时会把 `de.robv.android.xposed` / `io.github.libxposed.api`
整包**按启动随机重命名**（栈帧里每次 boot 都不同），所以硬编码 `const-class` 表不可用，
模块 dex 里旧包名的方法描述符也无法匹配新接口。`q71` 负责在类解析时把这些名字接回去。

---

## 构建

### 路线 A：改 smali（产出当前发布的二进制）

```bash
python tools/build_vector.py      # patches/framework → v13.dex
python tools/build_daemon.py      # patches/daemon   → 签名后的 daemon.apk
python tools/pack_v16.py          # 打成整包 zip
```

smali 编译需要 `-Xmx820m -XX:+UseSerialGC`；`-Xmx3g` 在小内存机器上会 OOM。

### 路线 B：从 Gradle 工程重新编译

见 `BUILD-7.1.md`。环境必须完全一致：

| 项 | 值 |
| :--- | :--- |
| JDK | 21 |
| Android SDK | compileSdk 37、buildTools 36.0.0 |
| NDK | 30.0.16248370（ABI 只出 `armeabi-v7a`） |
| Gradle | 9.8.2（wrapper 自动下载） |

首次构建前需要 `git init`，版本号是 `git rev-list --count HEAD` /
`git describe --tags --abbrev=0` / `git rev-parse --short HEAD` 读出来的。

---

## 安装

整包是标准 Magisk / KernelSU 模块，管理器里直接刷，刷完重启。

刷完开机如果**完全没有 Vector 日志**，是 `VectorBootGuard` 进了 safe mode
（连续两次注入失败会触发，跳过 system_server 注入）。再重启一次即可恢复，不用重刷。

验证是否工作：

```bash
adb logcat -d | grep -E "\[CorePatchHook\].*\[OK\]|已注册|模块已作用"
```

`已注册 xxx#yyy` 是 `hookMethod` 安装成功，`模块已作用 ... pid=N` 是回调真实触发。

---

## 已知限制

- 只出 `armeabi-v7a`
- 只在 Android 7.1.1（API 25）验证过，未测 7.0 / 8.0
- `patches/` 是对 R8 混淆产物的直接改写，**换一个 Vector 版本就完全失效**。
  升级上游时必须重新定位这些位置。

---

## 许可与归属

GPL-3.0，见 `LICENSE`。

上游：[JingMatrix/Vector](https://github.com/JingMatrix/Vector)（GPL-3.0）。
7.1 移植与本文所列修复为派生修改，同样以 GPL-3.0 发布。
详细归属声明见 `NOTICE`。
