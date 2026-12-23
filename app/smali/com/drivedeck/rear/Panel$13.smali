.class Lcom/drivedeck/rear/Panel$13;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lcom/drivedeck/rear/FramePicker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->frame()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$visible:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;I)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3451
    iput p2, p0, Lcom/drivedeck/rear/Panel$13;->val$visible:I

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelled()V
    .locals 2

    .line 3471
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$mendFraming(Lcom/drivedeck/rear/Panel;)V

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u53d6\u6d88\u60ac\u6d6e\u53d6\u666f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public done(FFFFF)V
    .locals 3

    .line 3457
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->fw()F

    move-result v0

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetframer(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/FramePicker;

    move-result-object v1

    iget v1, v1, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/drivedeck/rear/Panel$13;->val$visible:I

    int-to-float v1, v1

    mul-float/2addr p3, v0

    div-float/2addr v1, p3

    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p3}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetframer(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/FramePicker;

    move-result-object p3

    iget p3, p3, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float p3, p3

    const/high16 v2, 0x44180000    # 608.0f

    div-float/2addr v2, p3

    .line 3458
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    mul-float/2addr p5, v2

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-static {p3, p5}, Lcom/drivedeck/rear/Panel;->-$$Nest$fputcutH(Lcom/drivedeck/rear/Panel;I)V

    .line 3459
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p5, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p5}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/Panel;)I

    move-result p5

    if-lez p5, :cond_0

    mul-float/2addr p4, v2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    invoke-static {p3, p4}, Lcom/drivedeck/rear/Panel;->-$$Nest$fputcutY(Lcom/drivedeck/rear/Panel;I)V

    .line 3460
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget p4, p0, Lcom/drivedeck/rear/Panel$13;->val$visible:I

    iput p4, p3, Lcom/drivedeck/rear/Panel;->width:I

    .line 3461
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    const/16 p4, 0x23c

    iput p4, p3, Lcom/drivedeck/rear/Panel;->height:I

    .line 3462
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p3, p3, Lcom/drivedeck/rear/Panel;->cropW:Landroid/widget/SeekBar;

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p3, p3, Lcom/drivedeck/rear/Panel;->cropW:Landroid/widget/SeekBar;

    iget-object p4, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget p4, p4, Lcom/drivedeck/rear/Panel;->width:I

    add-int/lit16 p4, p4, -0xa0

    invoke-virtual {p3, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3463
    :cond_1
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p3, p3, Lcom/drivedeck/rear/Panel;->cropH:Landroid/widget/SeekBar;

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p3, p3, Lcom/drivedeck/rear/Panel;->cropH:Landroid/widget/SeekBar;

    iget-object p4, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget p4, p4, Lcom/drivedeck/rear/Panel;->height:I

    add-int/lit16 p4, p4, -0xa0

    invoke-virtual {p3, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3464
    :cond_2
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iput v1, p3, Lcom/drivedeck/rear/Panel;->scale:F

    .line 3465
    iget-object p3, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    neg-float p1, p1

    mul-float/2addr p1, v0

    mul-float/2addr p1, v1

    iput p1, p3, Lcom/drivedeck/rear/Panel;->left:F

    .line 3466
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    neg-float p2, p2

    mul-float/2addr p2, v0

    mul-float/2addr p2, v1

    iput p2, p1, Lcom/drivedeck/rear/Panel;->top:F

    .line 3467
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->applyCrop()V

    .line 3468
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$mendFraming(Lcom/drivedeck/rear/Panel;)V

    .line 3469
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->status:Landroid/widget/TextView;

    const-string p2, "\u53d6\u666f\u5df2\u66f4\u65b0\uff0c\u6ee1\u610f\u7684\u8bdd\u8bb0\u5f97\u4fdd\u5b58\u9884\u8bbe"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3470
    return-void
.end method

.method public surface(Landroid/view/Surface;)V
    .locals 1

    .line 3453
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    invoke-virtual {v0, p1}, Lcom/drivedeck/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 3454
    :cond_0
    return-void
.end method

.method public touch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 1

    .line 3455
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$13;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0, p1, p2}, Lcom/drivedeck/rear/Panel;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    return-void
.end method
