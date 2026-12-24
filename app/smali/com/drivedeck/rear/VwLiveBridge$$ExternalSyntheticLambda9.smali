.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$2:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;->f$2:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, p1}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$prepareAction$6(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;Ljava/lang/Boolean;)V

    return-void
.end method
