.class Lcom/drivedeck/rear/StaticView$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/StaticView$1;->settle(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/drivedeck/rear/StaticView$1;

.field final synthetic val$target:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/StaticView$1;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 218
    iput p2, p0, Lcom/drivedeck/rear/StaticView$1$1;->val$target:I

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 220
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    iget-object p1, p1, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    iget v0, p0, Lcom/drivedeck/rear/StaticView$1$1;->val$target:I

    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    iget-object v1, v1, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mpageCount(Lcom/drivedeck/rear/StaticView;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fputdockPage(Lcom/drivedeck/rear/StaticView;I)V

    .line 221
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    const/4 v0, 0x0

    iput v0, p1, Lcom/drivedeck/rear/StaticView$1;->offset:F

    .line 222
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    .line 223
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    const/4 v1, -0x1

    iput v1, p1, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    .line 224
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    iput-object v0, p1, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    .line 225
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    iget-object p1, p1, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1$1;->this$1:Lcom/drivedeck/rear/StaticView$1;

    iget-object v0, v0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetallControls(Lcom/drivedeck/rear/StaticView;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mbuildDock(Lcom/drivedeck/rear/StaticView;Ljava/util/List;)V

    .line 226
    return-void
.end method
