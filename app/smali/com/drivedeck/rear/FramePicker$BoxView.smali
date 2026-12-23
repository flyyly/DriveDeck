.class final Lcom/drivedeck/rear/FramePicker$BoxView;
.super Landroid/view/View;
.source "FramePicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/FramePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BoxView"
.end annotation


# instance fields
.field private band:I

.field private downX:F

.field private downY:F

.field private final paint:Landroid/graphics/Paint;

.field private resizing:Z

.field private spread:F

.field private startCutH:F

.field private startCutY:F

.field private startW:F

.field private startX:F

.field private startY:F

.field final synthetic this$0:Lcom/drivedeck/rear/FramePicker;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/FramePicker;Landroid/content/Context;)V
    .locals 0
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

    .line 219
    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 212
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    .line 219
    return-void
.end method

.method private hold(Landroid/view/MotionEvent;I)V
    .locals 1

    .line 281
    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 282
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downX:F

    .line 283
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    .line 284
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetx(Lcom/drivedeck/rear/FramePicker;)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startX:F

    .line 285
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgety(Lcom/drivedeck/rear/FramePicker;)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startY:F

    .line 286
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startW:F

    .line 287
    const/4 p1, 0x0

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->spread:F

    .line 288
    return-void
.end method

.method private spread(Landroid/view/MotionEvent;)F
    .locals 7

    .line 339
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I

    move-result v0

    int-to-double v0, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    sub-float/2addr v3, v5

    float-to-double v5, v3

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v2, p1

    float-to-double v2, v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    .line 222
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v10, v1, v2

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcamera(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    mul-float v11, v1, v2

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    add-float v20, v11, v1

    .line 223
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mtall(Lcom/drivedeck/rear/FramePicker;)F

    move-result v21

    .line 224
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetx(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    sub-float/2addr v1, v11

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgety(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    invoke-virtual {v9, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 225
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 226
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x74000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcorner(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    mul-float v22, v1, v2

    .line 229
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 230
    const/4 v14, 0x0

    sget-object v19, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v13, 0x0

    move-object v12, v1

    move/from16 v15, v20

    move/from16 v16, v21

    move/from16 v17, v22

    move/from16 v18, v22

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 231
    const/4 v4, 0x0

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v3, 0x0

    move-object v2, v8

    move/from16 v5, v20

    move/from16 v6, v21

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 232
    sget-object v2, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {v8, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 233
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v8, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 234
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 235
    invoke-virtual {v9, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 236
    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v4, v11

    move/from16 v5, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 237
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 238
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const v2, -0x33000001    # -1.3421772E8f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 240
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 241
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    sub-float v1, v11, v1

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v2, v4

    iget-object v4, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const-string v5, "\u955c\u5934\u533a"

    invoke-virtual {v9, v5, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 242
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v12, -0x1

    const/high16 v13, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    .line 243
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->left:F

    mul-float v2, v2, v20

    iget-object v4, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v4}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->top:F

    mul-float v4, v4, v20

    iget-object v5, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/RectF;->right:F

    mul-float v5, v5, v20

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v6}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    mul-float v6, v6, v20

    invoke-direct {v1, v2, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 244
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x78000000

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v13

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v13

    iget-object v5, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v4}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetclockText(Lcom/drivedeck/rear/FramePicker;)F

    move-result v4

    mul-float v4, v4, v20

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 248
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 249
    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 250
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v4, "HH:mm"

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v2, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 251
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v5, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->descent()F

    move-result v6

    add-float/2addr v5, v6

    div-float/2addr v5, v13

    sub-float/2addr v1, v5

    iget-object v5, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    .line 250
    invoke-virtual {v9, v2, v4, v1, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 252
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 253
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 255
    :cond_0
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetlocked(Lcom/drivedeck/rear/FramePicker;)Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, -0x66000001

    goto :goto_0

    :cond_1
    move v2, v12

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 257
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 258
    div-float v14, v10, v13

    sub-float v4, v20, v14

    sub-float v5, v21, v14

    iget-object v8, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v14

    move v3, v14

    move/from16 v6, v22

    move/from16 v7, v22

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 259
    const/4 v3, 0x0

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move v2, v11

    move v4, v11

    move/from16 v5, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 260
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    .line 261
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgety(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    sub-float v7, v1, v2

    .line 262
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 263
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const v2, -0x6629bac3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 264
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    add-float v5, v7, v1

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v7

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 265
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    sub-float v3, v7, v14

    add-float v5, v7, v14

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 267
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    add-float/2addr v1, v7

    sub-float v3, v1, v14

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    add-float/2addr v1, v7

    add-float v5, v1, v14

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 268
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 269
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    iget-object v2, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    add-float v11, v11, v20

    div-float/2addr v11, v13

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    div-float/2addr v1, v13

    add-float/2addr v7, v1

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v1, v2

    add-float/2addr v7, v1

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const-string v2, "\u8fd9\u6bb5\u4e0d\u663e\u793a\uff0c\u62d6\u4e0a\u4e0b\u8fb9\u8c03\u6574"

    invoke-virtual {v9, v2, v11, v7, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 270
    :cond_2
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 272
    :cond_3
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetlocked(Lcom/drivedeck/rear/FramePicker;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    .line 274
    :cond_4
    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    const v2, 0x4019999a    # 2.4f

    mul-float/2addr v2, v10

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 275
    const/high16 v1, 0x40600000    # 3.5f

    mul-float/2addr v10, v1

    const v1, 0x3e947ae1    # 0.29f

    mul-float v22, v22, v1

    add-float v10, v10, v22

    iget-object v1, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f19999a    # 0.6f

    mul-float v7, v1, v2

    .line 276
    sub-float v8, v20, v10

    sub-float v2, v8, v7

    sub-float v10, v21, v10

    iget-object v6, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v10

    move v4, v8

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 277
    sub-float v2, v10, v7

    iget-object v5, v0, Lcom/drivedeck/rear/FramePicker$BoxView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v8

    move v3, v8

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 278
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 291
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetlocked(Lcom/drivedeck/rear/FramePicker;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcallback(Lcom/drivedeck/rear/FramePicker;)Lcom/drivedeck/rear/FramePicker$Callback;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/drivedeck/rear/FramePicker$Callback;->touch(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 293
    return v1

    .line 295
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 314
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/FramePicker$BoxView;->hold(Landroid/view/MotionEvent;I)V

    goto/16 :goto_4

    .line 306
    :pswitch_2
    invoke-direct {p0, p1, v2}, Lcom/drivedeck/rear/FramePicker$BoxView;->hold(Landroid/view/MotionEvent;I)V

    .line 307
    iput-boolean v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->resizing:Z

    .line 308
    iput v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    .line 309
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->spread(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->spread:F

    .line 310
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    add-float/2addr v0, v2

    div-float/2addr v0, v5

    iput v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downX:F

    .line 311
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v0, p1

    div-float/2addr v0, v5

    iput v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    .line 312
    goto/16 :goto_4

    .line 317
    :pswitch_3
    iget v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->spread:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-le v0, v1, :cond_1

    .line 318
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startW:F

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->spread(Landroid/view/MotionEvent;)F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->spread:F

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$msize(Lcom/drivedeck/rear/FramePicker;F)F

    move-result v0

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startW:F

    div-float v2, v0, v2

    .line 319
    iget-object v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    add-float/2addr v4, v7

    div-float/2addr v4, v5

    iget v7, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downX:F

    iget v8, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startX:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v2

    sub-float/2addr v4, v7

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v6, p1

    div-float/2addr v6, v5

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startY:F

    sub-float/2addr p1, v5

    mul-float/2addr p1, v2

    sub-float/2addr v6, p1

    invoke-static {v3, v4, v6, v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mplace(Lcom/drivedeck/rear/FramePicker;FFF)V

    .line 320
    goto/16 :goto_1

    .line 321
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downX:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    sub-float/2addr p1, v2

    .line 322
    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    if-lez v2, :cond_4

    .line 323
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v0, v2

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutY:F

    iget v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutH:F

    add-float/2addr v2, v6

    .line 324
    iget v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    if-ne v6, v1, :cond_2

    iget-object v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    sub-float v0, v2, v0

    iget v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutY:F

    add-float/2addr v6, p1

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v3, p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fputcutY(Lcom/drivedeck/rear/FramePicker;F)V

    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-static {p1, v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fputcutH(Lcom/drivedeck/rear/FramePicker;F)V

    goto :goto_0

    .line 325
    :cond_2
    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutH:F

    add-float/2addr v3, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v2, p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fputcutH(Lcom/drivedeck/rear/FramePicker;F)V

    goto :goto_0

    .line 326
    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutY:F

    add-float/2addr v2, p1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v0, p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fputcutY(Lcom/drivedeck/rear/FramePicker;F)V

    .line 327
    :goto_0
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    iget-object v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v2, v2, Lcom/drivedeck/rear/FramePicker;->screenH:I

    int-to-float v2, v2

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v3, v3, Lcom/drivedeck/rear/FramePicker;->screenH:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v4}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fputcutH(Lcom/drivedeck/rear/FramePicker;F)V

    .line 328
    goto :goto_1

    .line 329
    :cond_4
    iget-boolean v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->resizing:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startX:F

    iget v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startY:F

    iget-object v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v6, v6, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float v6, v6

    iget v7, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startX:F

    sub-float/2addr v6, v7

    iget v7, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startW:F

    iget-object v8, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v8}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetratio(Lcom/drivedeck/rear/FramePicker;)F

    move-result v8

    div-float/2addr p1, v8

    add-float/2addr v0, p1

    div-float/2addr v0, v5

    add-float/2addr v7, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, v3, v4, p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mplace(Lcom/drivedeck/rear/FramePicker;FFF)V

    goto :goto_1

    .line 330
    :cond_5
    iget-object v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    iget v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startX:F

    add-float/2addr v3, v0

    iget v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startY:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startW:F

    invoke-static {v2, v3, v0, p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mplace(Lcom/drivedeck/rear/FramePicker;FFF)V

    .line 332
    :goto_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/FramePicker$BoxView;->invalidate()V

    .line 333
    goto/16 :goto_4

    .line 297
    :pswitch_4
    invoke-direct {p0, p1, v2}, Lcom/drivedeck/rear/FramePicker$BoxView;->hold(Landroid/view/MotionEvent;I)V

    .line 298
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutY:F

    .line 299
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->startCutH:F

    .line 300
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v5

    iget v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v2}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    sub-float/2addr v2, v5

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 301
    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    cmpl-float v4, v5, v4

    if-lez v4, :cond_6

    iget v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    sub-float/2addr v5, p1

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    iget v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    iget-object v7, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v7}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v7

    add-float/2addr v5, v7

    add-float/2addr v5, p1

    cmpg-float v4, v4, v5

    if-gez v4, :cond_6

    move v4, v1

    goto :goto_2

    :cond_6
    move v4, v6

    .line 302
    :goto_2
    if-nez v4, :cond_7

    move v3, v6

    goto :goto_3

    :cond_7
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    const/high16 v7, 0x40400000    # 3.0f

    div-float/2addr v5, v7

    invoke-static {p1, v5}, Ljava/lang/Math;->min(FF)F

    move-result p1

    cmpl-float p1, v4, p1

    if-lez p1, :cond_8

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v4}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v4

    cmpl-float p1, p1, v4

    if-lez p1, :cond_8

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v4, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v4}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F

    move-result v4

    iget-object v5, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v5}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F

    move-result v5

    add-float/2addr v4, v5

    cmpg-float p1, p1, v4

    if-gez p1, :cond_8

    const/4 v3, 0x3

    goto :goto_3

    :cond_8
    cmpg-float p1, v0, v2

    if-gez p1, :cond_9

    move v3, v1

    :cond_9
    :goto_3
    iput v3, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    .line 303
    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->band:I

    if-nez p1, :cond_a

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downX:F

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetx(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_a

    iget p1, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->downY:F

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgety(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mtall(Lcom/drivedeck/rear/FramePicker;)F

    move-result v0

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_a

    move v6, v1

    :cond_a
    iput-boolean v6, p0, Lcom/drivedeck/rear/FramePicker$BoxView;->resizing:Z

    .line 304
    nop

    .line 336
    :cond_b
    :goto_4
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
