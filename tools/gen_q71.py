#!/usr/bin/env python3
"""Generate v10src/q71.smali -- the class bridge used by j3.loadClass.

Why this exists: the framework dex is mapped from /proc/self/fd/NN by the native loader, and
once bootstrap finishes that descriptor no longer resolves.  BaseDexClassLoader.findClass then
throws ClassNotFoundException for API classes that were simply never touched yet -- which is
exactly what kills a legacy module: its entry class is defined fine, but linking it against
de.robv.android.xposed.IXposedHookLoadPackage fails, so ClassLoader reports the *entry* class
as missing.

const-class in this file resolves through the DexCache at a point where the descriptor is still
alive, and ART then hands back the cached Class for free afterwards.  Only public classes go in
the table: IXposedMod and friends are package-private in this build, and reaching them from the
default package raises IllegalAccessError instead of returning a Class.
"""

import os
import re

SRC_ROOTS = ["v10src/de/robv/android/xposed", "v10src/io/github/libxposed"]
OUT = "v10src/q71.smali"

# Classes a module can legitimately reference, plus the ones Vector resolves through the module
# loader.  Anonymous/inner implementation classes and package-private helpers are excluded.
WANTED = [
    # legacy entry points
    "de.robv.android.xposed.IXposedHookLoadPackage",
    "de.robv.android.xposed.IXposedHookLoadPackage$Wrapper",
    "de.robv.android.xposed.IXposedHookZygoteInit",
    "de.robv.android.xposed.IXposedHookZygoteInit$StartupParam",
    "de.robv.android.xposed.IXposedHookInitPackageResources",
    "de.robv.android.xposed.IXposedHookInitPackageResources$Wrapper",
    "de.robv.android.xposed.IXposedHookCmdInit",
    "de.robv.android.xposed.IXposedHookCmdInit$StartupParam",
    # hook callbacks
    "de.robv.android.xposed.XC_MethodHook",
    "de.robv.android.xposed.XC_MethodHook$MethodHookParam",
    "de.robv.android.xposed.XC_MethodHook$Unhook",
    "de.robv.android.xposed.XC_MethodReplacement",
    "de.robv.android.xposed.callbacks.IXUnhook",
    "de.robv.android.xposed.callbacks.XCallback",
    "de.robv.android.xposed.callbacks.XCallback$Param",
    "de.robv.android.xposed.callbacks.XC_LoadPackage",
    "de.robv.android.xposed.callbacks.XC_LoadPackage$LoadPackageParam",
    "de.robv.android.xposed.callbacks.XC_InitPackageResources",
    "de.robv.android.xposed.callbacks.XC_InitPackageResources$InitPackageResourcesParam",
    "de.robv.android.xposed.callbacks.XC_LayoutInflated",
    "de.robv.android.xposed.callbacks.XC_LayoutInflated$LayoutInflatedParam",
    "de.robv.android.xposed.callbacks.XC_LayoutInflated$Unhook",
    # helpers
    "de.robv.android.xposed.XposedBridge",
    "de.robv.android.xposed.XposedBridge$CopyOnWriteSortedSet",
    "de.robv.android.xposed.XposedHelpers",
    "de.robv.android.xposed.XposedHelpers$ClassNotFoundError",
    "de.robv.android.xposed.XposedHelpers$InvocationTargetError",
    "de.robv.android.xposed.XSharedPreferences",
    "de.robv.android.xposed.SELinuxHelper",
    "de.robv.android.xposed.services.BaseService",
    "de.robv.android.xposed.services.DirectAccessService",
    "de.robv.android.xposed.services.FileResult",
    # libxposed API (used by VectorModuleManager's own compat probe)
    "io.github.libxposed.api.XposedModule",
    "io.github.libxposed.api.XposedInterface",
    "io.github.libxposed.api.XposedInterface$Chain",
    "io.github.libxposed.api.XposedInterface$CtorInvoker",
    "io.github.libxposed.api.XposedInterface$ExceptionMode",
    "io.github.libxposed.api.XposedInterface$HookBuilder",
    "io.github.libxposed.api.XposedInterface$HookHandle",
    "io.github.libxposed.api.XposedInterface$Hooker",
    "io.github.libxposed.api.XposedInterface$Invoker",
    "io.github.libxposed.api.XposedInterface$Invoker$Type",
    "io.github.libxposed.api.XposedInterface$Invoker$Type$Chain",
    "io.github.libxposed.api.XposedInterface$Invoker$Type$Origin",
    "io.github.libxposed.api.XposedInterfaceWrapper",
    "io.github.libxposed.api.XposedModuleInterface",
    "io.github.libxposed.api.XposedModuleInterface$HotReloadedParam",
    "io.github.libxposed.api.XposedModuleInterface$HotReloadingParam",
    "io.github.libxposed.api.XposedModuleInterface$ModuleLoadedParam",
    "io.github.libxposed.api.XposedModuleInterface$PackageLoadedParam",
    "io.github.libxposed.api.XposedModuleInterface$PackageReadyParam",
    "io.github.libxposed.api.XposedModuleInterface$SystemServerStartingParam",
    "io.github.libxposed.api.error.HookFailedError",
    "io.github.libxposed.api.error.XposedFrameworkError",
    # service surface modules commonly touch
    "io.github.libxposed.service.HookedProcess",
    "io.github.libxposed.service.HookedTarget",
    "io.github.libxposed.service.HookedTarget$State",
    "io.github.libxposed.service.HotReloadResult",
    "io.github.libxposed.service.HotReloadResult$Status",
    "io.github.libxposed.service.IHotReloadCallback",
    "io.github.libxposed.service.IXposedScopeCallback",
    "io.github.libxposed.service.IXposedService",
    "io.github.libxposed.service.RemotePreferences",
    "io.github.libxposed.service.RemotePreferences$Editor",
    "io.github.libxposed.service.XposedProvider",
    "io.github.libxposed.service.XposedService",
    "io.github.libxposed.service.XposedServiceHelper",
]


