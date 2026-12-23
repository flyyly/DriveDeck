.class public final synthetic Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;->f$0:I

    iput-object p2, p0, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget v0, p0, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;->f$0:I

    iget-object v1, p0, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->lambda$rear$4(ILandroid/view/View;)V

    return-void
.end method
