.class Lcom/drivedeck/rear/BackgroundPicker$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BackgroundPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/BackgroundPicker;->snapTo(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/BackgroundPicker;

.field final synthetic val$finalTarget:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/BackgroundPicker;I)V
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

    .line 183
    iput p2, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->val$finalTarget:I

    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .line 185
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->val$finalTarget:I

    invoke-static {p1, v0}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fputcurrent(Lcom/drivedeck/rear/BackgroundPicker;I)V

    .line 186
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fputoffset(Lcom/drivedeck/rear/BackgroundPicker;F)V

    .line 187
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fputsnapAnimator(Lcom/drivedeck/rear/BackgroundPicker;Landroid/animation/ValueAnimator;)V

    .line 188
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-virtual {p1}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 189
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fgethandler(Lcom/drivedeck/rear/BackgroundPicker;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-static {v0}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fgetautoClose(Lcom/drivedeck/rear/BackgroundPicker;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 190
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fgethandler(Lcom/drivedeck/rear/BackgroundPicker;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker$2;->this$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-static {v0}, Lcom/drivedeck/rear/BackgroundPicker;->-$$Nest$fgetautoClose(Lcom/drivedeck/rear/BackgroundPicker;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 191
    return-void
.end method
