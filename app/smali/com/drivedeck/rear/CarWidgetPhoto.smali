.class final Lcom/drivedeck/rear/CarWidgetPhoto;
.super Ljava/lang/Object;
.source "CarWidgetPhoto.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static collectOwnerPhotos(Landroid/view/View;Landroid/content/res/Resources;Ljava/util/List;III)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/content/res/Resources;",
            "Ljava/util/List<",
            "Landroid/widget/ImageView;",
            ">;III)V"
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x19

    if-gt p3, v0, :cond_4

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_2

    .line 77
    :cond_0
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/drivedeck/rear/CarWidgetPhoto;->usable(Landroid/widget/ImageView;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 79
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-static {v0, v2, v3, p4, p5}, Lcom/drivedeck/rear/CarWidgetPhoto;->looksLikeCar(Ljava/lang/String;IIII)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 80
    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 82
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 83
    check-cast p0, Landroid/view/ViewGroup;

    .line 84
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v6, p3, 0x1

    move-object v4, p1

    move-object v5, p2

    move v7, p4

    move v8, p5

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/CarWidgetPhoto;->collectOwnerPhotos(Landroid/view/View;Landroid/content/res/Resources;Ljava/util/List;III)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 86
    :cond_3
    return-void

    .line 76
    :cond_4
    :goto_2
    return-void
.end method

.method private static hasClearCorner(Landroid/graphics/Bitmap;)Z
    .locals 7

    .line 103
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int/2addr v2, v1

    .line 104
    nop

    .line 105
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    invoke-virtual {p0, v0, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5

    invoke-virtual {p0, v3, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    filled-new-array {v4, v5, v6, p0}, [I

    move-result-object p0

    move v0, v3

    move v2, v0

    :goto_0
    const/4 v4, 0x4

    if-ge v0, v4, :cond_1

    aget v4, p0, v0

    ushr-int/lit8 v4, v4, 0x18

    const/16 v5, 0x14

    if-ge v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 106
    :cond_1
    const/4 p0, 0x2

    if-lt v2, p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    return v1
.end method

.method static looksLikeCar(Ljava/lang/String;IIII)Z
    .locals 30

    .line 64
    move/from16 v0, p3

    move/from16 v1, p4

    const/4 v2, 0x0

    if-lez v0, :cond_4

    if-lez v1, :cond_4

    move/from16 v3, p1

    int-to-double v3, v3

    int-to-double v5, v0

    const-wide v7, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v7, v5

    cmpg-double v0, v3, v7

    if-ltz v0, :cond_4

    move/from16 v0, p2

    int-to-double v7, v0

    int-to-double v0, v1

    const-wide v9, 0x3fc5c28f5c28f5c3L    # 0.17

    mul-double/2addr v9, v0

    cmpg-double v9, v7, v9

    if-ltz v9, :cond_4

    const-wide v9, 0x3fef0a3d70a3d70aL    # 0.97

    mul-double/2addr v9, v7

    cmpg-double v9, v3, v9

    if-ltz v9, :cond_4

    const-wide/high16 v9, 0x4012000000000000L    # 4.5

    mul-double/2addr v9, v7

    cmpl-double v9, v3, v9

    if-gtz v9, :cond_4

    const-wide v9, 0x3fee147ae147ae14L    # 0.94

    mul-double/2addr v5, v9

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_0

    const-wide v3, 0x3fea8f5c28f5c28fL    # 0.83

    mul-double/2addr v0, v3

    cmpl-double v0, v7, v0

    if-ltz v0, :cond_0

    goto :goto_1

    .line 66
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 67
    const-string v1, "car"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "vehicle"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "model"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 68
    :cond_1
    const-string v28, "warning"

    const-string v29, "plate"

    const-string v3, "bg"

    const-string v4, "background"

    const-string v5, "default"

    const-string v6, "nocar"

    const-string v7, "no_car"

    const-string v8, "placeholder"

    const-string v9, "fail"

    const-string v10, "error"

    const-string v11, "logo"

    const-string v12, "shadow"

    const-string v13, "mask"

    const-string v14, "icon"

    const-string v15, "lock"

    const-string v16, "window"

    const-string v17, "door"

    const-string v18, "charge"

    const-string v19, "battery"

    const-string v20, "refresh"

    const-string v21, "setting"

    const-string v22, "loading"

    const-string v23, "qr"

    const-string v24, "location"

    const-string v25, "fun"

    const-string v26, "progress"

    const-string v27, "name"

    filled-new-array/range {v3 .. v29}, [Ljava/lang/String;

    move-result-object v1

    move v3, v2

    :goto_0
    const/16 v4, 0x1b

    if-ge v3, v4, :cond_3

    aget-object v4, v1, v3

    .line 71
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v2

    .line 68
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 73
    :cond_3
    const/4 v0, 0x1

    return v0

    .line 65
    :cond_4
    :goto_1
    return v2
.end method

.method static matches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 23
    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/drivedeck/rear/CarWidgetPhoto;->rule(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static named(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/content/res/Resources;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 50
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 51
    :cond_0
    const-string v1, "id"

    invoke-virtual {p1, p3, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 52
    if-eqz p1, :cond_1

    const/4 p2, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/drivedeck/rear/CarWidgetPhoto;->named(Landroid/view/View;ILjava/util/List;I)V

    .line 53
    :cond_1
    return-object v0
.end method

.method private static named(Landroid/view/View;ILjava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;I)V"
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0x19

    if-gt p3, v0, :cond_3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 59
    check-cast p0, Landroid/view/ViewGroup;

    .line 60
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p3, 0x1

    invoke-static {v2, p1, p2, v3}, Lcom/drivedeck/rear/CarWidgetPhoto;->named(Landroid/view/View;ILjava/util/List;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 62
    :cond_2
    return-void

    .line 56
    :cond_3
    :goto_1
    return-void
.end method

.method static read(Landroid/appwidget/AppWidgetHostView;)Landroid/graphics/Bitmap;
    .locals 14

    invoke-static/range {p0 .. p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z
    move-result v0
    if-eqz v0, :original_photo
    invoke-static/range {p0 .. p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->livePhoto(Landroid/appwidget/AppWidgetHostView;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
    :original_photo

    .line 26
    const-string v0, "\\|"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    invoke-static {v2}, Lcom/drivedeck/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object v2

    .line 27
    :goto_0
    if-nez v2, :cond_1

    move-object v3, v1

    goto :goto_1

    :cond_1
    iget-object v3, v2, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-static {v3}, Lcom/drivedeck/rear/CarWidgetPhoto;->rule(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 28
    :goto_1
    if-eqz v3, :cond_d

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getWidth()I

    move-result v4

    if-lez v4, :cond_d

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getHeight()I

    move-result v4

    if-gtz v4, :cond_2

    goto/16 :goto_5

    .line 30
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v2, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v7

    .line 31
    const/4 v4, 0x2

    aget-object v4, v3, v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v12, 0x0

    move v6, v12

    :goto_2
    if-ge v6, v5, :cond_4

    aget-object v8, v4, v6

    .line 32
    iget-object v9, v2, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-static {p0, v7, v9, v8}, Lcom/drivedeck/rear/CarWidgetPhoto;->named(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    return-object v1

    .line 31
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 33
    :cond_4
    const/4 v4, 0x3

    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v13, 0x1

    if-nez v5, :cond_5

    iget-object v5, v2, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v4, v3, v4

    invoke-static {p0, v7, v5, v4}, Lcom/drivedeck/rear/CarWidgetPhoto;->named(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v4, v13, :cond_5

    return-object v1

    .line 34
    :cond_5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 35
    aget-object v5, v3, v13

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    .line 36
    aget-object v5, v3, v13

    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v5, v0

    move v6, v12

    :goto_3
    if-ge v6, v5, :cond_9

    aget-object v8, v0, v6

    .line 37
    iget-object v9, v2, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-static {p0, v7, v9, v8}, Lcom/drivedeck/rear/CarWidgetPhoto;->named(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 38
    instance-of v10, v9, Landroid/widget/ImageView;

    if-eqz v10, :cond_6

    move-object v10, v9

    check-cast v10, Landroid/widget/ImageView;

    invoke-static {v10}, Lcom/drivedeck/rear/CarWidgetPhoto;->usable(Landroid/widget/ImageView;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v4, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    check-cast v9, Landroid/widget/ImageView;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 36
    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 41
    :cond_8
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getWidth()I

    move-result v10

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getHeight()I

    move-result v11

    const/4 v9, 0x0

    move-object v6, p0

    move-object v8, v4

    invoke-static/range {v6 .. v11}, Lcom/drivedeck/rear/CarWidgetPhoto;->collectOwnerPhotos(Landroid/view/View;Landroid/content/res/Resources;Ljava/util/List;III)V

    .line 43
    :cond_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p0

    if-eq p0, v13, :cond_a

    return-object v1

    .line 44
    :cond_a
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetPhoto;->render(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 45
    if-eqz p0, :cond_c

    aget-object v0, v3, v13

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetPhoto;->hasClearCorner(Landroid/graphics/Bitmap;)Z

    move-result v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_c

    :cond_b
    move-object v1, p0

    :cond_c
    return-object v1

    .line 46
    :catch_0
    move-exception p0

    return-object v1

    .line 28
    :cond_d
    :goto_5
    return-object v1
.end method

.method private static render(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;
    .locals 5

    .line 91
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 94
    const/16 v3, 0x14

    if-lt v1, v3, :cond_1

    const/16 v3, 0xc

    if-lt v2, v3, :cond_1

    mul-int/lit8 v3, v2, 0x6

    if-gt v1, v3, :cond_1

    mul-int/lit8 v3, v1, 0x2

    if-le v2, v3, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    int-to-float v1, v1

    const/high16 v3, 0x43d20000    # 420.0f

    div-float/2addr v3, v1

    int-to-float v2, v2

    const/high16 v4, 0x435c0000    # 220.0f

    div-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 96
    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v4, 0x1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 97
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 98
    invoke-virtual {v2, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    iget v3, v0, Landroid/graphics/Rect;->left:I

    neg-int v3, v3

    int-to-float v3, v3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 99
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 100
    return-object v1

    .line 94
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static rule(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 19
    sget-object v0, Lcom/drivedeck/rear/CarWidgetPhotoData;->ROWS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 20
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static usable(Landroid/widget/ImageView;)Z
    .locals 2

    .line 88
    invoke-virtual {p0}, Landroid/widget/ImageView;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result p0

    const/16 v0, 0xc

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
