#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v16: 在 v13 基底上替换 daemon.apk 与 framework/vector.dex，重算 .sha256。

v16 修的是「模块已启用但 hook 不生效」：
  - k9.writeToParcel: PFD 序列化改用 flags=0（原本 PARCELABLE_WRITE_RETURN_VALUE 会在
    首次下发后 close 掉重写 dex 的描述符，之后每次查询都拿到空列表）
  - ag.writeToParcel: 只序列化仍然打开的 fd，闭合的条目跳过
  - m2.b: 模块 ClassLoader 的 dexPath 为空时回退到 APK 路径
  - j3.loadClass: 整体替换（原 R8 实现依赖 Object.getClassLoader()，ART 上恒 null，
    异常被上层吞掉后返回 null）；改为 q71.c 优先 + invoke-super PathClassLoader.loadClass
  - q71: 框架 API 类桥接表 + 框架 ClassLoader 兜底
  - o3.a: loadClass 结果为 null 时不再 NPE
  - XposedInit.loadModule: 父加载器缺失时回退到系统加载器
  - 诊断全部清除
"""
import hashlib, os, sys, zipfile

WORK = "E:/AIwork/2026-11-14-12-28-23"
BASE = os.path.join(WORK, "Vector-7.1-arm-v13.zip")
OUT = os.path.join(WORK, "Vector-7.1-arm-v16.zip")

REPL = {
    "daemon.apk": os.path.join(WORK, "dsigned/daemon_v13_unsigned-aligned-debugSigned.apk"),
    "framework/vector.dex": os.path.join(WORK, "v13.dex"),
}

data = {}
for name, path in REPL.items():
    with open(path, "rb") as f:
        data[name] = f.read()
    print("[load] %-22s %8d bytes  sha256=%s" % (
        name, len(data[name]), hashlib.sha256(data[name]).hexdigest()[:16]))

DT = (1981, 1, 1, 1, 1, 0)
zin = zipfile.ZipFile(BASE)
if os.path.exists(OUT):
    os.remove(OUT)
zout = zipfile.ZipFile(OUT, "w")
for info in zin.infolist():
    src = info.filename
    payload = None
    if src in data:
        payload = data[src]
    elif src.endswith(".sha256"):
        target = src[:-7]
        if target in data:
            payload = ("%s  %s\n" % (hashlib.sha256(data[target]).hexdigest(),
                                     os.path.basename(target))).encode("utf-8")
            print("[sha]  %-28s %s" % (src, payload.decode().strip()))
    if payload is None:
        payload = zin.read(src)
    zi = zipfile.ZipInfo(src, date_time=DT)
    zi.compress_type = info.compress_type
    zi.external_attr = info.external_attr
    zi.internal_attr = info.internal_attr
    zi.create_system = info.create_system
    zout.writestr(zi, payload)
zout.close()
zin.close()
print("[pack] %s -> %d bytes" % (OUT, os.path.getsize(OUT)))

z = zipfile.ZipFile(OUT)
bad = ok = 0
for name in z.namelist():
    if not name.endswith(".sha256"):
        continue
    src = name[:-7]
    expected = (z.read(name).decode("utf-8").split() or [""])[0]
    real = hashlib.sha256(z.read(src)).hexdigest()
    if expected == real:
        ok += 1
    else:
        bad += 1
        print("[verify] MISMATCH", src)
print("[verify] %d ok, %d bad, %d entries" % (ok, bad, len(z.namelist())))
print("[zip] md5=%s" % hashlib.md5(open(OUT, "rb").read()).hexdigest())
print("[zip] sha256=%s" % hashlib.sha256(open(OUT, "rb").read()).hexdigest())
sys.exit(0 if bad == 0 else 1)
