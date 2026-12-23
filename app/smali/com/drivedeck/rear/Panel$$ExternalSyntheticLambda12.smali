.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Landroid/widget/SeekBar;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda12;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda12;->f$1:Landroid/widget/SeekBar;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda12;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda12;->f$1:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1, p1}, Lcom/drivedeck/rear/Panel;->lambda$buildStaticBox$134$com-drivedeck-rear-Panel(Landroid/widget/SeekBar;Landroid/view/View;)V

    return-void
.end method
