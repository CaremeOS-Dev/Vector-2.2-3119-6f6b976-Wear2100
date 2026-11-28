.class public final Lzz71;
.super Ljava/lang/Object;
.source "zz71"


# vector71: neutralised diagnostic sink.
#
# During the "modules are enabled but never hook" investigation this class carried the whole
# probe chain (service dispatch codes, ConfigCache key sampling, rewritten-dex descriptor state,
# parcel bookkeeping). The call sites are still in place across nc/eb/gd/ag, so the methods are
# kept with their original signatures and emptied out: a single return per method, no logging,
# no allocation, nothing on the module-query hot path.
#
# Kept rather than deleted so that re-instrumenting only needs this file replaced, not every
# call site.
.method public static a(I)V
    .registers 1

    return-void
.end method

.method public static c(I)V
    .registers 1

    return-void
.end method

.method public static d(Ljava/util/List;)V
    .registers 1

    return-void
.end method

.method public static e(Landroid/os/Parcel;)V
    .registers 1

    return-void
.end method

.method public static h(Lk9;)V
    .registers 1

    return-void
.end method
