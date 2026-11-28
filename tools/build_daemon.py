#!/usr/bin/env python3
"""Rebuild the Vector manager APK from msrc1 smali, preserving entry order/compression."""
import os
import shutil
import subprocess
import sys
import zipfile

WORK = "E:/AIwork/2026-11-14-12-28-23"
TOOLS = "E:/AIwork/2026-10-11-22-14-21/work"
SRC_APK = os.path.join(WORK, "daemon_dev.apk")
SMALI_DIR = os.path.join(WORK, "dsrc")
DEX_OUT = os.path.join(WORK, "dnew.dex")
OUT_APK = os.path.join(WORK, "daemon_v13_unsigned.apk")
FW = os.path.join(WORK, "mq")  # framework dir (empty; no custom framework needed)

def build_dex():
    jar = os.path.join(TOOLS, "smali-2.5.2.jar")
    cp = os.pathsep.join([jar, os.path.join(TOOLS, "util-2.5.2.jar"),
                          os.path.join(TOOLS, "dexlib2-2.5.2.jar"),
                          os.path.join(TOOLS, "guava-31.1-jre.jar"),
                          os.path.join(TOOLS, "jcommander.jar"),
                          os.path.join(TOOLS, "antlr-runtime-3.5.3.jar")])
    cmd = ["java", "-Xmx820m", "-Xss8m", "-XX:+UseSerialGC", "-XX:MaxMetaspaceSize=256m", "-cp", cp, "org.jf.smali.Main", "a", "--api", "25", "-o", DEX_OUT, SMALI_DIR]
    print("[smali]", " ".join(cmd))
    r = subprocess.run(cmd)
    if r.returncode != 0:
        sys.exit("smali failed rc=%d" % r.returncode)
    print("[smali] %s -> %d bytes" % (DEX_OUT, os.path.getsize(DEX_OUT)))

DT = (1981, 1, 1, 1, 1, 0)

def repack():
    if os.path.exists(OUT_APK):
        os.remove(OUT_APK)
    zin = zipfile.ZipFile(SRC_APK, "r")
    zout = zipfile.ZipFile(OUT_APK, "w")
    for info in zin.infolist():
        data = zin.read(info.filename)
        if info.filename == "classes.dex":
            data = open(DEX_OUT, "rb").read()
            print("[repack] classes.dex replaced: %d bytes" % len(data))
        zi = zipfile.ZipInfo(info.filename, date_time=DT)
        zi.compress_type = info.compress_type
        zi.external_attr = info.external_attr
        zi.internal_attr = info.internal_attr
        zi.create_system = info.create_system
        zout.writestr(zi, data)
    zout.close()
    zin.close()
    print("[repack] %s -> %d bytes" % (OUT_APK, os.path.getsize(OUT_APK)))

def sign():
    jar = os.path.join(TOOLS, "uber-apk-signer.jar")
    cmd = ["java", "-jar", jar, "-a", OUT_APK, "--allowResign", "-o", os.path.join(WORK, "dsigned")]
    print("[sign]", " ".join(cmd))
    r = subprocess.run(cmd)
    if r.returncode != 0:
        sys.exit("sign failed rc=%d" % r.returncode)

if __name__ == "__main__":
    if "--skip-dex" not in sys.argv:
        build_dex()
    repack()
    sign()
