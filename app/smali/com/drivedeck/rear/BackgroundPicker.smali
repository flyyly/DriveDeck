.class final Lcom/drivedeck/rear/BackgroundPicker;
.super Landroid/view/View;
.source "BackgroundPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/BackgroundPicker$Listener;
    }
.end annotation


# static fields
.field private static final AUTO_CLOSE_MS:I = 0x2710

.field private static final TAG:Ljava/lang/String; = "LynkPicker"


# instance fields
.field private applied:I

.field private final autoClose:Ljava/lang/Runnable;

.field private backlitCarBitmap:Landroid/graphics/Bitmap;

.field private basePosition:F

.field private final borderPaint:Landroid/graphics/Paint;

.field private carBitmap:Landroid/graphics/Bitmap;

.field private final cardPaint:Landroid/graphics/Paint;

.field private final cardPath:Landroid/graphics/Path;

.field private final cardRect:Landroid/graphics/RectF;

.field private closeAnimator:Landroid/animation/ValueAnimator;

.field private final context:Landroid/content/Context;

.field private current:I

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final handler:Landroid/os/Handler;

.field private final imagePaint:Landroid/graphics/Paint;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/SideBackground;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lcom/drivedeck/rear/BackgroundPicker$Listener;

.field private offset:F

.field private open:Z

.field private final previews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private safeBottom:I

.field private safeLeft:I

.field private safeRight:I

.field private safeTop:I

.field private snapAnimator:Landroid/animation/ValueAnimator;

