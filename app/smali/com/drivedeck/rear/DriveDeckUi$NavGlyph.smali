.class final Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;
.super Landroid/view/View;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NavGlyph"
.end annotation


# instance fields
.field private final gear:Z

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 239
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 238
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    .line 239
    iput-boolean p2, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->gear:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 241
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 242
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, -0x971e3b

    goto :goto_0

    :cond_0
    const v1, -0x5a493f

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const v1, 0x3fd9999a    # 1.7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 243
    iget-boolean v0, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->gear:Z

    const/high16 v1, 0x41400000    # 12.0f

    if-eqz v0, :cond_5

    .line 244
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 245
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x20

    if-ge v2, v3, :cond_4

    int-to-double v3, v2

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4030000000000000L    # 16.0

    div-double/2addr v3, v5

    rem-int/lit8 v5, v2, 0x4

    if-eqz v5, :cond_2

    const/4 v6, 0x3

    if-ne v5, v6, :cond_1

    goto :goto_2

    :cond_1
    const/high16 v5, 0x40f00000    # 7.5f

    goto :goto_3

    :cond_2
    :goto_2
    const/high16 v5, 0x41180000    # 9.5f

    :goto_3
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v5

    add-float/2addr v6, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v1

    if-nez v2, :cond_3

    invoke-virtual {v0, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_4

    :cond_3
    invoke-virtual {v0, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 246
    :cond_4
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x404ccccd    # 3.2f

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 247
    move-object v8, p1

    goto :goto_5

    .line 248
    :cond_5
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const v3, 0x40accccd    # 5.4f

    const v4, 0x40d9999a    # 6.8f

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x40c00000    # 6.0f

    const/high16 v5, 0x41000000    # 8.0f

    const v6, 0x40a66666    # 5.2f

    invoke-virtual {v0, v3, v6, v5, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v0, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    const v3, 0x4194cccd    # 18.6f

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v0, v5, v6, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 249
    const/high16 v6, 0x41400000    # 12.0f

    iget-object v7, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x41a80000    # 21.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v8, v2

    const/high16 v12, 0x41700000    # 15.0f

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x41700000    # 15.0f

    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x41800000    # 16.0f

    const/high16 v11, 0x41900000    # 18.0f

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v12, 0x41a00000    # 20.0f

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x40a00000    # 5.0f

    const/high16 v10, 0x41900000    # 18.0f

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x41980000    # 19.0f

    const/high16 v11, 0x41980000    # 19.0f

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 251
    :goto_5
    invoke-virtual {v8}, Landroid/graphics/Canvas;->restore()V

    .line 252
    return-void
.end method
