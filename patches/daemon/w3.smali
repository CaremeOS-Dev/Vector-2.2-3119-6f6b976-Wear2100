.class public interface abstract annotation Lw3;
.super Ljava/lang/Object;
.source "r8-map-id-3c0da2acef534146e762c616d9891733842d8922b1c95892ad564763e6d07abf"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lw3;
        abbreviateSynopsis = false
        addMethodSubcommands = true
        aliases = {}
        commandListHeading = "Commands:%n"
        customSynopsis = {}
        defaultValueProvider = Lj6;
        description = {}
        descriptionHeading = ""
        exitCodeList = {}
        exitCodeListHeading = ""
        exitCodeOnExecutionException = 0x1
        exitCodeOnInvalidInput = 0x2
        exitCodeOnSuccess = 0x0
        exitCodeOnUsageHelp = 0x0
        exitCodeOnVersionHelp = 0x0
        footer = {}
        footerHeading = ""
        header = {}
        headerHeading = ""
        helpCommand = false
        hidden = false
        mixinStandardHelpOptions = false
        modelTransformer = Lk6;
        name = "<main class>"
        optionListHeading = ""
        parameterListHeading = ""
        preprocessor = Ll6;
        requiredOptionMarker = ' '
        resourceBundle = ""
        scope = .enum Lb7;->b:Lb7;
        separator = "="
        showAtFileInUsageHelp = false
        showDefaultValues = false
        showEndOfOptionsDelimiterInUsageHelp = false
        sortOptions = true
        sortSynopsis = true
        subcommands = {}
        subcommandsRepeatable = false
        synopsisHeading = "Usage: "
        synopsisSubcommandLabel = "[COMMAND]"
        usageHelpAutoWidth = false
        usageHelpWidth = 0x50
        version = {}
        versionProvider = Lni;
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract abbreviateSynopsis()Z
.end method

.method public abstract addMethodSubcommands()Z
.end method

.method public abstract aliases()[Ljava/lang/String;
.end method

.method public abstract commandListHeading()Ljava/lang/String;
.end method

.method public abstract customSynopsis()[Ljava/lang/String;
.end method

.method public abstract defaultValueProvider()Ljava/lang/Class;
.end method

.method public abstract description()[Ljava/lang/String;
.end method

.method public abstract descriptionHeading()Ljava/lang/String;
.end method

.method public abstract exitCodeList()[Ljava/lang/String;
.end method

.method public abstract exitCodeListHeading()Ljava/lang/String;
.end method

.method public abstract exitCodeOnExecutionException()I
.end method

.method public abstract exitCodeOnInvalidInput()I
.end method

.method public abstract exitCodeOnSuccess()I
.end method

.method public abstract exitCodeOnUsageHelp()I
.end method

.method public abstract exitCodeOnVersionHelp()I
.end method

.method public abstract footer()[Ljava/lang/String;
.end method

.method public abstract footerHeading()Ljava/lang/String;
.end method

.method public abstract header()[Ljava/lang/String;
.end method

.method public abstract headerHeading()Ljava/lang/String;
.end method

.method public abstract helpCommand()Z
.end method

.method public abstract hidden()Z
.end method

.method public abstract mixinStandardHelpOptions()Z
.end method

.method public abstract modelTransformer()Ljava/lang/Class;
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract optionListHeading()Ljava/lang/String;
.end method

.method public abstract parameterListHeading()Ljava/lang/String;
.end method

.method public abstract preprocessor()Ljava/lang/Class;
.end method

.method public abstract requiredOptionMarker()C
.end method

.method public abstract resourceBundle()Ljava/lang/String;
.end method

.method public abstract scope()Lb7;
.end method

.method public abstract separator()Ljava/lang/String;
.end method

.method public abstract showAtFileInUsageHelp()Z
.end method

.method public abstract showDefaultValues()Z
.end method

.method public abstract showEndOfOptionsDelimiterInUsageHelp()Z
.end method

.method public abstract sortOptions()Z
.end method

.method public abstract sortSynopsis()Z
.end method

.method public abstract subcommands()[Ljava/lang/Class;
.end method

.method public abstract subcommandsRepeatable()Z
.end method

.method public abstract synopsisHeading()Ljava/lang/String;
.end method

.method public abstract synopsisSubcommandLabel()Ljava/lang/String;
.end method

.method public abstract usageHelpAutoWidth()Z
.end method

.method public abstract usageHelpWidth()I
.end method

.method public abstract version()[Ljava/lang/String;
.end method

.method public abstract versionProvider()Ljava/lang/Class;
.end method
