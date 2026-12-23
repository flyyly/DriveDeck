.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda128;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;

.field public final synthetic f$1:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;Ljava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;->f$0:Lcom/like/rear/Panel;

    iput-object p2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;->f$1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;->f$0:Lcom/like/rear/Panel;

    iget-object v1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;->f$1:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p1, p2}, Lcom/like/rear/Panel;->lambda$pickRearWidget$109$com-like-rear-Panel(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V

    return-void
.end method
