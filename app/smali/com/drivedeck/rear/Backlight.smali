.class final Lcom/drivedeck/rear/Backlight;
.super Ljava/lang/Object;
.source "Backlight.java"


# static fields
.field private static final CLAMP:Landroid/graphics/Shader$TileMode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sput-object v0, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static charging(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 24

    .line 56
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const v0, -0xf6f2ef

    invoke-virtual {v6, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 57
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    .line 58
    const/high16 v0, 0x440e0000    # 568.0f

    const/high16 v1, 0x43960000    # 300.0f

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 59
    const v0, 0x3fae147b    # 1.36f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v6, v0, v8}, Landroid/graphics/Canvas;->scale(FF)V

    .line 60
    new-instance v0, Landroid/graphics/RadialGradient;

    const/16 v1, 0x9

    new-array v13, v1, [I

    fill-array-data v13, :array_0

    new-array v14, v1, [F

    fill-array-data v14, :array_1

    sget-object v15, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x43a50000    # 330.0f

    move-object v9, v0

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 63
    invoke-virtual/range {p0 .. p1}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 64
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->restore()V

    .line 65
    new-instance v0, Landroid/graphics/LinearGradient;

    const v1, -0xf9efeb    # -1.7820005E38f

    const v2, -0xf7f0e9

    const v3, -0xf2bbca

    const v4, -0xf5d3d8

    const v5, -0xf8e7e5

    filled-new-array {v3, v4, v5, v1, v2}, [I

    move-result-object v21

    const/4 v9, 0x5

    new-array v1, v9, [F

    fill-array-data v1, :array_2

    sget-object v23, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/high16 v18, 0x43b80000    # 368.0f

    const/16 v19, 0x0

    const/high16 v20, 0x440f0000    # 572.0f

    move-object/from16 v16, v0

    move-object/from16 v22, v1

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 68
    const/high16 v3, 0x44620000    # 904.0f

    const/high16 v4, 0x440f0000    # 572.0f

    const/4 v1, 0x0

    const/high16 v2, 0x43b80000    # 368.0f

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 70
    new-instance v0, Landroid/graphics/LinearGradient;

    const v1, 0x70b10

    const v2, 0x60070b10

    const v3, -0xf8f4f0

    const v4, -0x6ff8f4f0

    filled-new-array {v3, v4, v1, v1, v2}, [I

    move-result-object v15

    new-array v1, v9, [F

    fill-array-data v1, :array_3

    sget-object v17, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/high16 v13, 0x44620000    # 904.0f

    const/4 v14, 0x0

    move-object v10, v0

    move-object/from16 v16, v1

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 72
    const/high16 v3, 0x44620000    # 904.0f

    const/high16 v4, 0x440f0000    # 572.0f

    const/4 v1, 0x0

    const/high16 v2, 0x43b80000    # 368.0f

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 73
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    .line 74
    const v0, 0x440f8000    # 574.0f

    const v1, 0x43cd8000    # 411.0f

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 75
    const v0, 0x3dcccccd    # 0.1f

    invoke-virtual {v6, v8, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 76
    new-instance v0, Landroid/graphics/RadialGradient;

    const v1, -0x4ffdfaf9

    const v2, 0x20507

    const v3, -0xffdfaf9

    filled-new-array {v3, v1, v2}, [I

    move-result-object v13

    const/4 v1, 0x3

    new-array v14, v1, [F

    fill-array-data v14, :array_4

    sget-object v15, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/high16 v12, 0x43870000    # 270.0f

    move-object v9, v0

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 77
    invoke-virtual/range {p0 .. p1}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 78
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->restore()V

    .line 79
    return-void

    :array_0
    .array-data 4
        -0x8d1f72
        -0x9a297a
        -0xaf3b7d
        -0xc45988    # -2.4943E38f
        -0xd58aa2
        -0xe2b0ba
        -0xebcdd0
        -0xf4edea
        -0xf6f2ef
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e0f5c29    # 0.14f
        0x3e8a3d71    # 0.27f
        0x3ecccccd    # 0.4f
        0x3f07ae14    # 0.53f
        0x3f28f5c3    # 0.66f
        0x3f47ae14    # 0.78f
        0x3f6b851f    # 0.92f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3e051eb8    # 0.13f
        0x3ea3d70a    # 0.32f
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3ef5c28f    # 0.48f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static clamp(F)F
    .locals 1

    .line 141
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static luma(I)F
    .locals 2

    .line 144
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    add-int/2addr v0, p0

    int-to-float p0, v0

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p0, v0

    return p0
.end method

.method static scene(ZZ)Landroid/graphics/Bitmap;
    .locals 26

    .line 16
    if-eqz p0, :cond_0

    const/16 v0, 0xe2

    goto :goto_0

    :cond_0
    const/16 v0, 0x388

    :goto_0
    if-eqz p0, :cond_1

    const/16 v1, 0x8f

    goto :goto_1

    :cond_1
    const/16 v1, 0x23c

    .line 17
    :goto_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 18
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 19
    int-to-float v0, v0

    const/high16 v3, 0x44620000    # 904.0f

    div-float/2addr v0, v3

    int-to-float v1, v1

    const/high16 v3, 0x440f0000    # 572.0f

    div-float/2addr v1, v3

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 21
    if-eqz p1, :cond_2

    invoke-static {v9, v0}, Lcom/drivedeck/rear/Backlight;->charging(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-object v2

    .line 22
    :cond_2
    new-instance v1, Landroid/graphics/LinearGradient;

    const v16, -0xefece6

    sget-object v17, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x440f0000    # 572.0f

    const v15, -0xe2e0dd

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 23
    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 24
    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    .line 25
    const v1, 0x43b28000    # 357.0f

    const v10, 0x44108000    # 578.0f

    invoke-virtual {v9, v10, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 26
    const v1, 0x3f9c28f6    # 1.22f

    const v3, 0x3f75c28f    # 0.96f

    invoke-virtual {v9, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 27
    new-instance v1, Landroid/graphics/RadialGradient;

    const/4 v3, 0x6

    new-array v15, v3, [I

    fill-array-data v15, :array_0

    new-array v3, v3, [F

    fill-array-data v3, :array_1

    sget-object v17, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v14, 0x43b48000    # 361.0f

    move-object v11, v1

    move-object/from16 v16, v3

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 30
    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 31
    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V

    .line 33
    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v3, 0x7

    new-array v4, v3, [I

    fill-array-data v4, :array_2

    new-array v3, v3, [F

    fill-array-data v3, :array_3

    sget-object v25, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const v20, 0x438b8000    # 279.0f

    const/16 v21, 0x0

    const/high16 v22, 0x440f0000    # 572.0f

    move-object/from16 v18, v1

    move-object/from16 v23, v4

    move-object/from16 v24, v3

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 37
    const/high16 v6, 0x44620000    # 904.0f

    const/high16 v7, 0x440f0000    # 572.0f

    const/4 v4, 0x0

    const v5, 0x438b8000    # 279.0f

    move-object v3, v9

    move-object v8, v0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 38
    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    .line 39
    const/high16 v1, 0x43ba0000    # 372.0f

    invoke-virtual {v9, v10, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 40
    const v1, 0x3ea3d70a    # 0.32f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v9, v3, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 41
    new-instance v1, Landroid/graphics/RadialGradient;

    const v16, 0x455d7d

    sget-object v17, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v14, 0x43a50000    # 330.0f

    const v15, 0x48455d7d

    move-object v11, v1

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 42
    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 43
    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V

    .line 44
    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    .line 45
    const v1, 0x43ca8000    # 405.0f

    invoke-virtual {v9, v10, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 46
    const v1, 0x3dd70a3d    # 0.105f

    invoke-virtual {v9, v3, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 47
    new-instance v1, Landroid/graphics/RadialGradient;

    const v15, 0x40711

    sget-object v16, Lcom/drivedeck/rear/Backlight;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/high16 v13, 0x43960000    # 300.0f

    const v14, -0x4ffbf8ef

    move-object v10, v1

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 48
    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 49
    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V

    .line 50
    return-object v2

    nop

    :array_0
    .array-data 4
        -0x1f0f04
        -0x442d19
        -0x7d684c
        -0xb6a992
        -0xd5cfc3
        0x181c24
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e6b851f    # 0.23f
        0x3eeb851f    # 0.46f
        0x3f2b851f    # 0.67f
        0x3f570a3d    # 0.84f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x1c2435
        0x181c2435
        0x741c2435
        -0x26e7dfcf
        -0xefe9dd
        -0xf6f2ea
        -0xf2eee4
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3dcccccd    # 0.1f
        0x3e6147ae    # 0.22f
        0x3eb33333    # 0.35f
        0x3efae148    # 0.49f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .locals 27

    .line 84
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 85
    mul-int v10, v8, v9

    new-array v11, v10, [I

    .line 86
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 88
    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 89
    nop

    .line 90
    mul-int/lit8 v1, v9, 0x2d

    div-int/lit8 v1, v1, 0x64

    const/4 v3, 0x0

    :goto_0
    mul-int/lit8 v4, v9, 0x44

    div-int/lit8 v4, v4, 0x64

    const/4 v5, 0x1

    if-ge v1, v4, :cond_2

    .line 91
    mul-int/lit8 v4, v8, 0x24

    div-int/lit8 v4, v4, 0x64

    :goto_1
    mul-int/lit8 v6, v8, 0x40

    div-int/lit8 v6, v6, 0x64

    if-ge v4, v6, :cond_1

    .line 92
    mul-int v6, v1, v8

    add-int/2addr v6, v4

    aget v6, v11, v6

    .line 93
    invoke-static {v6}, Landroid/graphics/Color;->alpha(I)I

    move-result v7

    const/16 v12, 0xdc

    if-ge v7, v12, :cond_0

    goto :goto_2

    .line 94
    :cond_0
    invoke-static {v6}, Lcom/drivedeck/rear/Backlight;->luma(I)F

    move-result v6

    float-to-int v6, v6

    aget v7, v0, v6

    add-int/2addr v7, v5

    aput v7, v0, v6

    .line 95
    add-int/lit8 v3, v3, 0x1

    .line 91
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 90
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 98
    :cond_2
    const/4 v1, 0x2

    div-int/2addr v3, v1

    const/4 v4, 0x0

    .line 99
    :goto_3
    const/16 v6, 0xff

    if-ge v4, v6, :cond_3

    aget v7, v0, v4

    if-le v3, v7, :cond_3

    add-int/lit8 v6, v4, 0x1

    aget v4, v0, v4

    sub-int/2addr v3, v4

    move v4, v6

    goto :goto_3

    .line 100
    :cond_3
    const/high16 v0, 0x41900000    # 18.0f

    int-to-float v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 101
    new-array v3, v10, [I

    .line 102
    const/4 v4, 0x0

    :goto_4
    if-ge v4, v8, :cond_d

    .line 103
    const/4 v7, 0x0

    .line 104
    :goto_5
    if-ge v7, v9, :cond_4

    mul-int v10, v7, v8

    add-int/2addr v10, v4

    aget v10, v11, v10

    invoke-static {v10}, Landroid/graphics/Color;->alpha(I)I

    move-result v10

    const/16 v12, 0xa0

    if-ge v10, v12, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 105
    :cond_4
    const/4 v10, 0x0

    :goto_6
    if-ge v10, v9, :cond_c

    .line 106
    mul-int v12, v10, v8

    add-int/2addr v12, v4

    aget v13, v11, v12

    invoke-static {v13}, Landroid/graphics/Color;->alpha(I)I

    move-result v14

    .line 107
    if-nez v14, :cond_5

    move/from16 v16, v0

    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    goto/16 :goto_b

    .line 108
    :cond_5
    int-to-float v15, v10

    int-to-float v2, v9

    div-float/2addr v15, v2

    .line 109
    invoke-static {v13}, Lcom/drivedeck/rear/Backlight;->luma(I)F

    move-result v16

    .line 110
    if-le v10, v1, :cond_6

    mul-int/lit8 v17, v8, 0x3

    sub-int v17, v12, v17

    aget v17, v11, v17

    invoke-static/range {v17 .. v17}, Lcom/drivedeck/rear/Backlight;->luma(I)F

    move-result v17

    goto :goto_7

    :cond_6
    move/from16 v17, v16

    .line 111
    :goto_7
    sub-int v5, v10, v7

    int-to-float v5, v5

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v18, v5, v1

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v18

    const v19, 0x3cac0831    # 0.021f

    mul-float v19, v19, v2

    div-float v18, v18, v19

    sub-float v6, v1, v18

    const/4 v1, 0x0

    invoke-static {v1, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 112
    const v20, 0x3de147ae    # 0.11f

    mul-float v2, v2, v20

    div-float/2addr v5, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v5, v2, v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 113
    add-int/lit8 v5, v10, 0x3

    if-ge v5, v9, :cond_7

    mul-int/lit8 v5, v8, 0x3

    add-int/2addr v5, v12

    aget v5, v11, v5

    invoke-static {v5}, Lcom/drivedeck/rear/Backlight;->luma(I)F

    move-result v5

    goto :goto_8

    :cond_7
    move/from16 v5, v16

    .line 114
    :goto_8
    add-float v17, v17, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v17, v17, v5

    sub-float v5, v16, v17

    .line 115
    const v17, 0x3f3851ec    # 0.72f

    sub-float v17, v17, v15

    const v20, 0x3f0a3d71    # 0.54f

    div-float v17, v17, v20

    invoke-static/range {v17 .. v17}, Lcom/drivedeck/rear/Backlight;->clamp(F)F

    move-result v17

    .line 116
    mul-float v20, v17, v17

    const/high16 v21, 0x40000000    # 2.0f

    mul-float v17, v17, v21

    const/high16 v21, 0x40400000    # 3.0f

    sub-float v21, v21, v17

    mul-float v20, v20, v21

    .line 117
    const v17, 0x3e99999a    # 0.3f

    sub-float v17, v15, v17

    const v21, 0x3d851eb8    # 0.065f

    div-float v17, v17, v21

    .line 118
    mul-float v17, v17, v17

    const/high16 v18, 0x3f800000    # 1.0f

    add-float v17, v17, v18

    div-float v17, v18, v17

    .line 119
    const v21, 0x3e8f5c29    # 0.28f

    sub-float v21, v15, v21

    const/high16 v22, 0x41100000    # 9.0f

    mul-float v21, v21, v22

    invoke-static/range {v21 .. v21}, Lcom/drivedeck/rear/Backlight;->clamp(F)F

    move-result v21

    const v22, 0x3f59999a    # 0.85f

    sub-float v22, v22, v15

    const/high16 v23, 0x41200000    # 10.0f

    mul-float v22, v22, v23

    invoke-static/range {v22 .. v22}, Lcom/drivedeck/rear/Backlight;->clamp(F)F

    move-result v22

    mul-float v21, v21, v22

    .line 120
    const/high16 v22, 0x42200000    # 40.0f

    mul-float v22, v22, v16

    add-float v24, v0, v16

    div-float v22, v22, v24

    .line 121
    const v24, 0x3d8f5c29    # 0.07f

    mul-float v24, v24, v20

    const v25, 0x3e0a3d71    # 0.135f

    add-float v24, v24, v25

    mul-float v24, v24, v16

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v25, v18, v21

    mul-float v24, v24, v25

    mul-float v22, v22, v21

    add-float v24, v24, v22

    .line 122
    const v21, 0x3e23d70a    # 0.16f

    mul-float v5, v5, v21

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v5, -0x3ef00000    # -9.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 123
    add-float v5, v24, v1

    const/high16 v22, 0x429c0000    # 78.0f

    mul-float v22, v22, v6

    const/high16 v25, 0x41c80000    # 25.0f

    mul-float v25, v25, v2

    add-float v22, v22, v25

    mul-float v17, v17, v16

    const v16, 0x3da3d70a    # 0.08f

    mul-float v17, v17, v16

    add-float v22, v22, v17

    mul-float v22, v22, v20

    add-float v5, v5, v22

    move/from16 v16, v0

    const/4 v0, 0x0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 125
    const v0, 0x3f6147ae    # 0.88f

    cmpl-float v0, v15, v0

    if-lez v0, :cond_8

    int-to-float v0, v14

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v15, v14, v15

    mul-float v15, v15, v23

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    mul-float/2addr v0, v14

    float-to-int v14, v0

    .line 126
    :cond_8
    if-eqz p1, :cond_b

    .line 128
    const v0, 0x3dcccccd    # 0.1f

    mul-float v24, v24, v0

    const/4 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v1

    add-float v24, v24, v0

    const/high16 v0, 0x42be0000    # 95.0f

    mul-float/2addr v6, v0

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v2, v0

    add-float/2addr v6, v2

    mul-float v20, v20, v6

    add-float v0, v24, v20

    .line 129
    invoke-static {v13}, Landroid/graphics/Color;->red(I)I

    move-result v1

    const/16 v2, 0x5a

    if-le v1, v2, :cond_9

    invoke-static {v13}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v13}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {v13}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const v5, 0x3fe66666    # 1.8f

    mul-float/2addr v2, v5

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9

    const/4 v1, 0x1

    goto :goto_9

    :cond_9
    const/4 v1, 0x0

    .line 130
    :goto_9
    if-eqz v1, :cond_a

    invoke-static {v13}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x5

    invoke-static {v13}, Landroid/graphics/Color;->green(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    invoke-static {v13}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    div-int/lit8 v2, v2, 0x3

    invoke-static {v14, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    const/4 v6, 0x2

    goto :goto_a

    .line 131
    :cond_a
    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v0

    float-to-int v1, v1

    const/16 v2, 0xff

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    float-to-int v5, v0

    const/4 v6, 0x2

    add-int/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const v13, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v13

    float-to-int v0, v0

    add-int/2addr v0, v6

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v14, v1, v5, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    :goto_a
    aput v0, v3, v12

    .line 132
    const/16 v1, 0xff

    goto :goto_b

    .line 134
    :cond_b
    const/4 v6, 0x2

    const v0, 0x3f63d70a    # 0.89f

    mul-float/2addr v0, v5

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x8

    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const v2, 0x3f7851ec    # 0.97f

    mul-float/2addr v2, v5

    float-to-int v2, v2

    add-int/lit8 v2, v2, 0xa

    .line 135
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const v13, 0x3f88f5c3    # 1.07f

    mul-float/2addr v5, v13

    float-to-int v5, v5

    add-int/lit8 v5, v5, 0xf

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 134
    invoke-static {v14, v0, v2, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    aput v0, v3, v12

    .line 105
    :goto_b
    add-int/lit8 v10, v10, 0x1

    move/from16 v0, v16

    const/4 v5, 0x1

    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    goto/16 :goto_6

    .line 102
    :cond_c
    move/from16 v16, v0

    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x1

    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    goto/16 :goto_4

    .line 138
    :cond_d
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v8, v9, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
