.class Lcom/drivedeck/rear/StaticView$1;
.super Landroid/widget/LinearLayout;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/StaticView;-><init>(Landroid/app/Activity;Lcom/drivedeck/rear/Panel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dragged:Z

.field neighbor:Landroid/graphics/Bitmap;

.field neighborPage:I

.field offset:F

.field settling:Landroid/animation/ValueAnimator;

.field startTime:J

.field startX:F

.field startY:F

.field final synthetic this$0:Lcom/drivedeck/rear/StaticView;


# direct methods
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

    .line 154
    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 160
    const/4 p1, -0x1

    iput p1, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    .line 154
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 232
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 233
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 234
    iget v0, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 235
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 236
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    iget-object v3, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v3}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v3

    if-le v2, v3, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v2

    neg-int v2, v2

    :goto_0
    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 237
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 238
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14

    .line 163
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 164
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 165
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-nez v0, :cond_1

    .line 166
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iput v5, p0, Lcom/drivedeck/rear/StaticView$1;->startX:F

    .line 167
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iput v5, p0, Lcom/drivedeck/rear/StaticView$1;->startY:F

    .line 168
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/drivedeck/rear/StaticView$1;->startTime:J

    .line 169
    iput-boolean v3, p0, Lcom/drivedeck/rear/StaticView$1;->dragged:Z

    .line 170
    iput-object v2, p0, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    .line 171
    iput v4, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    .line 173
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iget v6, p0, Lcom/drivedeck/rear/StaticView$1;->startX:F

    sub-float/2addr v5, v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget v7, p0, Lcom/drivedeck/rear/StaticView$1;->startY:F

    sub-float/2addr v6, v7

    .line 174
    iget-boolean v7, p0, Lcom/drivedeck/rear/StaticView$1;->dragged:Z

    const/4 v8, 0x3

    const/4 v9, 0x2

    if-nez v7, :cond_4

    if-eq v0, v9, :cond_2

    const/4 v7, 0x5

    if-ne v0, v7, :cond_4

    .line 175
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v7

    if-gt v7, v1, :cond_3

    float-to-double v10, v5

    float-to-double v12, v6

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v7

    int-to-float v7, v7

    const v12, 0x3cb43958    # 0.022f

    mul-float/2addr v7, v12

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    float-to-double v12, v7

    cmpl-double v7, v10, v12

    if-lez v7, :cond_4

    .line 176
    :cond_3
    iput-boolean v1, p0, Lcom/drivedeck/rear/StaticView$1;->dragged:Z

    .line 177
    iget-object v7, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v7}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mcancelControlConfirmation(Lcom/drivedeck/rear/StaticView;)V

    .line 178
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v7

    .line 179
    invoke-virtual {v7, v8}, Landroid/view/MotionEvent;->setAction(I)V

    .line 180
    invoke-super {p0, v7}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 181
    invoke-virtual {v7}, Landroid/view/MotionEvent;->recycle()V

    .line 183
    :cond_4
    iget-boolean v7, p0, Lcom/drivedeck/rear/StaticView$1;->dragged:Z

    if-nez v7, :cond_5

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 184
    :cond_5
    if-ne v0, v9, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v7

    if-ne v7, v1, :cond_9

    iget-object v7, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v7}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mpageCount(Lcom/drivedeck/rear/StaticView;)I

    move-result v7

    if-le v7, v1, :cond_9

    .line 185
    iget-object v7, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v7}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v7

    const/4 v9, 0x0

    cmpg-float v9, v5, v9

    if-gez v9, :cond_6

    move v9, v1

    goto :goto_0

    :cond_6
    move v9, v4

    :goto_0
    add-int/2addr v7, v9

    .line 186
    if-ltz v7, :cond_8

    iget-object v9, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v9}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mpageCount(Lcom/drivedeck/rear/StaticView;)I

    move-result v9

    if-ge v7, v9, :cond_8

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3f333333    # 0.7f

    mul-float/2addr v10, v11

    cmpl-float v9, v9, v10

    if-lez v9, :cond_8

    .line 187
    iget v2, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    if-eq v7, v2, :cond_7

    .line 188
    iget-object v2, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getHeight()I

    move-result v9

    invoke-static {v2, v7, v4, v9}, Lcom/drivedeck/rear/StaticView;->-$$Nest$mdrawDockPage(Lcom/drivedeck/rear/StaticView;III)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    .line 189
    iput v7, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    .line 191
    :cond_7
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    goto :goto_1

    .line 193
    :cond_8
    iput-object v2, p0, Lcom/drivedeck/rear/StaticView$1;->neighbor:Landroid/graphics/Bitmap;

    .line 194
    iput v4, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    .line 195
    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v5

    iput v2, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    .line 197
    :goto_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->invalidate()V

    .line 199
    :cond_9
    if-eq v0, v1, :cond_a

    if-ne v0, v8, :cond_e

    .line 200
    :cond_a
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/drivedeck/rear/StaticView$1;->startTime:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x1

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    long-to-float p1, v7

    div-float/2addr v2, p1

    .line 201
    if-ne v0, v1, :cond_c

    iget p1, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    if-ltz p1, :cond_c

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_c

    .line 202
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v4

    cmpl-float p1, p1, v0

    if-gtz p1, :cond_b

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v4, 0x3d851eb8    # 0.065f

    mul-float/2addr v0, v4

    cmpl-float p1, p1, v0

    if-lez p1, :cond_c

    const p1, 0x3f266666    # 0.65f

    cmpl-float p1, v2, p1

    if-lez p1, :cond_c

    :cond_b
    move v3, v1

    goto :goto_2

    :cond_c
    nop

    .line 203
    :goto_2
    if-eqz v3, :cond_d

    iget p1, p0, Lcom/drivedeck/rear/StaticView$1;->neighborPage:I

    goto :goto_3

    :cond_d
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {p1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result p1

    :goto_3
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/StaticView$1;->settle(I)V

    .line 205
    :cond_e
    return v1
.end method

.method synthetic lambda$settle$0$com-drivedeck-rear-StaticView$1(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 215
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    .line 216
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->invalidate()V

    .line 217
    return-void
.end method

.method settle(I)V
    .locals 4

    .line 209
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v0}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v0

    if-le p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v0

    neg-int v0, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->getWidth()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    .line 210
    :goto_1
    iget v2, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    iget-object v2, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v2}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v2

    if-ne p1, v2, :cond_2

    iput v1, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    invoke-virtual {p0}, Lcom/drivedeck/rear/StaticView$1;->invalidate()V

    return-void

    .line 211
    :cond_2
    iget v1, p0, Lcom/drivedeck/rear/StaticView$1;->offset:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v1, 0x1

    aput v0, v2, v1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    .line 212
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$1;->this$0:Lcom/drivedeck/rear/StaticView;

    invoke-static {v1}, Lcom/drivedeck/rear/StaticView;->-$$Nest$fgetdockPage(Lcom/drivedeck/rear/StaticView;)I

    move-result v1

    if-ne p1, v1, :cond_3

    const-wide/16 v1, 0xbe

    goto :goto_2

    :cond_3
    const-wide/16 v1, 0xfa

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 213
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 214
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/StaticView$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/StaticView$1$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/StaticView$1;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 218
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/StaticView$1$1;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/StaticView$1$1;-><init>(Lcom/drivedeck/rear/StaticView$1;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 228
    iget-object p1, p0, Lcom/drivedeck/rear/StaticView$1;->settling:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 229
    return-void
.end method
