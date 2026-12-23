.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/PresetStore$Preset;

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/PresetStore$Preset;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$1:Lcom/drivedeck/rear/PresetStore$Preset;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$1:Lcom/drivedeck/rear/PresetStore$Preset;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda64;->f$2:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2, p1}, Lcom/drivedeck/rear/Panel;->lambda$showPresets$79$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
