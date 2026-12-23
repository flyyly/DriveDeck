.class final Lcom/drivedeck/rear/AppTheme;
.super Ljava/lang/Object;
.source "AppTheme.java"


# static fields
.field private static final GALAXY:I = -0xc58008

.field private static final LYNK:I = -0xe10e3a

.field private static final LYNK_LIGHT:I = -0xff939f

.field private static final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/AppTheme;->icons:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Landroid/content/Context;)I
    .locals 1

    .line 19
    invoke-static {p0}, Lcom/drivedeck/rear/AppTheme;->pkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/AppTheme;->accent(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static accent(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 21
    const-string v0, "com.lynkco.customer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, -0xe10e3a

    return p0

    .line 22
    :cond_0
    const-string v0, "com.geelygalaxy.customer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p0, -0xc58008

    return p0

    .line 23
    :cond_1
    sget-object v0, Lcom/drivedeck/rear/AppTheme;->icons:Ljava/util/Map;

    new-instance v1, Lcom/drivedeck/rear/AppTheme$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/AppTheme$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static accentOnLight(Landroid/content/Context;)I
    .locals 4

    .line 27
    invoke-static {p0}, Lcom/drivedeck/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result p0

    .line 28
    const v0, -0xe10e3a

    if-ne p0, v0, :cond_0

    const p0, -0xff939f

    return p0

    .line 29
    :cond_0
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 30
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 31
    const/4 p0, 0x0

    :goto_0
    const/16 v1, 0xc

    if-ge p0, v1, :cond_1

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    invoke-static {v1}, Landroid/graphics/Color;->luminance(I)F

    move-result v1

    const v2, 0x3e23d70a    # 0.16f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    const/4 v1, 0x2

    aget v2, v0, v1

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v2, v3

    aput v2, v0, v1

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 32
    :cond_1
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    return p0
.end method

.method private static fromIcon(Landroid/content/Context;Ljava/lang/String;)I
    .locals 14

    .line 44
    const v0, -0xe10e3a

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 45
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x30

    invoke-static {v1, v1, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 46
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 47
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 48
    const/16 p0, 0x900

    new-array v1, p0, [I

    .line 49
    const/16 v8, 0x30

    const/16 v9, 0x30

    const/4 v4, 0x0

    const/16 v5, 0x30

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 50
    const/16 v2, 0x12

    new-array v3, v2, [F

    new-array v4, v2, [F

    new-array v5, v2, [F

    const/4 v6, 0x3

    new-array v7, v6, [F

    .line 51
    move v8, p1

    :goto_0
    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ge v8, p0, :cond_3

    aget v11, v1, v8

    .line 52
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    const/16 v13, 0xc8

    if-ge v12, v13, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    invoke-static {v11, v7}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 54
    aget v11, v7, v10

    const v12, 0x3eb33333    # 0.35f

    cmpg-float v11, v11, v12

    if-ltz v11, :cond_2

    aget v9, v7, v9

    const v11, 0x3e99999a    # 0.3f

    cmpg-float v9, v9, v11

    if-gez v9, :cond_1

    goto :goto_1

    .line 55
    :cond_1
    aget v9, v7, p1

    const/high16 v11, 0x41a00000    # 20.0f

    div-float/2addr v9, v11

    float-to-int v9, v9

    const/16 v11, 0x11

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 56
    aget v11, v3, v9

    const/high16 v12, 0x3f800000    # 1.0f

    add-float/2addr v11, v12

    aput v11, v3, v9

    .line 57
    aget v11, v4, v9

    aget v12, v7, p1

    add-float/2addr v11, v12

    aput v11, v4, v9

    .line 58
    aget v11, v5, v9

    aget v10, v7, v10

    add-float/2addr v11, v10

    aput v11, v5, v9

    .line 51
    :cond_2
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 60
    :cond_3
    nop

    .line 61
    move v1, p1

    move p0, v10

    :goto_2
    if-ge p0, v2, :cond_5

    aget v7, v3, p0

    aget v8, v3, v1

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    move v1, p0

    :cond_4
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 62
    :cond_5
    aget p0, v3, v1

    const/high16 v2, 0x42700000    # 60.0f

    cmpg-float p0, p0, v2

    if-gez p0, :cond_6

    return v0

    .line 63
    :cond_6
    aget p0, v4, v1

    aget v2, v3, v1

    div-float/2addr p0, v2

    aget v2, v5, v1

    aget v1, v3, v1

    div-float/2addr v2, v1

    const v1, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    new-array v2, v6, [F

    aput p0, v2, p1

    aput v1, v2, v10

    const p0, 0x3f733333    # 0.95f

    aput p0, v2, v9

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 64
    :catch_0
    move-exception p0

    return v0
.end method

.method static synthetic lambda$accent$0(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    .line 23
    invoke-static {p0, p1}, Lcom/drivedeck/rear/AppTheme;->fromIcon(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static onAccent(Landroid/content/Context;)I
    .locals 1

    .line 35
    invoke-static {p0}, Lcom/drivedeck/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/graphics/Color;->luminance(I)F

    move-result p0

    const v0, 0x3e99999a    # 0.3f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    const p0, -0xf9dee5

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method private static pkg(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    .line 39
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 40
    :cond_0
    instance-of v0, p0, Lcom/drivedeck/rear/Panel;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/drivedeck/rear/Panel;

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, "com.lynkco.customer"

    :goto_0
    return-object p0
.end method
