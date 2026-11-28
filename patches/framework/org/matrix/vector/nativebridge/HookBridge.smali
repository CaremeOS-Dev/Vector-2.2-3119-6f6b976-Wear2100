.class public final Lorg/matrix/vector/nativebridge/HookBridge;
.super Ljava/lang/Object;
.source "r8-map-id-ecdb02d2c98a620f572695733c79af59978960720ef1b2462a8a313d838753dc"


# direct methods
.method public static final native allocateObject(Ljava/lang/Class;)Ljava/lang/Object;
.end method

.method public static final native callbackSnapshot(Ljava/lang/Class;Ljava/lang/reflect/AccessibleObject;)[[Ljava/lang/Object;
.end method

.method public static final native deoptimizeMethod(Ljava/lang/reflect/AccessibleObject;)Z
.end method

.method public static final native findStaticInitializer(Ljava/lang/Class;[JJ)Ljava/lang/reflect/AccessibleObject;
.end method

.method public static final native hookMethod(ZLjava/lang/reflect/AccessibleObject;Ljava/lang/Class;ILjava/lang/Object;)Z
.end method

.method public static final native instanceOf(Ljava/lang/Object;Ljava/lang/Class;)Z
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static final native invokeOriginal(Ljava/lang/reflect/AccessibleObject;[C[Ljava/lang/Class;Ljava/lang/Class;ZZLjava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public static final varargs native invokeOriginalMethod(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public static final native legacyApiPrefixes()[Ljava/lang/String;
.end method

.method public static final native makeFieldWritable(Ljava/lang/reflect/Field;I)Z
.end method

.method public static final native replaceCallback(ZLjava/lang/reflect/AccessibleObject;Ljava/lang/Object;Ljava/lang/Object;I)Z
.end method

.method public static final native setTrusted(Ljava/lang/Object;)Z
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static final native unhookMethod(ZLjava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
.end method
