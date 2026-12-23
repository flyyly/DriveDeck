.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda103;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/PresetStore$Preset;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/PresetStore$Preset;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda103;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda103;->f$1:Lcom/drivedeck/rear/PresetStore$Preset;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda103;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda103;->f$1:Lcom/drivedeck/rear/PresetStore$Preset;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->lambda$onActivityResult$136$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/PresetStore$Preset;)V

    return-void
.end method
