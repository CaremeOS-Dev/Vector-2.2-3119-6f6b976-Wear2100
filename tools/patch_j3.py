#!/usr/bin/env python3
"""Replace j3.loadClass with a version that actually works on this device.

The stock body (R8 output) delegates through `Object.class.getClassLoader()`, which is null in
ART, and then dereferences it with a synthetic getClass() null check.  That throws NPE before
findClass() is ever reached, the caller's catchall swallows it and hands a null Class to
VectorModuleManager -- which is the `Loading class null` / isAssignableFrom NPE pair.

Replacement: ask the framework bridge first (it resolves the rewritten API class names), then
fall back to the real loader chain through super.loadClass, which walks findLoadedClass ->
parent -> DexPathList.findClass over the module APK.
"""

import re

PATH = "v10src/j3.smali"

BODY = """.method public final loadClass(Ljava/lang/String;Z)Ljava/lang/Class;
    .registers 4

    # vector71: framework classes first -- the injected dex rewrites every API descriptor, so a
    # plain loader lookup cannot find them by the name the module was linked against.
    invoke-static {p1}, Lq71;->c(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :q71_j3_fallback

    return-object v0

    # vector71: everything else (the module's own classes) goes through the real chain.
    :q71_j3_fallback
    invoke-super {p0, p1, p2}, Ldalvik/system/PathClassLoader;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method
"""

src = open(PATH, "r", encoding="utf-8").read()
lines = src.split("\n")

start = None
end = None
for i, ln in enumerate(lines):
    if ln.startswith(".method public final loadClass(Ljava/lang/String;Z)Ljava/lang/Class;"):
        start = i
    elif start is not None and ln.strip() == ".end method":
        end = i
        break

assert start is not None and end is not None, "loadClass block not found"
print("replacing lines %d..%d" % (start + 1, end + 1))

new = lines[:start] + BODY.rstrip("\n").split("\n") + lines[end + 1:]
open(PATH, "w", encoding="utf-8", newline="\n").write("\n".join(new))
print("written, %d lines" % len(new))
