.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$2:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;->f$2:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-static {v0, v1, v2}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$execute$6(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    return-void
.end method
