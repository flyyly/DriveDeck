.class Lcom/like/rear/BackgroundPicker$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BackgroundPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/like/rear/BackgroundPicker;->dismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/like/rear/BackgroundPicker;


# direct methods
.method constructor <init>(Lcom/like/rear/BackgroundPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 130
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/like/rear/BackgroundPicker;->-$$Nest$fgetopen(Lcom/like/rear/BackgroundPicker;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 131
    :cond_0
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/like/rear/BackgroundPicker;->setVisibility(I)V

    .line 132
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/like/rear/BackgroundPicker;->setAlpha(F)V

    .line 133
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {p1, v0}, Lcom/like/rear/BackgroundPicker;->setScaleX(F)V

    .line 134
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {p1, v0}, Lcom/like/rear/BackgroundPicker;->setScaleY(F)V

    .line 135
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/like/rear/BackgroundPicker;->-$$Nest$mrecyclePreviews(Lcom/like/rear/BackgroundPicker;)V

    .line 136
    iget-object p1, p0, Lcom/like/rear/BackgroundPicker$1;->this$0:Lcom/like/rear/BackgroundPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/like/rear/BackgroundPicker;->-$$Nest$fputcloseAnimator(Lcom/like/rear/BackgroundPicker;Landroid/animation/ValueAnimator;)V

    .line 137
    return-void
.end method
