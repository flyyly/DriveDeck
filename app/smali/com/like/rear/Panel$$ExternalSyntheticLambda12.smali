.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;

.field public final synthetic f$1:Landroid/widget/SeekBar;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;->f$0:Lcom/like/rear/Panel;

    iput-object p2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;->f$1:Landroid/widget/SeekBar;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;->f$0:Lcom/like/rear/Panel;

    iget-object v1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;->f$1:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1, p1}, Lcom/like/rear/Panel;->lambda$buildStaticBox$134$com-like-rear-Panel(Landroid/widget/SeekBar;Landroid/view/View;)V

    return-void
.end method
