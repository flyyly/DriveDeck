.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(JLandroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$0:J

    iput-object p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-wide v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$0:J

    iget-object v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;->f$1:Landroid/widget/FrameLayout;

    invoke-static {v0, v1, v2}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$finishAction$11(JLandroid/widget/FrameLayout;)V

    return-void
.end method