.field private final srcRect:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$fgetautoClose(Lcom/drivedeck/rear/BackgroundPicker;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcom/drivedeck/rear/BackgroundPicker;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetopen(Lcom/drivedeck/rear/BackgroundPicker;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputcloseAnimator(Lcom/drivedeck/rear/BackgroundPicker;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurrent(Lcom/drivedeck/rear/BackgroundPicker;I)V
    .locals 0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputoffset(Lcom/drivedeck/rear/BackgroundPicker;F)V
    .locals 0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsnapAnimator(Lcom/drivedeck/rear/BackgroundPicker;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecyclePreviews(Lcom/drivedeck/rear/BackgroundPicker;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->recyclePreviews()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 54
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->previews:Ljava/util/List;

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->imagePaint:Landroid/graphics/Paint;

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->cardPaint:Landroid/graphics/Paint;

    .line 35
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    .line 36
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    .line 37
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->srcRect:Landroid/graphics/Rect;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->cardRect:Landroid/graphics/RectF;

    .line 39
    new-instance v0, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/BackgroundPicker;)V

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    .line 55
    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->context:Landroid/content/Context;

    .line 56
    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/BackgroundPicker;->setClickable(Z)V

    .line 57
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setVisibility(I)V

    .line 58
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setBackgroundColor(I)V

    .line 59
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->cardPaint:Landroid/graphics/Paint;

    const v0, -0xdad7d3

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    return-void
.end method

.method private applyCurrent()V
    .locals 4

    .line 197
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    iput v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->applied:I

    .line 199
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    iget v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/SideBackground;

    invoke-virtual {v1}, Lcom/drivedeck/rear/SideBackground;->name()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "apply index="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " background="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LynkPicker"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->listener:Lcom/drivedeck/rear/BackgroundPicker$Listener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->listener:Lcom/drivedeck/rear/BackgroundPicker$Listener;

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    iget v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/SideBackground;

    invoke-interface {v0, v1}, Lcom/drivedeck/rear/BackgroundPicker$Listener;->selected(Lcom/drivedeck/rear/SideBackground;)V

    .line 201
    :cond_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->dismiss()V

    .line 202
    return-void

    .line 197
    :cond_2
    :goto_0
    return-void
.end method

.method private cancelAnimators()V
    .locals 2

    .line 145
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 146
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iput-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iput-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    .line 148
    :cond_1
    return-void
.end method

.method private cardHeight()F
    .locals 2

    .line 282
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardWidth()F

    move-result v0

    const/high16 v1, 0x440f0000    # 572.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44620000    # 904.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private cardWidth()F
    .locals 3

    .line 160
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeLeft:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeRight:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 161
    int-to-float v0, v0

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f428f5c    # 0.76f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private centerCrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 4

    .line 299
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    .line 300
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    div-float/2addr v1, p2

    .line 301
    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    div-float p2, v0, p2

    .line 302
    cmpl-float p2, p2, v1

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-lez p2, :cond_0

    .line 303
    mul-float/2addr v1, p1

    .line 304
    sub-float/2addr v0, v1

    div-float/2addr v0, v3

    .line 305
    iget-object p2, p0, Lcom/drivedeck/rear/BackgroundPicker;->srcRect:Landroid/graphics/Rect;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p2, v3, v2, v0, p1}, Landroid/graphics/Rect;->set(IIII)V

    .line 306
    goto :goto_0

    .line 307
    :cond_0
    div-float p2, v0, v1

    .line 308
    sub-float/2addr p1, p2

    div-float/2addr p1, v3

    .line 309
    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->srcRect:Landroid/graphics/Rect;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, v2, v3, v0, p1}, Landroid/graphics/Rect;->set(IIII)V

    .line 311
    :goto_0
    return-void
.end method

.method private centerX()F
    .locals 2

    .line 286
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeLeft:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeRight:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private centerY()F
    .locals 3

    .line 290
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeTop:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeTop:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeBottom:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private clampPosition(F)F
    .locals 4

    .line 165
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 166
    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    const v3, 0x3e6147ae    # 0.22f

    if-gez v2, :cond_0

    sub-float/2addr p1, v1

    mul-float/2addr p1, v3

    add-float/2addr p1, v1

    return p1

    .line 167
    :cond_0
    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    sub-float/2addr p1, v0

    mul-float/2addr p1, v3

    add-float/2addr v0, p1

    return v0

    .line 168
    :cond_1
    return p1
.end method

.method private drawCard(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FFFFFF)V
    .locals 12

    .line 247
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    iget-object v4, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardRect:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, p6, v5

    sub-float v7, p4, v6

    div-float v8, p7, v5

    sub-float v9, p5, v8

    add-float v6, p4, v6

    add-float v8, p5, v8

    invoke-virtual {v4, v7, v9, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 248
    invoke-static/range {p6 .. p7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v6, 0x3dae147b    # 0.085f

    mul-float/2addr v4, v6

    .line 249
    iget-object v6, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 250
    iget-object v6, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    iget-object v7, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardRect:Landroid/graphics/RectF;

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v7, v4, v4, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 251
    const/high16 v4, 0x437f0000    # 255.0f

    mul-float v4, v4, p8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v6, 0xff

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v7, 0x0

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 252
    iget-object v8, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 253
    iget-object v8, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    iget-object v9, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 254
    if-eqz v2, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v8

    if-nez v8, :cond_0

    .line 255
    iget-object v8, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardRect:Landroid/graphics/RectF;

    invoke-direct {p0, p2, v8}, Lcom/drivedeck/rear/BackgroundPicker;->centerCrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 256
    iget-object v8, v0, Lcom/drivedeck/rear/BackgroundPicker;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 257
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 258
    iget-object v9, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 259
    iget-object v9, v0, Lcom/drivedeck/rear/BackgroundPicker;->srcRect:Landroid/graphics/Rect;

    iget-object v10, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardRect:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/drivedeck/rear/BackgroundPicker;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v9, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 260
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 262
    :cond_0
    if-eqz v3, :cond_1

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 263
    const v2, 0x3f51eb85    # 0.82f

    mul-float v2, v2, p6

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v8, v8, p7

    .line 264
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v2, v9

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v8, v9

    invoke-static {v2, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 265
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v2

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v2

    .line 266
    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, p7

    add-float v2, p5, v2

    .line 267
    new-instance v10, Landroid/graphics/RectF;

    div-float/2addr v8, v5

    sub-float v5, p4, v8

    sub-float v9, v2, v9

    add-float v8, p4, v8

    invoke-direct {v10, v5, v9, v8, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 269
    iget-object v2, v0, Lcom/drivedeck/rear/BackgroundPicker;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 270
    const/4 v2, 0x0

    iget-object v4, v0, Lcom/drivedeck/rear/BackgroundPicker;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v2, v10, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 272
    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v3, p9

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float/2addr v2, v3

    const/high16 v3, 0x43660000    # 230.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 273
    if-lez v2, :cond_2

    .line 274
    iget-object v3, v0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/drivedeck/rear/BackgroundPicker;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/drivedeck/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 275
    iget-object v3, v0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 276
    iget-object v2, v0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    const v3, 0x3c1374bc    # 0.009f

    mul-float v3, v3, p6

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 277
    iget-object v2, v0, Lcom/drivedeck/rear/BackgroundPicker;->cardPath:Landroid/graphics/Path;

    iget-object v0, v0, Lcom/drivedeck/rear/BackgroundPicker;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 279
    :cond_2
    return-void
.end method

.method private isCenterCard(FF)Z
    .locals 2

    .line 294
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->centerX()F

    move-result v0

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    .line 295
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->centerY()F

    move-result p1

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardHeight()F

    move-result p2

    div-float/2addr p2, v1

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 294
    :goto_0
    return p1
.end method

.method private recyclePreviews()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->previews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 152
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->previews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 153
    return-void
.end method

.method private snapTo(I)V
    .locals 5

    .line 172
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 174
    iget v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    sub-int v2, p1, v2

    int-to-float v2, v2

    .line 175
    iget v3, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    const/4 v4, 0x2

    new-array v4, v4, [F

    aput v3, v4, v0

    aput v2, v4, v1

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    .line 176
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 177
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 178
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/BackgroundPicker;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 182
    nop

    .line 183
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/BackgroundPicker$2;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/BackgroundPicker$2;-><init>(Lcom/drivedeck/rear/BackgroundPicker;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 193
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 194
    return-void
.end method

.method private spacing()F
    .locals 2

    .line 156
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardWidth()F

    move-result v0

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method dismiss()V
    .locals 3

    .line 119
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    .line 121
    iput-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    .line 122
    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 123
    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 124
    :cond_1
    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 125
    :cond_2
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->getAlpha()F

    move-result v1

    const/4 v2, 0x2

    new-array v2, v2, [F

    aput v1, v2, v0

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput v0, v2, v1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    .line 126
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x8c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 127
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/BackgroundPicker;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 128
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/drivedeck/rear/BackgroundPicker$1;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/BackgroundPicker$1;-><init>(Lcom/drivedeck/rear/BackgroundPicker;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 139
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->closeAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 140
    return-void
.end method

.method dragBy(F)V
    .locals 2

    .line 106
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 108
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result v1

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/BackgroundPicker;->clampPosition(F)F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    .line 109
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 110
    return-void
.end method

.method isOpen()Z
    .locals 1

    .line 142
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    return v0
.end method

.method synthetic lambda$dismiss$0$com-drivedeck-rear-BackgroundPicker(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 127
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$snapTo$1$com-drivedeck-rear-BackgroundPicker(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 179
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    .line 180
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 181
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 347
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 348
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cancelAnimators()V

    .line 349
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->recyclePreviews()V

    .line 350
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 351
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    .line 314
    move-object/from16 v10, p0

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 315
    iget-boolean v0, v10, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    if-eqz v0, :cond_8

    iget-object v0, v10, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 316
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->getWidth()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->getHeight()I

    move-result v1

    .line 317
    if-lez v0, :cond_7

    if-gtz v1, :cond_1

    goto/16 :goto_4

    .line 318
    :cond_1
    nop

    .line 319
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->centerX()F

    move-result v11

    .line 320
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->centerY()F

    move-result v12

    .line 321
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardWidth()F

    move-result v13

    .line 322
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardHeight()F

    move-result v14

    .line 323
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result v15

    .line 324
    iget v0, v10, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float v0, v0

    iget v1, v10, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    add-float v16, v0, v1

    .line 326
    const/high16 v0, 0x33000000

    move-object/from16 v9, p1

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 327
    const/4 v8, 0x2

    move v7, v8

    :goto_0
    const/4 v0, 0x0

    if-ltz v7, :cond_6

    .line 328
    move v6, v0

    :goto_1
    iget-object v0, v10, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_5

    .line 329
    int-to-float v0, v6

    sub-float v0, v0, v16

    .line 330
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x40033333    # 2.05f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    move/from16 v21, v6

    move/from16 v18, v7

    move/from16 v19, v8

    goto/16 :goto_3

    .line 331
    :cond_2
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 332
    if-eq v1, v7, :cond_3

    move/from16 v21, v6

    move/from16 v18, v7

    move/from16 v19, v8

    goto :goto_3

    .line 333
    :cond_3
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v3

    sub-float v1, v2, v1

    .line 334
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    const v4, 0x3f2e147b    # 0.68f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v17, v2, v3

    .line 335
    mul-float v2, v0, v15

    add-float v4, v11, v2

    .line 336
    iget-object v2, v10, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    if-ne v2, v3, :cond_4

    iget-object v2, v10, Lcom/drivedeck/rear/BackgroundPicker;->backlitCarBitmap:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_4
    iget-object v2, v10, Lcom/drivedeck/rear/BackgroundPicker;->carBitmap:Landroid/graphics/Bitmap;

    :goto_2
    move-object v3, v2

    .line 337
    iget-object v2, v10, Lcom/drivedeck/rear/BackgroundPicker;->previews:Ljava/util/List;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    mul-float v18, v13, v1

    mul-float v19, v14, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v12

    move/from16 v21, v6

    move/from16 v6, v18

    move/from16 v18, v7

    move/from16 v7, v19

    move/from16 v19, v8

    move/from16 v8, v17

    move/from16 v9, v20

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/BackgroundPicker;->drawCard(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FFFFFF)V

    .line 328
    :goto_3
    add-int/lit8 v6, v21, 0x1

    move-object/from16 v9, p1

    move/from16 v7, v18

    move/from16 v8, v19

    goto/16 :goto_1

    .line 327
    :cond_5
    move/from16 v18, v7

    move/from16 v19, v8

    add-int/lit8 v7, v18, -0x1

    move-object/from16 v9, p1

    goto/16 :goto_0

    .line 341
    :cond_6
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 342
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v5, v10, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    iget-object v6, v10, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    .line 343
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    iget v7, v10, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/drivedeck/rear/SideBackground;

    invoke-virtual {v0}, Lcom/drivedeck/rear/SideBackground;->name()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "layout card="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "x"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " center="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " current="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 341
    const-string v1, "LynkPicker"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    return-void

    .line 317
    :cond_7
    :goto_4
    return-void

    .line 315
    :cond_8
    :goto_5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 205
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 206
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 207
    const-string v2, " y="

    const-string v3, "LynkPicker"

    const/4 v4, 0x1

    if-nez v0, :cond_2

    .line 208
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "touch down x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iput-boolean v4, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    .line 210
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->downX:F

    .line 211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->downY:F

    .line 212
    iget p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float p1, p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->basePosition:F

    .line 213
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 214
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->snapAnimator:Landroid/animation/ValueAnimator;

    .line 215
    :cond_1
    return v4

    .line 217
    :cond_2
    const/4 v5, 0x2

    if-ne v0, v5, :cond_4

    .line 218
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    if-nez v0, :cond_3

    return v4

    .line 219
    :cond_3
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->basePosition:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->downX:F

    sub-float/2addr p1, v1

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result v1

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/BackgroundPicker;->clampPosition(F)F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    .line 220
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 221
    return v4

    .line 223
    :cond_4
    if-eq v0, v4, :cond_6

    const/4 v5, 0x3

    if-ne v0, v5, :cond_5

    goto :goto_0

    .line 243
    :cond_5
    return v4

    .line 224
    :cond_6
    :goto_0
    iget-boolean v5, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    if-nez v5, :cond_7

    return v4

    .line 225
    :cond_7
    iput-boolean v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    .line 226
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v5, p0, Lcom/drivedeck/rear/BackgroundPicker;->downX:F

    sub-float/2addr v1, v5

    .line 227
    if-ne v0, v4, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 228
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-direct {p0, v7, v8}, Lcom/drivedeck/rear/BackgroundPicker;->isCenterCard(FF)Z

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "touch up x="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " center="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 227
    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    :cond_8
    if-ne v0, v4, :cond_c

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result v1

    const v5, 0x3d75c28f    # 0.06f

    mul-float/2addr v1, v5

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_c

    .line 230
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 231
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->centerX()F

    move-result v1

    .line 232
    invoke-direct {p0, v0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->isCenterCard(FF)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 233
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tap current x="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->applyCurrent()V

    goto :goto_1

    .line 235
    :cond_9
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result p1

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr p1, v2

    sub-float p1, v1, p1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_a

    iget p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float p1, p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr p1, v4

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->snapTo(I)V

    goto :goto_1

    .line 236
    :cond_a
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result p1

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    cmpl-float p1, v0, v1

    if-lez p1, :cond_b

    iget p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float p1, p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr p1, v4

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->snapTo(I)V

    goto :goto_1

    .line 237
    :cond_b
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->dismiss()V

    .line 238
    :goto_1
    goto :goto_2

    .line 239
    :cond_c
    iget p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float p1, p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->snapTo(I)V

    .line 241
    :goto_2
    return v4
.end method

.method open(Lcom/drivedeck/rear/SideBackground;)V
    .locals 6

    .line 77
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cancelAnimators()V

    .line 78
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 79
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->recyclePreviews()V

    .line 80
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 81
    invoke-static {}, Lcom/drivedeck/rear/SideBackground;->values()[Lcom/drivedeck/rear/SideBackground;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 82
    iget-object v5, p0, Lcom/drivedeck/rear/BackgroundPicker;->context:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/drivedeck/rear/SideBackground;->available(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 85
    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    .line 86
    iget p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->applied:I

    .line 87
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    .line 88
    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardWidth()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->cardHeight()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "opened items="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " current="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " card="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 87
    const-string v0, "LynkPicker"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/drivedeck/rear/SideBackground;

    iget-object v3, p0, Lcom/drivedeck/rear/BackgroundPicker;->previews:Ljava/util/List;

    iget-object v4, p0, Lcom/drivedeck/rear/BackgroundPicker;->context:Landroid/content/Context;

    invoke-virtual {v0, v4, v1}, Lcom/drivedeck/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 90
    :cond_3
    const/4 p1, 0x0

    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->offset:F

    .line 91
    iput-boolean v1, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    .line 92
    iput-boolean v2, p0, Lcom/drivedeck/rear/BackgroundPicker;->dragging:Z

    .line 93
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setAlpha(F)V

    .line 94
    const p1, 0x3f70a3d7    # 0.94f

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setScaleX(F)V

    .line 95
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->setScaleY(F)V

    .line 96
    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/BackgroundPicker;->setVisibility(I)V

    .line 97
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->bringToFront()V

    .line 98
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xaa

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 99
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 100
    iget-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->autoClose:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 101
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->requestLayout()V

    .line 102
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 103
    return-void
.end method

.method releaseExternal(F)V
    .locals 2

    .line 113
    iget-boolean v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    iget v0, p0, Lcom/drivedeck/rear/BackgroundPicker;->current:I

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/drivedeck/rear/BackgroundPicker;->spacing()F

    move-result v1

    div-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/BackgroundPicker;->clampPosition(F)F

    move-result p1

    .line 115
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->snapTo(I)V

    .line 116
    return-void
.end method

.method setCar(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->carBitmap:Landroid/graphics/Bitmap;

    .line 67
    iput-object p2, p0, Lcom/drivedeck/rear/BackgroundPicker;->backlitCarBitmap:Landroid/graphics/Bitmap;

    .line 68
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 69
    return-void
.end method

.method setListener(Lcom/drivedeck/rear/BackgroundPicker$Listener;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->listener:Lcom/drivedeck/rear/BackgroundPicker$Listener;

    return-void
.end method

.method setSafeInsets(IIII)V
    .locals 0

    .line 72
    iput p1, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeLeft:I

    iput p2, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeTop:I

    iput p3, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeRight:I

    iput p4, p0, Lcom/drivedeck/rear/BackgroundPicker;->safeBottom:I

    .line 73
    invoke-virtual {p0}, Lcom/drivedeck/rear/BackgroundPicker;->invalidate()V

    .line 74
    return-void
.end method
