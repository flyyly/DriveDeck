.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/widget/FrameLayout;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;


# direct methods
.method public synthetic constructor <init>(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$0:Z

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$1:Landroid/widget/FrameLayout;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$5:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-boolean v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$0:Z

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$1:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;->f$5:Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;

    invoke-static/range {v0 .. v5}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$executeOnce$7(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;)V

    return-void
.end method
