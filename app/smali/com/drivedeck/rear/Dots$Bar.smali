.class final Lcom/drivedeck/rear/Dots$Bar;
.super Landroid/view/View;
.source "Dots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Dots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Bar"
.end annotation


# instance fields
.field private color:I

.field private level:I

.field private final n:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 193
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 190
    const p1, -0x121217

    iput p1, p0, Lcom/drivedeck/rear/Dots$Bar;->color:I

    .line 191
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/Dots$Bar;->p:Landroid/graphics/Paint;

    .line 193
    iput p2, p0, Lcom/drivedeck/rear/Dots$Bar;->n:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 199
    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Bar;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Bar;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 200
    iget v2, p0, Lcom/drivedeck/rear/Dots$Bar;->n:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/drivedeck/rear/Dots$Bar;->n:I

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v0

    div-float v4, v1, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 201
    :goto_0
    if-ne v2, v3, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    sub-float v4, v1, v0

    add-int/lit8 v5, v2, -0x1

    int-to-float v5, v5

    div-float/2addr v4, v5

    :goto_1
    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v4

    :goto_2
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 202
    iget v5, p0, Lcom/drivedeck/rear/Dots$Bar;->level:I

    mul-int/2addr v5, v2

    int-to-float v5, v5

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 203
    iget v6, p0, Lcom/drivedeck/rear/Dots$Bar;->level:I

    if-lez v6, :cond_3

    if-nez v5, :cond_3

    goto :goto_3

    .line 204
    :cond_3
    move v3, v5

    :goto_3
    const/4 v5, 0x0

    move v11, v5

    :goto_4
    if-ge v11, v2, :cond_5

    int-to-float v5, v11

    mul-float v6, v5, v4

    sub-float v5, v0, v1

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v5, v7

    if-ge v11, v3, :cond_4

    iget v5, p0, Lcom/drivedeck/rear/Dots$Bar;->color:I

    goto :goto_5

    :cond_4
    const v5, 0x1affffff

    :goto_5
    move v9, v5

    iget-object v10, p0, Lcom/drivedeck/rear/Dots$Bar;->p:Landroid/graphics/Paint;

    move-object v5, p1

    move v8, v1

    invoke-static/range {v5 .. v10}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 205
    :cond_5
    return-void
.end method

.method set(II)V
    .locals 1

    .line 195
    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/Dots$Bar;->level:I

    iput p2, p0, Lcom/drivedeck/rear/Dots$Bar;->color:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Bar;->invalidate()V

    return-void
.end method
