.class public final Lq71;
.super Ljava/lang/Object;
.source "q71"


# vector71: cached framework ClassLoader, resolved lazily from this class's own definition.
.field private static e:Ljava/lang/ClassLoader;

# vector71: name -> Class table built from the framework's own const-class pool.
.field private static g:Ljava/util/HashMap;

# vector71: caps the miss log so a pathological load loop cannot flood logcat.
.field private static f:I


.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lq71;->g:Ljava/util/HashMap;

    # --- chunk 0: de.robv.android.xposed.IXposedHookLoadPackage .. de.robv.android.xposed.XC_MethodHook$MethodHookParam
    :try_start_0
    const-string v1, "de.robv.android.xposed.IXposedHookLoadPackage"

    const-class v2, Lde/robv/android/xposed/IXposedHookLoadPackage;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookLoadPackage$Wrapper"

    const-class v2, Lde/robv/android/xposed/IXposedHookLoadPackage$Wrapper;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookZygoteInit"

    const-class v2, Lde/robv/android/xposed/IXposedHookZygoteInit;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookZygoteInit$StartupParam"

    const-class v2, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookInitPackageResources"

    const-class v2, Lde/robv/android/xposed/IXposedHookInitPackageResources;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookInitPackageResources$Wrapper"

    const-class v2, Lde/robv/android/xposed/IXposedHookInitPackageResources$Wrapper;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookCmdInit"

    const-class v2, Lde/robv/android/xposed/IXposedHookCmdInit;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.IXposedHookCmdInit$StartupParam"

    const-class v2, Lde/robv/android/xposed/IXposedHookCmdInit$StartupParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XC_MethodHook"

    const-class v2, Lde/robv/android/xposed/XC_MethodHook;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XC_MethodHook$MethodHookParam"

    const-class v2, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    goto :c_next_0

    :catch_0
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_0
    # --- chunk 1: de.robv.android.xposed.XC_MethodHook$Unhook .. de.robv.android.xposed.callbacks.XC_LayoutInflated
    :try_start_10
    const-string v1, "de.robv.android.xposed.XC_MethodHook$Unhook"

    const-class v2, Lde/robv/android/xposed/XC_MethodHook$Unhook;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XC_MethodReplacement"

    const-class v2, Lde/robv/android/xposed/XC_MethodReplacement;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.IXUnhook"

    const-class v2, Lde/robv/android/xposed/callbacks/IXUnhook;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XCallback"

    const-class v2, Lde/robv/android/xposed/callbacks/XCallback;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XCallback$Param"

    const-class v2, Lde/robv/android/xposed/callbacks/XCallback$Param;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_LoadPackage"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_LoadPackage;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_LoadPackage$LoadPackageParam"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_InitPackageResources"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_InitPackageResources;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_InitPackageResources$InitPackageResourcesParam"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_LayoutInflated"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_LayoutInflated;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catch_10

    goto :c_next_10

    :catch_10
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_10
    # --- chunk 2: de.robv.android.xposed.callbacks.XC_LayoutInflated$LayoutInflatedParam .. de.robv.android.xposed.services.BaseService
    :try_start_20
    const-string v1, "de.robv.android.xposed.callbacks.XC_LayoutInflated$LayoutInflatedParam"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.callbacks.XC_LayoutInflated$Unhook"

    const-class v2, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XposedBridge"

    const-class v2, Lde/robv/android/xposed/XposedBridge;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XposedBridge$CopyOnWriteSortedSet"

    const-class v2, Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XposedHelpers"

    const-class v2, Lde/robv/android/xposed/XposedHelpers;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XposedHelpers$ClassNotFoundError"

    const-class v2, Lde/robv/android/xposed/XposedHelpers$ClassNotFoundError;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XposedHelpers$InvocationTargetError"

    const-class v2, Lde/robv/android/xposed/XposedHelpers$InvocationTargetError;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.XSharedPreferences"

    const-class v2, Lde/robv/android/xposed/XSharedPreferences;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.SELinuxHelper"

    const-class v2, Lde/robv/android/xposed/SELinuxHelper;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.services.BaseService"

    const-class v2, Lde/robv/android/xposed/services/BaseService;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catch_20

    goto :c_next_20

    :catch_20
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_20
    # --- chunk 3: de.robv.android.xposed.services.DirectAccessService .. io.github.libxposed.api.XposedInterface$Hooker
    :try_start_30
    const-string v1, "de.robv.android.xposed.services.DirectAccessService"

    const-class v2, Lde/robv/android/xposed/services/DirectAccessService;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "de.robv.android.xposed.services.FileResult"

    const-class v2, Lde/robv/android/xposed/services/FileResult;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModule"

    const-class v2, Lio/github/libxposed/api/XposedModule;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface"

    const-class v2, Lio/github/libxposed/api/XposedInterface;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$Chain"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Chain;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$CtorInvoker"

    const-class v2, Lio/github/libxposed/api/XposedInterface$CtorInvoker;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$ExceptionMode"

    const-class v2, Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$HookBuilder"

    const-class v2, Lio/github/libxposed/api/XposedInterface$HookBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$HookHandle"

    const-class v2, Lio/github/libxposed/api/XposedInterface$HookHandle;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$Hooker"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Hooker;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catch_30

    goto :c_next_30

    :catch_30
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_30
    # --- chunk 4: io.github.libxposed.api.XposedInterface$Invoker .. io.github.libxposed.api.XposedModuleInterface$PackageLoadedParam
    :try_start_40
    const-string v1, "io.github.libxposed.api.XposedInterface$Invoker"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Invoker;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$Invoker$Type"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Invoker$Type;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$Invoker$Type$Chain"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Invoker$Type$Chain;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterface$Invoker$Type$Origin"

    const-class v2, Lio/github/libxposed/api/XposedInterface$Invoker$Type$Origin;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedInterfaceWrapper"

    const-class v2, Lio/github/libxposed/api/XposedInterfaceWrapper;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface$HotReloadedParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$HotReloadedParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface$HotReloadingParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$HotReloadingParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface$ModuleLoadedParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface$PackageLoadedParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$PackageLoadedParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catch_40

    goto :c_next_40

    :catch_40
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_40
    # --- chunk 5: io.github.libxposed.api.XposedModuleInterface$PackageReadyParam .. io.github.libxposed.service.IHotReloadCallback
    :try_start_50
    const-string v1, "io.github.libxposed.api.XposedModuleInterface$PackageReadyParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.XposedModuleInterface$SystemServerStartingParam"

    const-class v2, Lio/github/libxposed/api/XposedModuleInterface$SystemServerStartingParam;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.error.HookFailedError"

    const-class v2, Lio/github/libxposed/api/error/HookFailedError;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.api.error.XposedFrameworkError"

    const-class v2, Lio/github/libxposed/api/error/XposedFrameworkError;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.HookedProcess"

    const-class v2, Lio/github/libxposed/service/HookedProcess;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.HookedTarget"

    const-class v2, Lio/github/libxposed/service/HookedTarget;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.HookedTarget$State"

    const-class v2, Lio/github/libxposed/service/HookedTarget$State;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.HotReloadResult"

    const-class v2, Lio/github/libxposed/service/HotReloadResult;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.HotReloadResult$Status"

    const-class v2, Lio/github/libxposed/service/HotReloadResult$Status;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.IHotReloadCallback"

    const-class v2, Lio/github/libxposed/service/IHotReloadCallback;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catch_50

    goto :c_next_50

    :catch_50
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_50
    # --- chunk 6: io.github.libxposed.service.IXposedScopeCallback .. io.github.libxposed.service.XposedServiceHelper
    :try_start_60
    const-string v1, "io.github.libxposed.service.IXposedScopeCallback"

    const-class v2, Lio/github/libxposed/service/IXposedScopeCallback;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.IXposedService"

    const-class v2, Lio/github/libxposed/service/IXposedService;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.RemotePreferences"

    const-class v2, Lio/github/libxposed/service/RemotePreferences;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.RemotePreferences$Editor"

    const-class v2, Lio/github/libxposed/service/RemotePreferences$Editor;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.XposedProvider"

    const-class v2, Lio/github/libxposed/service/XposedProvider;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.XposedService"

    const-class v2, Lio/github/libxposed/service/XposedService;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "io.github.libxposed.service.XposedServiceHelper"

    const-class v2, Lio/github/libxposed/service/XposedServiceHelper;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end_60
    .catchall {:try_start_60 .. :try_end_60} :catch_60

    goto :c_next_60

    :catch_60
    move-exception v3

    invoke-static {v3}, Lq71;->d(Ljava/lang/Throwable;)V

    :c_next_60
    return-void
