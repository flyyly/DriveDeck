.class final Lcom/drivedeck/rear/MirrorFrame$BoxView;
.super Landroid/view/View;
.source "MirrorFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/MirrorFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BoxView"
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private final grip:Landroid/graphics/Paint;

.field private resizing:Z

.field private startH:I

.field private startW:I

.field private startX:I

.field private startY:I

.field private final stroke:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/drivedeck/rear/MirrorFrame;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/MirrorFrame;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    .line 139
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    .line 136
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    .line 140
    iget-object p2, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 141
    iget-object p2, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40e00000    # 7.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 142
    iget-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    const p2, -0xff3760

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 144
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 147
    invoke-virtual {p0}, Lcom/drivedeck/rear/MirrorFrame$BoxView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/MirrorFrame$BoxView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v8

    .line 148
    sub-float v9, v4, v8

    sub-float v10, v5, v8

    iget-object v11, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->stroke:Landroid/graphics/Paint;

    move-object v6, p1

    move v7, v8

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 150
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v0, v0

    sub-float v2, v4, v0

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v0, v0

    sub-float v3, v5, v0

    iget-object v6, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 151
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetediting(Lcom/drivedeck/rear/MirrorFrame;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    const/16 v1, 0x8c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 154
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v4, v0

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v7, 0x40400000    # 3.0f

    div-float v5, v0, v7

    iget-object v6, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 155
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v7

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 156
    iget-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->grip:Landroid/graphics/Paint;

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 157
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 160
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 183
    :pswitch_0
    return v2

    .line 171
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->downX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->downY:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 172
    iget-boolean v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->resizing:Z

    if-eqz v3, :cond_0

    .line 173
    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v3}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetminSize(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v3

    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v4}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetscreenW(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v4

    iget v5, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startX:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startW:I

    add-int/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 174
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetminSize(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v1

    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v3}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetscreenH(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v3

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startY:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startH:I

    add-int/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_0

    .line 176
    :cond_0
    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v3}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v4}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetscreenW(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v4

    iget-object v5, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v5}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startX:I

    add-int/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 177
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v3}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetscreenH(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v3

    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v4}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startY:I

    add-int/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 179
    :goto_0
    iget-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {p1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetwm(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetbox(Lcom/drivedeck/rear/MirrorFrame;)Lcom/drivedeck/rear/MirrorFrame$BoxView;

    move-result-object v0

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-object p1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {p1}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$mreport(Lcom/drivedeck/rear/MirrorFrame;)V

    .line 181
    return v2

    .line 162
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->downX:F

    .line 163
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->downY:F

    .line 164
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startX:I

    .line 165
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startY:I

    .line 166
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startW:I

    .line 167
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v0}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v0, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->startH:I

    .line 168
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/MirrorFrame$BoxView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v4}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/MirrorFrame$BoxView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->this$0:Lcom/drivedeck/rear/MirrorFrame;

    invoke-static {v3}, Lcom/drivedeck/rear/MirrorFrame;->-$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v5

    sub-float/2addr v0, v3

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p0, Lcom/drivedeck/rear/MirrorFrame$BoxView;->resizing:Z

    .line 169
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
