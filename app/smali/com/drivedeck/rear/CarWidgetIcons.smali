.class final Lcom/drivedeck/rear/CarWidgetIcons;
.super Ljava/lang/Object;
.source "CarWidgetIcons.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static collect(Landroid/view/View;IILjava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "II",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    const/16 v0, 0x18

    if-gt p2, v0, :cond_3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_1

    .line 94
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 96
    check-cast p0, Landroid/view/ViewGroup;

    .line 97
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3, p3}, Lcom/drivedeck/rear/CarWidgetIcons;->collect(Landroid/view/View;IILjava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 99
    :cond_2
    return-void

    .line 93
    :cond_3
    :goto_1
    return-void
.end method

.method private static id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 85
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "id"

    invoke-virtual {p0, p2, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static one(Landroid/view/View;I)Landroid/view/View;
    .locals 3

    .line 87
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 89
    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v1}, Lcom/drivedeck/rear/CarWidgetIcons;->collect(Landroid/view/View;IILjava/util/List;)V

    .line 90
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    :cond_1
    return-object v0

    .line 87
    :cond_2
    :goto_0
    return-object v0
.end method

.method static strip(Landroid/content/Context;)Landroid/widget/HorizontalScrollView;
    .locals 3

    .line 22
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 25
    return-object v0
.end method

.method static update(Landroid/appwidget/AppWidgetHostView;Landroid/widget/HorizontalScrollView;)V
    .locals 17

    .line 28
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    return-void

    .line 29
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 30
    const/4 v4, 0x0

    if-nez v0, :cond_1

    move-object v5, v4

    goto :goto_0

    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/drivedeck/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object v5

    .line 31
    :goto_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 32
    const/4 v7, 0x1

    if-eqz v5, :cond_b

    .line 34
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    iget-object v9, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v8

    .line 35
    sget-object v9, Lcom/drivedeck/rear/CarWidgetIconData;->SLOTS:[[Ljava/lang/String;

    array-length v10, v9

    move v11, v2

    :goto_1
    if-ge v11, v10, :cond_a

    aget-object v12, v9, v11

    .line 36
    iget-object v13, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v14, v12, v2

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2

    goto/16 :goto_4

    .line 37
    :cond_2
    nop

    .line 38
    const/4 v13, 0x5

    aget-object v14, v12, v13

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_5

    .line 39
    iget-object v14, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v13, v12, v13

    invoke-static {v8, v14, v13}, Lcom/drivedeck/rear/CarWidgetIcons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    invoke-static {v0, v13}, Lcom/drivedeck/rear/CarWidgetIcons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v13

    .line 40
    instance-of v14, v13, Landroid/widget/AdapterView;

    if-nez v14, :cond_3

    goto/16 :goto_4

    .line 41
    :cond_3
    check-cast v13, Landroid/widget/AdapterView;

    .line 42
    const/4 v14, 0x6

    aget-object v14, v12, v14

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v15

    sub-int/2addr v14, v15

    .line 43
    if-ltz v14, :cond_9

    invoke-virtual {v13}, Landroid/widget/AdapterView;->getChildCount()I

    move-result v15

    if-lt v14, v15, :cond_4

    goto/16 :goto_4

    .line 44
    :cond_4
    invoke-virtual {v13, v14}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    goto :goto_2

    .line 38
    :cond_5
    move-object v13, v0

    .line 46
    :goto_2
    iget-object v14, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v15, v12, v7

    invoke-static {v8, v14, v15}, Lcom/drivedeck/rear/CarWidgetIcons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-static {v13, v14}, Lcom/drivedeck/rear/CarWidgetIcons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v13

    .line 47
    if-eqz v13, :cond_9

    iget-object v14, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/4 v15, 0x4

    aget-object v15, v12, v15

    invoke-static {v8, v14, v15}, Lcom/drivedeck/rear/CarWidgetIcons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-static {v13, v14}, Lcom/drivedeck/rear/CarWidgetIcons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v14

    if-eqz v14, :cond_6

    goto :goto_4

    .line 48
    :cond_6
    iget-object v14, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/4 v15, 0x3

    aget-object v15, v12, v15

    invoke-static {v8, v14, v15}, Lcom/drivedeck/rear/CarWidgetIcons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-static {v13, v14}, Lcom/drivedeck/rear/CarWidgetIcons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v14

    .line 49
    iget-object v15, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/16 v16, 0x2

    aget-object v12, v12, v16

    invoke-static {v8, v15, v12}, Lcom/drivedeck/rear/CarWidgetIcons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    invoke-static {v13, v12}, Lcom/drivedeck/rear/CarWidgetIcons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v12

    .line 50
    instance-of v13, v14, Landroid/widget/ImageView;

    if-eqz v13, :cond_7

    instance-of v13, v12, Landroid/widget/ImageView;

    if-eqz v13, :cond_7

    if-eq v14, v12, :cond_7

    goto :goto_4

    .line 51
    :cond_7
    instance-of v13, v14, Landroid/widget/ImageView;

    if-eqz v13, :cond_8

    goto :goto_3

    :cond_8
    move-object v14, v12

    .line 52
    :goto_3
    instance-of v12, v14, Landroid/widget/ImageView;

    if-eqz v12, :cond_9

    invoke-virtual {v14}, Landroid/view/View;->isShown()Z

    move-result v12

    if-eqz v12, :cond_9

    .line 53
    move-object v12, v14

    check-cast v12, Landroid/widget/ImageView;

    invoke-virtual {v12}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 54
    if-eqz v12, :cond_9

    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v12

    invoke-virtual {v12}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_9

    check-cast v14, Landroid/widget/ImageView;

    invoke-interface {v6, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :cond_9
    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 57
    :catch_0
    move-exception v0

    :cond_a
    nop

    .line 59
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/widget/HorizontalScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x420c0000    # 35.0f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 60
    :goto_5
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-le v0, v8, :cond_c

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v7

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_5

    .line 61
    :cond_c
    move v7, v2

    :goto_6
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v7, v0, :cond_e

    .line 63
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge v7, v0, :cond_d

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    move-object v8, v0

    goto :goto_7

    .line 65
    :cond_d
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual/range {p1 .. p1}, Landroid/widget/HorizontalScrollView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v0, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 66
    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 67
    div-int/lit8 v8, v5, 0x5

    invoke-virtual {v0, v8, v8, v8, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 68
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v8, v0

    .line 70
    :goto_7
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 71
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 72
    invoke-virtual {v9}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v10

    .line 73
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v5, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 74
    new-instance v12, Landroid/graphics/Canvas;

    invoke-direct {v12, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 75
    int-to-float v13, v5

    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v14

    int-to-float v14, v14

    div-float v14, v13, v14

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v15

    int-to-float v15, v15

    div-float v15, v13, v15

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 76
    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v14

    sub-float v15, v13, v15

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v14

    sub-float/2addr v13, v2

    div-float v13, v13, v16

    invoke-virtual {v12, v15, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 77
    invoke-virtual {v12, v14, v14}, Landroid/graphics/Canvas;->scale(FF)V

    .line 78
    iget v2, v10, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    iget v10, v10, Landroid/graphics/Rect;->top:I

    neg-int v10, v10

    int-to-float v10, v10

    invoke-virtual {v12, v2, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 79
    :try_start_1
    invoke-virtual {v9, v12}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 80
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 81
    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 79
    :catch_1
    move-exception v0

    invoke-virtual {v8, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 61
    :goto_8
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x0

    goto/16 :goto_6

    .line 83
    :cond_e
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v2, 0x8

    goto :goto_9

    :cond_f
    const/4 v2, 0x0

    :goto_9
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 84
    return-void
.end method
