# patches/

Vector 的 daemon 与 framework 都以 R8 混淆过的 dex 形式发布。下面这些问题是**字节码语义层**
的，Java 源码里没有对应写法，所以修复直接做在反编译 smali 上。

## 目录

```
daemon/      daemon.apk 的 classes.dex 完整反编译（610 文件）
framework/   framework/vector.dex 完整反编译（254 文件）
backup/      各阶段 .bak，用于回滚对比
```

`daemon/` 和 `framework/` 是**完整可编译的反编译树**，不是只含改动文件的 diff。
这样任何单个文件都能独立回退到上游版本：从 `backup/` 取同名 `.bak` 覆盖即可。

## 改动文件一览

| 文件 | 改动 |
| :--- | :--- |
| `daemon/k9.smali` | `writeToParcel` 里 PFD 序列化改用 `flags=0` |
| `daemon/ag.smali` | 新增 `v71(ArrayList)` 过滤已关闭 fd；`writeToParcel` 调用它 |
| `framework/m2.smali` | dexPath 为空时回退 APK 路径 |
| `framework/j3.smali` | `loadClass(String, boolean)` 整体替换 |
| `framework/q71.smali` | 新增类 |
| `framework/o3.smali` | `loadClass` 结果为 null 时加兜底 |
| `framework/de/robv/android/xposed/XposedInit.smali` | 父加载器为 null 时回退系统加载器 |

## 编译

```bash
# framework
java -Xmx820m -XX:+UseSerialGC -cp "<smali jars>" org.jf.smali.Main \
     a --api 25 -o vector.dex patches/framework

# daemon
java -Xmx820m -XX:+UseSerialGC -cp "<smali jars>" org.jf.smali.Main \
     a --api 25 -o classes.dex patches/daemon
```

依赖（Maven Central，全在 `org.smali` 与各自上游名下）：

```
org.smali:smali:2.5.2
org.smali:smali-util:2.5.2
org.smali:dexlib2:2.5.2
com.google.guava:guava:31.1-jre
com.beust:jcommander:1.78
org.antlr:antlr-runtime:3.5.3
```

`-Xmx3g` 在小内存机器上会 OOM，800m~1200m 是实测可用区间。

## 改动性质

这些补丁**绑定单一 Vector 构建**。上游任何一次发版都会重排寄存器、重命名类，
补丁全部失效。升级时必须重新定位：

- `k9.writeToParcel` —— 搜 `ParcelFileDescriptor` 的 `writeToParcel` 调用链
- `ag` 的 fd 列表 —— 搜 `ParcelFileDescriptor` 包装类的 `ArrayList` 字段
- `j3.loadClass` —— 搜继承 `PathClassLoader` 的类
- 包名重写 —— 运行时把 `de.robv.android.xposed` 映射成随机名的逻辑在 native 侧

## 一个反复踩的坑

写条件分支时 `if-eqz` / `if-nez` / `if-ltz` / `if-gez` 的极性极易搞反，
而且反了之后**大概率不报错，只是逻辑静默失效**。判断依据：

| 指令 | 语义 |
| :--- | :--- |
| `if-eqz v` | `v == 0` 则跳转 |
| `if-nez v` | `v != 0` 则跳转 |
| `if-ltz v` | `v < 0` 则跳转 |
| `if-gez v` | `v >= 0` 则跳转 |
| `if-gtz v` | `v > 0` 则跳转 |
| `if-lez v` | `v <= 0` 则跳转 |

验证方式：探针只打**数值**（`D fd=49 len=727796`），不要打布尔文字。
文字日志看不出极性，数值一眼就能对上。

另外给已有方法插探针时，**不要改 `.registers`**——改大会让 `p0/p1` 的物理位置变化，
旧代码里的 `p` 引用全部错位，ART 直接 `VerifyError`。要加临时变量就在现有空闲寄存器里找，
或者把探针抽成静态方法只传参：`invoke-static {v3}, Lzz71;->h(Lk9;)V`。
