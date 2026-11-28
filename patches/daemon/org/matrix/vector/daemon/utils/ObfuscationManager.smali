.class public final Lorg/matrix/vector/daemon/utils/ObfuscationManager;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"


# direct methods
.method public static final native createSharedMemory(Ljava/lang/String;J)I
.end method

.method public static final native getSignatures()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public static final native obfuscateDex(IJ)[J
.end method
