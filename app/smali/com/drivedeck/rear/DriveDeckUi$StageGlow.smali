.class final Lcom/drivedeck/rear/DriveDeckUi$StageGlow;
.super Landroid/graphics/drawable/Drawable;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StageGlow"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 706
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 707
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lcom/drivedeck/rear/DriveDeckUi$1;)V
    .locals 0

    .line 706
    invoke-direct {p0}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 709
    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_1

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto :goto_0

    .line 710
    :cond_0
    const v3, -0xf4dada

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 711
    iget-object v4, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    const v7, 0x3f2b851f    # 0.67f

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    const v8, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v8, v1

    const v1, -0xdd98b9

    const v9, -0xe8bec7

    const v10, -0xc0649c

    filled-new-array {v10, v1, v9, v3}, [I

    move-result-object v9

    const/4 v1, 0x4

    new-array v10, v1, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 712
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 713
    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    add-float v5, v1, v2

    .line 714
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v2

    const v2, 0x66164136

    const v4, -0xf7e6e4

    filled-new-array {v2, v4}, [I

    move-result-object v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 715
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v6, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v0

    iget-object v8, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 716
    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 717
    return-void

    .line 709
    :cond_1
    :goto_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f28f5c3    # 0.66f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 720
    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 718
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 719
    return-void
.end method
