.class public final synthetic Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;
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


# direct methods
.method public synthetic constructor <init>(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$0:Z

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$1:Landroid/widget/FrameLayout;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-boolean v0, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$0:Z

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$1:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/drivedeck/rear/VwLiveBridge;->lambda$executeOnce$7(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