.end method


# vector71: bounded diagnostic for a partially built table.
.method private static d(Ljava/lang/Throwable;)V
    .registers 4

    sget v0, Lq71;->f:I

    const/16 v1, 0x50

    if-ge v0, v1, :d_skip

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "clinit: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Vector71Q"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :d_skip
    return-void
.end method


# Kept as a no-op: XposedInit.loadModule still calls it while resolving the module parent.
.method public static a(Ljava/lang/ClassLoader;)V
    .registers 2

    return-void
.end method


# Kept as a no-op: Main.bootstrap still calls it once the bridge is wired up.
.method public static b()V
    .registers 2

    return-void
.end method


# vector71: the bridge.  Table first (works after the descriptor dies), then a live loader
# lookup for anything already resident.  Returns null instead of throwing.
.method public static c(Ljava/lang/String;)Ljava/lang/Class;
    .registers 5

    sget-object v0, Lq71;->g:Ljava/util/HashMap;

    if-eqz v0, :c_loader

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    if-eqz v1, :c_loader

    return-object v1

    :c_loader
    sget-object v0, Lq71;->e:Ljava/lang/ClassLoader;

    if-eqz v0, :c_init

    goto :c_have

    :c_init
    const-class v0, Lq71;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sput-object v0, Lq71;->e:Ljava/lang/ClassLoader;

    :c_have
    :try_start_l
    invoke-virtual {v0, p0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_l
    .catchall {:try_start_l .. :try_end_l} :catch_l

    return-object v1

    :catch_l
    move-exception v2

    # vector71: a lookup miss is the normal path here - j3.loadClass falls through to the real
    # PathClassLoader whenever this returns null. No logging: this runs on every module class load.
    :c_done
    const/4 v0, 0x0

    return-object v0
.end method
