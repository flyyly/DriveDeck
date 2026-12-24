.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;ZILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$0:Landroid/widget/FrameLayout;

    iput-boolean p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$1:Z

    iput p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$2:I

    iput-object p4, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$0:Landroid/widget/FrameLayout;

    iget-boolean v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$1:Z

    iget v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$2:I

    iget-object v3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$resolveSafety$12(Landroid/widget/FrameLayout;ZILjava/lang/String;)V

    return-void
.end method
