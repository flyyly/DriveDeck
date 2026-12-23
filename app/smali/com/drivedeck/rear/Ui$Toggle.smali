.class final Lcom/drivedeck/rear/Ui$Toggle;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Toggle"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Ui$Toggle$Listener;
    }
.end annotation


# instance fields
.field private final d:F

.field private listener:Lcom/drivedeck/rear/Ui$Toggle$Listener;

.field private on:Z

.field private final paint:Landroid/graphics/Paint;

.field private pos:F

.field private final rect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 180
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 177
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    .line 178
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->rect:Landroid/graphics/RectF;

    .line 180
    iput-boolean p2, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput p2, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    .line 181
    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui$Toggle;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui$Toggle;->setClickable(Z)V

    .line 182
    new-instance p1, Lcom/drivedeck/rear/Ui$Toggle$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/Ui$Toggle$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Ui$Toggle;)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Toggle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    const/high16 p1, 0x42800000    # 64.0f

    iget p2, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Toggle;->setMinimumWidth(I)V

    const/high16 p1, 0x42400000    # 48.0f

    iget p2, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Toggle;->setMinimumHeight(I)V

    .line 184
    return-void
.end method

.method static blend(IIF)I
    .locals 4

    .line 209
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method


# virtual methods
.method isChecked()Z
    .locals 1

    .line 185
    iget-boolean v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    return v0
.end method

.method synthetic lambda$new$0$com-drivedeck-rear-Ui$Toggle(Landroid/view/View;)V
    .locals 1

    .line 182
    iget-boolean p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    invoke-virtual {p0, p1, v0}, Lcom/drivedeck/rear/Ui$Toggle;->setChecked(ZZ)V

    return-void
.end method

.method synthetic lambda$setChecked$1$com-drivedeck-rear-Ui$Toggle(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 191
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Toggle;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 197
    const/high16 v0, 0x42800000    # 64.0f

    iget v1, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x42140000    # 37.0f

    iget v2, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Toggle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Toggle;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    div-float/2addr v4, v3

    .line 198
    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->rect:Landroid/graphics/RectF;

    add-float v6, v0, v1

    add-float v7, v4, v2

    invoke-virtual {v5, v0, v4, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 199
    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    const v6, -0x121217

    iget v7, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    const v8, -0xeaeae9

    invoke-static {v8, v6, v7}, Lcom/drivedeck/rear/Ui$Toggle;->blend(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->rect:Landroid/graphics/RectF;

    div-float/2addr v2, v3

    iget-object v6, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v2, v2, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 200
    iget v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    const v7, -0xd9d9d7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    iget v7, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    sub-float/2addr v6, v7

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->rect:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v2, v2, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 201
    :cond_0
    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    const v6, -0xf4f4f4

    iget v7, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    const v8, -0x91918c

    invoke-static {v8, v6, v7}, Lcom/drivedeck/rear/Ui$Toggle;->blend(IIF)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 202
    const/high16 v5, 0x41600000    # 14.0f

    iget v6, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v6, v5

    const/high16 v5, 0x40800000    # 4.0f

    iget v7, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v7, v5

    add-float/2addr v0, v7

    add-float/2addr v0, v6

    iget v5, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    const/high16 v7, 0x41000000    # 8.0f

    iget v8, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v8, v7

    sub-float/2addr v1, v8

    mul-float/2addr v3, v6

    sub-float/2addr v1, v3

    mul-float/2addr v5, v1

    add-float/2addr v0, v5

    add-float/2addr v4, v2

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v6, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 203
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Toggle;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    const v1, -0x7ff4f4f4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 204
    :cond_1
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    .line 206
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const-class v0, Landroid/widget/Switch;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    iget-boolean v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 207
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 195
    const/high16 v0, 0x42800000    # 64.0f

    iget v1, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0, p1}, Lcom/drivedeck/rear/Ui$Toggle;->resolveSize(II)I

    move-result p1

    const/high16 v0, 0x42400000    # 48.0f

    iget v1, p0, Lcom/drivedeck/rear/Ui$Toggle;->d:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0, p2}, Lcom/drivedeck/rear/Ui$Toggle;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Ui$Toggle;->setMeasuredDimension(II)V

    return-void
.end method

.method setChecked(Z)V
    .locals 1

    .line 187
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/drivedeck/rear/Ui$Toggle;->setChecked(ZZ)V

    return-void
.end method

.method setChecked(ZZ)V
    .locals 3

    .line 189
    iget-boolean v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 190
    :cond_0
    iput-boolean p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    .line 191
    iget p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->pos:F

    iget-boolean v0, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    if-eqz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput v0, v1, p1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/Ui$Toggle$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/Ui$Toggle$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/Ui$Toggle;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 192
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Toggle;->sendAccessibilityEvent(I)V

    .line 193
    if-eqz p2, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->listener:Lcom/drivedeck/rear/Ui$Toggle$Listener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->listener:Lcom/drivedeck/rear/Ui$Toggle$Listener;

    iget-boolean p2, p0, Lcom/drivedeck/rear/Ui$Toggle;->on:Z

    invoke-interface {p1, p0, p2}, Lcom/drivedeck/rear/Ui$Toggle$Listener;->changed(Lcom/drivedeck/rear/Ui$Toggle;Z)V

    .line 194
    :cond_2
    return-void
.end method

.method setListener(Lcom/drivedeck/rear/Ui$Toggle$Listener;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/drivedeck/rear/Ui$Toggle;->listener:Lcom/drivedeck/rear/Ui$Toggle$Listener;

    return-void
.end method
