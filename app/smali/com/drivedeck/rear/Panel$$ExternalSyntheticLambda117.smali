.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/util/function/Consumer;

.field public final synthetic f$3:Lcom/drivedeck/rear/PresetStore$Preset;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;ZLjava/util/function/Consumer;Lcom/drivedeck/rear/PresetStore$Preset;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$0:Lcom/drivedeck/rear/Panel;

    iput-boolean p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$1:Z

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$2:Ljava/util/function/Consumer;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$3:Lcom/drivedeck/rear/PresetStore$Preset;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$1:Z

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$2:Ljava/util/function/Consumer;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda117;->f$3:Lcom/drivedeck/rear/PresetStore$Preset;

    invoke-virtual {v0, v1, v2, v3}, Lcom/drivedeck/rear/Panel;->lambda$appOptions$20$com-drivedeck-rear-Panel(ZLjava/util/function/Consumer;Lcom/drivedeck/rear/PresetStore$Preset;)V

    return-void
.end method
