.class Lcom/drivedeck/rear/StaticView$Ctl$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/StaticView$Ctl;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field cancelled:Z

.field final synthetic this$1:Lcom/drivedeck/rear/StaticView$Ctl;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/StaticView$Ctl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 715
    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 717
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->cancelled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .line 719
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    const/4 v0, 0x0

    iput v0, p1, Lcom/drivedeck/rear/StaticView$Ctl;->hold:F

    .line 720
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    invoke-virtual {p1}, Lcom/drivedeck/rear/StaticView$Ctl;->invalidate()V

    .line 721
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->cancelled:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-boolean p1, p1, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-boolean p1, p1, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    invoke-virtual {p1}, Lcom/drivedeck/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 722
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 723
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/drivedeck/rear/StaticView$Ctl;->pending(Z)V

    .line 724
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object p1, p1, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    const-string v1, "widget_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 725
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object p1, p1, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {p1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object p1

    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v1, v1, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/drivedeck/rear/Panel;->clickWidgetButton(Ljava/lang/String;)Z

    move-result p1

    .line 726
    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    invoke-virtual {v1, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->pending(Z)V

    .line 727
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v0, v0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    if-eqz p1, :cond_1

    const-string p1, "\u5df2\u5411\u9886\u514b\u5c0f\u7ec4\u4ef6\u63d0\u4ea4\u64cd\u4f5c"

    goto :goto_0

    :cond_1
    const-string p1, "\u5c0f\u7ec4\u4ef6\u6309\u94ae\u5f53\u524d\u4e0d\u53ef\u7528"

    :goto_0
    invoke-virtual {v0, p1}, Lcom/drivedeck/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 728
    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object p1, p1, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {p1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object p1

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v0, v0, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v0, v0, Lcom/drivedeck/rear/StaticView$Ctl;->label:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "click|"

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl$1;->this$1:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v0, v0, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feature|"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/Panel;->uiCommand(Ljava/lang/String;)V

    .line 729
    :goto_2
    return-void

    .line 721
    :cond_4
    :goto_3
    return-void
.end method
