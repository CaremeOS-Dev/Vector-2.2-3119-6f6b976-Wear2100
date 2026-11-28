.class public interface abstract annotation Lq3;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lq3;
        exclusive = true
        heading = "__no_heading__"
        headingKey = "__no_heading_key__"
        multiplicity = "0..1"
        order = -0x1
        validate = true
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract exclusive()Z
.end method

.method public abstract heading()Ljava/lang/String;
.end method

.method public abstract headingKey()Ljava/lang/String;
.end method

.method public abstract multiplicity()Ljava/lang/String;
.end method

.method public abstract order()I
.end method

.method public abstract validate()Z
.end method
