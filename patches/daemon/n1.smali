.class public interface abstract annotation Ln1;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Ln1;
        cls = .enum Lp1;->d:Lp1;
        elementType = .enum Lr1;->b:Lr1;
        index = 0x0
        optional = false
        tagNumber = -0x1
        tagging = .enum Lq1;->b:Lq1;
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract cls()Lp1;
.end method

.method public abstract elementType()Lr1;
.end method

.method public abstract index()I
.end method

.method public abstract optional()Z
.end method

.method public abstract tagNumber()I
.end method

.method public abstract tagging()Lq1;
.end method

.method public abstract type()Lr1;
.end method
