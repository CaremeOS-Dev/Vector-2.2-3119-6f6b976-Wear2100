.class public interface abstract annotation Ln6;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Ln6;
        arity = ""
        completionCandidates = Li6;
        converter = {}
        defaultValue = "__no_default_value__"
        description = {}
        descriptionKey = ""
        echo = false
        fallbackValue = ""
        help = false
        hidden = false
        hideParamSyntax = false
        interactive = false
        mapFallbackValue = "__unspecified__"
        negatable = false
        order = -0x1
        paramLabel = ""
        parameterConsumer = Lm6;
        preprocessor = Ll6;
        prompt = ""
        required = false
        scope = .enum Lb7;->b:Lb7;
        showDefaultValue = .enum Ls4;->d:Ls4;
        split = ""
        splitSynopsisLabel = ""
        type = {}
        usageHelp = false
        versionHelp = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract arity()Ljava/lang/String;
.end method

.method public abstract completionCandidates()Ljava/lang/Class;
.end method

.method public abstract converter()[Ljava/lang/Class;
.end method

.method public abstract defaultValue()Ljava/lang/String;
.end method

.method public abstract description()[Ljava/lang/String;
.end method

.method public abstract descriptionKey()Ljava/lang/String;
.end method

.method public abstract echo()Z
.end method

.method public abstract fallbackValue()Ljava/lang/String;
.end method

.method public abstract help()Z
.end method

.method public abstract hidden()Z
.end method

.method public abstract hideParamSyntax()Z
.end method

.method public abstract interactive()Z
.end method

.method public abstract mapFallbackValue()Ljava/lang/String;
.end method

.method public abstract names()[Ljava/lang/String;
.end method

.method public abstract negatable()Z
.end method

.method public abstract order()I
.end method

.method public abstract paramLabel()Ljava/lang/String;
.end method

.method public abstract parameterConsumer()Ljava/lang/Class;
.end method

.method public abstract preprocessor()Ljava/lang/Class;
.end method

.method public abstract prompt()Ljava/lang/String;
.end method

.method public abstract required()Z
.end method

.method public abstract scope()Lb7;
.end method

.method public abstract showDefaultValue()Ls4;
.end method

.method public abstract split()Ljava/lang/String;
.end method

.method public abstract splitSynopsisLabel()Ljava/lang/String;
.end method

.method public abstract type()[Ljava/lang/Class;
.end method

.method public abstract usageHelp()Z
.end method

.method public abstract versionHelp()Z
.end method
