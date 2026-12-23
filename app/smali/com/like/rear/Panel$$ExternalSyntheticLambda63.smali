.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Lcom/like/rear/PresetStore$Preset;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;Landroid/app/Dialog;Lcom/like/rear/PresetStore$Preset;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$0:Lcom/like/rear/Panel;

    iput-object p2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$2:Lcom/like/rear/PresetStore$Preset;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$0:Lcom/like/rear/Panel;

    iget-object v1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;->f$2:Lcom/like/rear/PresetStore$Preset;

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/Panel;->lambda$showPresets$77$com-like-rear-Panel(Landroid/app/Dialog;Lcom/like/rear/PresetStore$Preset;)V

    return-void
.end method