def desc(name):
    return "L" + name.replace(".", "/") + ";"


def is_public(name):
    path = "v10src/" + name.replace(".", "/") + ".smali"
    if not os.path.exists(path):
        return False, "missing"
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        head = fh.readline().strip()
    if not head.startswith(".class"):
        return False, "bad header"
    return ("public" in head.split()), head


def build():
    entries = []
    skipped = []
    for name in WANTED:
        ok, why = is_public(name)
        if ok:
            entries.append(name)
        else:
            skipped.append((name, why))

    L = []
    w = L.append
    w('.class public final Lq71;')
    w('.super Ljava/lang/Object;')
    w('.source "q71"')
    w('')
    w('')
    w('# vector71: cached framework ClassLoader, resolved lazily from this class\'s own definition.')
    w('.field private static e:Ljava/lang/ClassLoader;')
    w('')
    w('# vector71: name -> Class table built from the framework\'s own const-class pool.')
    w('.field private static g:Ljava/util/HashMap;')
    w('')
    w('# vector71: caps the miss log so a pathological load loop cannot flood logcat.')
    w('.field private static f:I')
    w('')
    w('')
    w('.method static constructor <clinit>()V')
    w('    .registers 4')
    w('')
    w('    new-instance v0, Ljava/util/HashMap;')
    w('')
    w('    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V')
    w('')
    w('    sput-object v0, Lq71;->g:Ljava/util/HashMap;')
    w('')

    chunk = 10
    for ci in range(0, len(entries), chunk):
        part = entries[ci:ci + chunk]
        w('    # --- chunk %d: %s .. %s' % (ci // chunk, part[0], part[-1]))
        w('    :try_start_%d' % ci)
        for name in part:
            w('    const-string v1, "%s"' % name)
            w('')
            w('    const-class v2, %s' % desc(name))
            w('')
            w('    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;')
            w('')
        w('    :try_end_%d' % ci)
        w('    .catchall {:try_start_%d .. :try_end_%d} :catch_%d' % (ci, ci, ci))
        w('')
        w('    goto :c_next_%d' % ci)
        w('')
        w('    :catch_%d' % ci)
        w('    move-exception v3')
        w('')
        w('    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V')
        w('')
        w('    :c_next_%d' % ci)

    w('    return-void')
    w('.end method')
    w('')
    w('')
    w('# vector71: bounded diagnostic for a partially built table.')
    w('.method private static d(Ljava/lang/Throwable;)V')
    w('    .registers 4')
    w('')
    w('    sget v0, Lq71;->f:I')
    w('')
    w('    const/16 v1, 0x50')
    w('')
    w('    if-ge v0, v1, :d_skip')
    w('')
    w('    new-instance v0, Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V')
    w('')
    w('    const-string v1, "clinit: "')
    w('')
    w('    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;')
    w('')
    w('    move-result-object v0')
    w('')
    w('    const-string v1, "Vector71Q"')
    w('')
    w('    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I')
    w('')
    w('    :d_skip')
    w('    return-void')
    w('.end method')
    w('')
    w('')
    w('# Kept as a no-op: XposedInit.loadModule still calls it while resolving the module parent.')
    w('.method public static a(Ljava/lang/ClassLoader;)V')
    w('    .registers 2')
    w('')
    w('    return-void')
    w('.end method')
    w('')
    w('')
    w('# Kept as a no-op: Main.bootstrap still calls it once the bridge is wired up.')
    w('.method public static b()V')
    w('    .registers 2')
    w('')
    w('    return-void')
    w('.end method')
    w('')
    w('')
    w('# vector71: the bridge.  Table first (works after the descriptor dies), then a live loader')
    w('# lookup for anything already resident.  Returns null instead of throwing.')
    w('.method public static c(Ljava/lang/String;)Ljava/lang/Class;')
    w('    .registers 5')
    w('')
    w('    sget-object v0, Lq71;->g:Ljava/util/HashMap;')
    w('')
    w('    if-eqz v0, :c_loader')
    w('')
    w('    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;')
    w('')
    w('    move-result-object v1')
    w('')
    w('    check-cast v1, Ljava/lang/Class;')
    w('')
    w('    if-eqz v1, :c_loader')
    w('')
    w('    return-object v1')
    w('')
    w('    :c_loader')
    w('    sget-object v0, Lq71;->e:Ljava/lang/ClassLoader;')
    w('')
    w('    if-eqz v0, :c_init')
    w('')
    w('    goto :c_have')
    w('')
    w('    :c_init')
    w('    const-class v0, Lq71;')
    w('')
    w('    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;')
    w('')
    w('    move-result-object v0')
    w('')
    w('    sput-object v0, Lq71;->e:Ljava/lang/ClassLoader;')
    w('')
    w('    :c_have')
    w('    :try_start_l')
    w('    invoke-virtual {v0, p0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;')
    w('')
    w('    move-result-object v1')
    w('    :try_end_l')
    w('    .catchall {:try_start_l .. :try_end_l} :catch_l')
    w('')
    w('    return-object v1')
    w('')
    w('    :catch_l')
    w('    move-exception v2')
    w('')
    w('    sget v0, Lq71;->f:I')
    w('')
    w('    const/16 v3, 0x50')
    w('')
    w('    if-ge v0, v3, :c_done')
    w('')
    w('    add-int/lit8 v0, v0, 0x1')
    w('')
    w('    sput v0, Lq71;->f:I')
    w('')
    w('    new-instance v0, Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V')
    w('')
    w('    const-string v3, "miss "')
    w('')
    w('    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;')
    w('')
    w('    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;')
    w('')
    w('    move-result-object v0')
    w('')
    w('    const-string v3, "Vector71Q"')
    w('')
    w('    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I')
    w('')
    w('    :c_done')
    w('    const/4 v0, 0x0')
    w('')
    w('    return-object v0')
    w('.end method')
    w('')

    open(OUT, "w", encoding="utf-8", newline="\n").write("\n".join(L))
    print("entries=%d skipped=%d lines=%d" % (len(entries), len(skipped), len(L)))
    for n, why in skipped:
        print("  skip %s (%s)" % (n, why))


build()
