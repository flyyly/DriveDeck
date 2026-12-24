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
.field private bottom:F

.field private camera:Landroid/graphics/Shader;

.field final image:Landroid/graphics/Bitmap;

.field private left:F

.field private lower:Landroid/graphics/Shader;

.field final paint:Landroid/graphics/Paint;

.field private top:F

.field private upper:Landroid/graphics/Shader;

.field private vehicle:Landroid/graphics/Shader;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 875
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 872
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    .line 875
    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 893
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->vehicle:Landroid/graphics/Shader;

    if-nez v0, :cond_0

    return-void

    .line 894
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 895
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->vehicle:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 896
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->upper:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v6, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->top:F

    iget-object v7, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 897
    move-object v8, v2

    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->lower:Landroid/graphics/Shader;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->lower:Landroid/graphics/Shader;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, p1

    iget v10, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->bottom:F

    iget p1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v11, p1

    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, p1

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 898
    :cond_1
    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->camera:Landroid/graphics/Shader;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, p1

    iget p1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v10, p1

    iget v11, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->left:F

    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, p1

    iget-object v13, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 899
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 902
    const/4 v0, -0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 11

    .line 878
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->vehicle:Landroid/graphics/Shader;

    return-void

    .line 879
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x3f2b851f    # 0.67f

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 880
    iget v2, p1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->left:F

    .line 881
    iget v2, p1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3e828f5c    # 0.255f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->top:F

    .line 882
    iget v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->top:F

    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->bottom:F

    .line 883
    new-instance v2, Landroid/graphics/BitmapShader;

    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->image:Landroid/graphics/Bitmap;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v3, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->vehicle:Landroid/graphics/Shader;

    .line 884
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 885
    invoke-virtual {v2, v0, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    iget v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->left:F

    iget v3, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->top:F

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->vehicle:Landroid/graphics/Shader;

    invoke-virtual {v0, v2}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 886
    new-instance v3, Landroid/graphics/LinearGradient;

    iget v0, p1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v0

    iget v7, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->top:F

    const v9, 0x71116

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v8, -0x11f6e4e4

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->upper:Landroid/graphics/Shader;

    .line 887
    iget v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->bottom:F

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v4, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->bottom:F

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    const v0, -0x8f7e6e5

    const v1, -0xf8efea

    const v3, 0x71116

    filled-new-array {v3, v0, v1}, [I

    move-result-object v7

    const/4 v0, 0x3

    new-array v8, v0, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object v1, v2

    goto :goto_0

    .line 888
    :cond_1
    nop

    :goto_0
    iput-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->lower:Landroid/graphics/Shader;

    .line 889
    new-instance v2, Landroid/graphics/LinearGradient;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float v3, p1

    iget v5, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->left:F

    const v8, 0x134b3c

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v7, 0x48134b3c

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->camera:Landroid/graphics/Shader;

    .line 890
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 1

    .line 900
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 901
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
