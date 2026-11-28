#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把 Vector 三份 dex 里编译期写死的版本常量统一改成 v2.2 (3119) / 6f6b976e。"""
import io, sys

VER = "2.2"
CODE_HEX = "0xc2f"      # 3119
COMMIT = "6f6b976e"

def patch_line(path, lineno, old, new):
    with io.open(path, "r", encoding="utf-8", newline="") as f:
        lines = f.readlines()
    i = lineno - 1
    if old not in lines[i]:
        print("MISS %s:%d expected %r got %r" % (path, lineno, old, lines[i].strip()))
        return False
    lines[i] = lines[i].replace(old, new)
    with io.open(path, "w", encoding="utf-8", newline="") as f:
        f.writelines(lines)
    print("OK   %s:%d  %s" % (path, lineno, new))
    return True

jobs = [
    # ---- daemon dex：IManagerService 的版本回包 ----
    ("dsrc/qc.smali", 5023, '"1.0"', '"%s"' % VER),
    ("dsrc/qc.smali", 5041, "const-wide/16 v0, 0x1", "const-wide/16 v0, %s" % CODE_HEX),
    ("dsrc/qc.smali", 4984, '"8126e9b+87a8e6740aa3"', '"%s"' % COMMIT),
    # ---- daemon dex：框架信息 Map ----
    ("dsrc/ll.smali", 9459, '"1.0"', '"%s"' % VER),
    ("dsrc/ll.smali", 9468, "const-wide/16 v1, 0x1", "const-wide/16 v1, %s" % CODE_HEX),
    # ---- daemon dex：日志/上报字符串 ----
    ("dsrc/ma.smali", 3732,
     '"Vector release 1.0 (1) 8126e9b+87a8e6740aa3"',
     '"Vector release %s (%d) %s"' % (VER, 3119, COMMIT)),
    ("dsrc/org/matrix/vector/daemon/VectorDaemon.smali", 1482,
     '"Version 1.0 (1) commit 8126e9b+87a8e6740aa3"',
     '"Version %s (%d) commit %s"' % (VER, 3119, COMMIT)),
    ("dsrc/xc.smali", 2423, '"8126e9b+87a8e6740aa3"', '"%s"' % COMMIT),
    # ---- framework dex：XposedInterface.getFrameworkVersion / Code ----
    ("v10src/q2.smali", 1344, '"1.0"', '"%s"' % VER),
    ("v10src/q2.smali", 1688, "const-wide/16 v0, 0x1", "const-wide/16 v0, %s" % CODE_HEX),
    # ---- manager dex ----
    ("msrc1/aj.smali", 170,
     '"Vector release 1.0 (1) 8126e9b+87a8e6740aa3"',
     '"Vector release %s (%d) %s"' % (VER, 3119, COMMIT)),
    ("msrc1/aj.smali", 713,
     '"Vector release 1.0 (1) 8126e9b+87a8e6740aa3"',
     '"Vector release %s (%d) %s"' % (VER, 3119, COMMIT)),
    ("msrc1/zi.smali", 187,
     '"Vector release 1.0 (1) 8126e9b+87a8e6740aa3"',
     '"Vector release %s (%d) %s"' % (VER, 3119, COMMIT)),
    ("msrc1/bp2.smali", 19262, '"8126e9b+87a8e6740aa3"', '"%s"' % COMMIT),
    ("msrc1/l3.smali", 2347,
     '"manager 1.0 (1) 8126e9b+87a8e6740aa3"',
     '"manager %s (%d) %s"' % (VER, 3119, COMMIT)),
    ("msrc1/l3.smali", 3032,
     '\\nmanager 1.0 (1) 8126e9b+87a8e6740aa3 \\u00b7 ',
     '\\nmanager %s (%d) %s \\u00b7 ' % (VER, 3119, COMMIT)),
]

ok = 0
for path, lineno, old, new in jobs:
    if patch_line(path, lineno, old, new):
        ok += 1

print("\n%d/%d patched" % (ok, len(jobs)))
sys.exit(0 if ok == len(jobs) else 1)
