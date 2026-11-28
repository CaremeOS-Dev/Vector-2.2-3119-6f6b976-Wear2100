.class public final Lvh;
.super Li;
.source "r8-map-id-ecdb02d2c98a620f572695733c79af59978960720ef1b2462a8a313d838753dc"


# direct methods
.method public constructor <init>(Ljava/lang/reflect/AccessibleObject;)V
    .registers 2

    invoke-direct {p0, p1}, Li;-><init>(Ljava/lang/reflect/AccessibleObject;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    const/4 v5, 0x0

    const/16 v6, 0x18

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v6}, Li;->c(Li;Ljava/lang/Object;[Ljava/lang/Object;ZLio/github/libxposed/api/XposedInterface$Invoker$Type;Le0;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
