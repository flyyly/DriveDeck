.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/drivedeck/rear/PresetStore$Preset;

.field public final synthetic f$3:Landroid/app/Dialog;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Ljava/lang/String;Lcom/drivedeck/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$2:Lcom/drivedeck/rear/PresetStore$Preset;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$3:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$2:Lcom/drivedeck/rear/PresetStore$Preset;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$3:Landroid/app/Dialog;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda116;->f$4:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/drivedeck/rear/Panel;->lambda$showReportPreset$84$com-drivedeck-rear-Panel(Ljava/lang/String;Lcom/drivedeck/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V

    return-void
.end method
