.class public final synthetic Lcom/like/rear/RearClock$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/RearClock;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/RearClock;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/RearClock$$ExternalSyntheticLambda1;->f$0:Lcom/like/rear/RearClock;

    iput p2, p0, Lcom/like/rear/RearClock$$ExternalSyntheticLambda1;->f$1:F

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/like/rear/RearClock$$ExternalSyntheticLambda1;->f$0:Lcom/like/rear/RearClock;

    iget v1, p0, Lcom/like/rear/RearClock$$ExternalSyntheticLambda1;->f$1:F

    invoke-virtual {v0, v1, p1, p2}, Lcom/like/rear/RearClock;->lambda$new$1$com-like-rear-RearClock(FLandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
