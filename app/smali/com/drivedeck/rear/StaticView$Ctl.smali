.class final Lcom/drivedeck/rear/StaticView$Ctl;
.super Landroid/view/View;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/StaticView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Ctl"
.end annotation


# instance fields
.field available:Z

.field busy:Z

.field private downX:F

.field private downY:F

.field private final holdRunnable:Ljava/lang/Runnable;

.field icon:Landroid/graphics/Bitmap;

.field key:Ljava/lang/String;

.field label:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field pending:Z

.field pendingSince:J

.field plain:Z

.field final synthetic this$0:Lcom/drivedeck/rear/StaticView;

.field private touched:Z

.field waiting:Z


# direct methods
.method public static synthetic $r8$lambda$yRwWLl4tKS2I3kdSNKYVS2Yf5S0(Lcom/drivedeck/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->onHold()V

    return-void
.end method

.method constructor <init>(Lcom/drivedeck/rear/StaticView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 969
    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 960
    const-string p1, ""

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->label:Ljava/lang/String;

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    .line 966
    new-instance p1, Lcom/drivedeck/rear/StaticView$Ctl$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/StaticView$Ctl$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/StaticView$Ctl;)V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    .line 967
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    .line 969
    return-void
.end method

.method private onHold()V
    .locals 1

    .line 1043
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1044
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1045
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 1046
    invoke-direct {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->operate()V

    .line 1047
    return-void

    .line 1043
    :cond_1
    :goto_0
    return-void
.end method

.method private operate()V
    .locals 2

    .line 1051
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1052
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/drivedeck/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0, p0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mshowControlConfirmation(Lcom/drivedeck/rear/StaticView;Lcom/drivedeck/rear/StaticView$Ctl;)V

    return-void

    .line 1053
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mcancelControlConfirmation(Lcom/drivedeck/rear/StaticView;)V

    .line 1054
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/drivedeck/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0, p0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mpress(Lcom/drivedeck/rear/StaticView;Lcom/drivedeck/rear/StaticView$Ctl;)V

    return-void

    .line 1055
    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->pinPad:Lcom/drivedeck/rear/PinPad;

    if-nez v0, :cond_3

    return-void

    .line 1056
    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->wakeForWidget()V

    .line 1057
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->pinPad:Lcom/drivedeck/rear/PinPad;

    new-instance v1, Lcom/drivedeck/rear/StaticView$Ctl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/StaticView$Ctl$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/StaticView$Ctl;)V

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/PinPad;->ask(Ljava/lang/Runnable;)V

    .line 1058
    return-void

    .line 1051
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$operate$0$com-drivedeck-rear-StaticView$Ctl()V
    .locals 1

    .line 1057
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0, p0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mpress(Lcom/drivedeck/rear/StaticView;Lcom/drivedeck/rear/StaticView$Ctl;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1070
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1071
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1072
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 999
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 1000
    :cond_0
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pendingSince:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1f40

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    .line 1001
    :cond_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v4}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetrem(Lcom/drivedeck/rear/StaticView;)F

    move-result v4

    const v5, 0x3f2e147b    # 0.68f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v4}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetrem(Lcom/drivedeck/rear/StaticView;)F

    move-result v4

    const v5, 0x4049999a    # 3.15f

    mul-float/2addr v4, v5

    div-float/2addr v4, v2

    .line 1002
    iget-boolean v2, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x1

    .line 1003
    :cond_3
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/drivedeck/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v2

    .line 1004
    iget-object v5, p0, Lcom/drivedeck/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v6}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetarmedControl(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/StaticView$Ctl;

    move-result-object v6

    if-ne v6, p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, -0x1

    :goto_0
    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/StaticView$Ctl;->tint(I)Landroid/graphics/ColorFilter;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1005
    iget-object v2, p0, Lcom/drivedeck/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    if-eqz v1, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-double v5, v5

    const-wide/high16 v7, 0x4074000000000000L    # 320.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x405fc00000000000L    # 127.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4060000000000000L    # 128.0

    add-double/2addr v5, v7

    double-to-int v5, v5

    goto :goto_1

    :cond_5
    const/16 v5, 0xff

    :goto_1
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1006
    iget-object v2, p0, Lcom/drivedeck/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    sub-float v6, v0, v4

    sub-float v7, v3, v4

    add-float/2addr v0, v4

    add-float/2addr v3, v4

    invoke-direct {v5, v6, v7, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1007
    if-eqz v1, :cond_6

    const-wide/16 v0, 0x28

    invoke-virtual {p0, v0, v1}, Lcom/drivedeck/rear/StaticView$Ctl;->postInvalidateDelayed(J)V

    .line 1008
    :cond_6
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1011
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 1038
    return v2

    .line 1035
    :pswitch_0
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1036
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1037
    return v2

    .line 1021
    :pswitch_1
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->downX:F

    sub-float/2addr v0, v3

    float-to-double v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->downY:F

    sub-float/2addr p1, v0

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    .line 1022
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_0

    .line 1023
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1024
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1026
    :cond_0
    return v2

    .line 1028
    :pswitch_2
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1029
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1030
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1032
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {p1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/Panel;

    move-result-object p1

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lcom/drivedeck/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->operate()V

    .line 1033
    :cond_1
    return v2

    .line 1013
    :pswitch_3
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    .line 1014
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->downX:F

    .line 1015
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->downY:F

    .line 1016
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1017
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->touched:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x28a

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/StaticView$Ctl;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1018
    :cond_3
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->waiting:Z

    if-eqz v0, :cond_4

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    goto :goto_0

    :cond_4
    const-string v0, "\u5c0f\u7ec4\u4ef6\u6309\u94ae\u73b0\u5728\u4e0d\u53ef\u7528"

    :goto_0
    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1019
    :cond_5
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method pending(Z)V
    .locals 2

    .line 993
    iput-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    .line 994
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pendingSince:J

    .line 995
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->invalidate()V

    .line 996
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 1061
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 1062
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    if-nez v0, :cond_0

    .line 1063
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 1064
    invoke-direct {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->operate()V

    .line 1066
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method set(Lcom/drivedeck/rear/CarWidgetButtons$Button;)V
    .locals 7

    .line 972
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 973
    :goto_1
    iget-object v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v3}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetarmedControl(Lcom/drivedeck/rear/StaticView;)Lcom/drivedeck/rear/StaticView$Ctl;

    move-result-object v3

    if-ne v3, p0, :cond_3

    if-nez v0, :cond_2

    iget-boolean v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->enabled:Z

    if-nez v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v3}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mcancelControlConfirmation(Lcom/drivedeck/rear/StaticView;)V

    .line 974
    :cond_3
    if-nez v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pendingSince:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1f40

    cmp-long v3, v3, v5

    if-lez v3, :cond_5

    :cond_4
    iput-boolean v2, p0, Lcom/drivedeck/rear/StaticView$Ctl;->pending:Z

    .line 975
    :cond_5
    if-eqz v0, :cond_6

    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-static {v3}, Lcom/drivedeck/rear/CarWidgetButtons;->plain(Landroid/graphics/Bitmap;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->plain:Z

    .line 976
    :cond_6
    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iput-object v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->key:Ljava/lang/String;

    .line 977
    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    iput-object v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->label:Ljava/lang/String;

    .line 978
    iget-object v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    iput-object v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    .line 979
    iget-boolean v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->busy:Z

    iput-boolean v3, p0, Lcom/drivedeck/rear/StaticView$Ctl;->busy:Z

    .line 980
    iget-boolean v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->enabled:Z

    if-nez v3, :cond_8

    iget-boolean v3, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->busy:Z

    if-eqz v3, :cond_7

    goto :goto_2

    :cond_7
    move v1, v2

    :cond_8
    :goto_2
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    .line 981
    iget-boolean p1, p1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->waiting:Z

    iput-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->waiting:Z

    .line 983
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->waiting:Z

    if-eqz p1, :cond_9

    if-eqz v0, :cond_c

    :cond_9
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->available:Z

    if-eqz p1, :cond_a

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_a
    iget-boolean p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->waiting:Z

    if-eqz p1, :cond_b

    const p1, 0x3f19999a    # 0.6f

    goto :goto_3

    :cond_b
    const p1, 0x3eb33333    # 0.35f

    :goto_3
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$Ctl;->setAlpha(F)V

    .line 984
    :cond_c
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->label:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "\u8f66\u63a7\u6309\u94ae"

    goto :goto_4

    :cond_d
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$Ctl;->label:Ljava/lang/String;

    :goto_4
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$Ctl;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 985
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$Ctl;->invalidate()V

    .line 986
    return-void
.end method

.method tint(I)Landroid/graphics/ColorFilter;
    .locals 2

    .line 989
    iget-boolean v0, p0, Lcom/drivedeck/rear/StaticView$Ctl;->plain:Z

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
