.class final Lcom/drivedeck/rear/DriveDeckUi$SideScene;
.super Landroid/graphics/drawable/Drawable;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SideScene"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 791
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 790
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    .line 791
    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 23

    .line 793
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpg-float v5, v2, v4

    if-lez v5, :cond_3

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_0

    goto/16 :goto_0

    .line 794
    :cond_0
    const v4, 0x3f2b851f    # 0.67f

    mul-float/2addr v4, v2

    iget-object v5, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 795
    iget v5, v1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v6

    add-float v9, v5, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    const v5, 0x3e828f5c    # 0.255f

    mul-float/2addr v3, v5

    add-float v14, v2, v3

    iget-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v4

    add-float/2addr v2, v14

    .line 796
    new-instance v3, Landroid/graphics/BitmapShader;

    iget-object v5, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v5, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 797
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v5, v4, v4}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v5, v9, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {v3, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 799
    iget-object v4, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 801
    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    cmpl-float v3, v14, v3

    const v4, 0x71116

    if-lez v3, :cond_1

    iget-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v12, v5

    const v5, -0x11f6e4e4

    filled-new-array {v5, v4}, [I

    move-result-object v15

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-float v11, v3

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v12, v3

    iget v3, v1, Landroid/graphics/Rect;->right:I

    int-to-float v13, v3

    iget-object v15, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    move-object v10, v6

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 802
    :cond_1
    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    cmpg-float v3, v2, v3

    if-gez v3, :cond_2

    iget-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget v5, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    const v6, -0x8f7e6e5

    const v7, -0xf8efea

    filled-new-array {v4, v6, v7}, [I

    move-result-object v20

    const/4 v4, 0x3

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    move/from16 v17, v2

    move-object/from16 v21, v4

    move/from16 v19, v5

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v4, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    iget-object v5, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    move/from16 v16, v2

    move/from16 v18, v3

    move/from16 v19, v4

    move-object/from16 v20, v5

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 803
    :cond_2
    iget-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v3

    const v3, 0x48134b3c

    const v4, 0x134b3c

    filled-new-array {v3, v4}, [I

    move-result-object v11

    const/4 v12, 0x0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v1

    iget-object v11, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 804
    iget-object v0, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 805
    return-void

    .line 793
    :cond_3
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 808
    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 806
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 807
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
