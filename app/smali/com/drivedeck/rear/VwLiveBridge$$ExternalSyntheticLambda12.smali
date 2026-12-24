.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$0:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$0:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$1:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$finishAction$11(Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;Landroid/widget/FrameLayout;)V

    return-void
.end method
