.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$2:I

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$finishAction$11(Landroid/widget/FrameLayout;Ljava/lang/String;ILandroid/content/DialogInterface;)V

    return-void
.end method
