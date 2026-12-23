.class final enum Lcom/drivedeck/rear/SideBackground;
.super Ljava/lang/Enum;
.source "SideBackground.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/drivedeck/rear/SideBackground;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/drivedeck/rear/SideBackground;

.field public static final enum BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

.field public static final enum CUSTOM:Lcom/drivedeck/rear/SideBackground;

.field public static final enum DEFAULT:Lcom/drivedeck/rear/SideBackground;

.field public static final enum PURPLE:Lcom/drivedeck/rear/SideBackground;


# instance fields
.field final label:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/drivedeck/rear/SideBackground;
    .locals 4

    .line 15
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->DEFAULT:Lcom/drivedeck/rear/SideBackground;

    sget-object v1, Lcom/drivedeck/rear/SideBackground;->PURPLE:Lcom/drivedeck/rear/SideBackground;

    sget-object v2, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    sget-object v3, Lcom/drivedeck/rear/SideBackground;->CUSTOM:Lcom/drivedeck/rear/SideBackground;

    filled-new-array {v0, v1, v2, v3}, [Lcom/drivedeck/rear/SideBackground;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 16
    new-instance v0, Lcom/drivedeck/rear/SideBackground;

    const/4 v1, 0x0

    const-string v2, "\u9ed8\u8ba4"

    const-string v3, "DEFAULT"

    invoke-direct {v0, v3, v1, v2}, Lcom/drivedeck/rear/SideBackground;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/drivedeck/rear/SideBackground;->DEFAULT:Lcom/drivedeck/rear/SideBackground;

    .line 17
    new-instance v0, Lcom/drivedeck/rear/SideBackground;

    const/4 v1, 0x1

    const-string v2, "\u73ab\u7470\u7d2b"

    const-string v3, "PURPLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/drivedeck/rear/SideBackground;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/drivedeck/rear/SideBackground;->PURPLE:Lcom/drivedeck/rear/SideBackground;

    .line 18
    new-instance v0, Lcom/drivedeck/rear/SideBackground;

    const/4 v1, 0x2

    const-string v2, "\u6781\u591c\u9006\u5149"

    const-string v3, "BACKLIGHT"

    invoke-direct {v0, v3, v1, v2}, Lcom/drivedeck/rear/SideBackground;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    .line 19
    new-instance v0, Lcom/drivedeck/rear/SideBackground;

    const/4 v1, 0x3

    const-string v2, "\u81ea\u5b9a\u4e49"

    const-string v3, "CUSTOM"

    invoke-direct {v0, v3, v1, v2}, Lcom/drivedeck/rear/SideBackground;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/drivedeck/rear/SideBackground;->CUSTOM:Lcom/drivedeck/rear/SideBackground;

    .line 15
    invoke-static {}, Lcom/drivedeck/rear/SideBackground;->$values()[Lcom/drivedeck/rear/SideBackground;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/SideBackground;->$VALUES:[Lcom/drivedeck/rear/SideBackground;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/drivedeck/rear/SideBackground;->label:Ljava/lang/String;

    return-void
.end method

.method private static customFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 43
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "side-background.jpg"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static importImage(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 49
    new-instance v0, Lcom/drivedeck/rear/SideBackground$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/drivedeck/rear/SideBackground$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 55
    new-instance v0, Landroid/util/AtomicFile;

    invoke-static {p0}, Lcom/drivedeck/rear/SideBackground;->customFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 56
    nop

    .line 58
    const/4 p0, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p0

    .line 59
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x5e

    invoke-virtual {p1, v1, v2, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v0, p0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 66
    nop

    .line 67
    return-void

    .line 59
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u56fe\u7247\u4fdd\u5b58\u5931\u8d25"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 61
    :catch_0
    move-exception v1

    .line 62
    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {v0, p0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 63
    :cond_1
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 65
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 66
    throw p0
.end method

.method static synthetic lambda$importImage$0(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 50
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    .line 51
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x40a2c00000000000L    # 2400.0

    div-double/2addr v2, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 52
    int-to-double v2, p2

    mul-double/2addr v2, v0

    double-to-int p2, v2

    const/4 v2, 0x1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-double v3, p1

    mul-double/2addr v3, v0

    double-to-int p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 53
    invoke-virtual {p0, v2}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    .line 54
    return-void
.end method

.method static select(Landroid/content/Context;Lcom/drivedeck/rear/SideBackground;)V
    .locals 2

    .line 26
    const-string v0, "frame"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "sideBackground"

    invoke-virtual {p1}, Lcom/drivedeck/rear/SideBackground;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 27
    return-void
.end method

.method static selected(Landroid/content/Context;)Lcom/drivedeck/rear/SideBackground;
    .locals 3

    .line 31
    :try_start_0
    const-string v0, "frame"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "sideBackground"

    sget-object v2, Lcom/drivedeck/rear/SideBackground;->DEFAULT:Lcom/drivedeck/rear/SideBackground;

    invoke-virtual {v2}, Lcom/drivedeck/rear/SideBackground;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/SideBackground;->valueOf(Ljava/lang/String;)Lcom/drivedeck/rear/SideBackground;

    move-result-object v0

    .line 32
    sget-object v1, Lcom/drivedeck/rear/SideBackground;->CUSTOM:Lcom/drivedeck/rear/SideBackground;

    if-ne v0, v1, :cond_0

    sget-boolean v1, Lcom/drivedeck/rear/License;->unlocked:Z

    if-eqz v1, :cond_1

    :cond_0
    sget-object v1, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    if-ne v0, v1, :cond_2

    invoke-static {p0}, Lcom/drivedeck/rear/Trial;->open(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->DEFAULT:Lcom/drivedeck/rear/SideBackground;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object v0

    .line 34
    :catch_0
    move-exception p0

    sget-object p0, Lcom/drivedeck/rear/SideBackground;->DEFAULT:Lcom/drivedeck/rear/SideBackground;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/drivedeck/rear/SideBackground;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 15
    const-class v0, Lcom/drivedeck/rear/SideBackground;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/SideBackground;

    return-object p0
.end method

.method public static values()[Lcom/drivedeck/rear/SideBackground;
    .locals 1

    .line 15
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->$VALUES:[Lcom/drivedeck/rear/SideBackground;

    invoke-virtual {v0}, [Lcom/drivedeck/rear/SideBackground;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/drivedeck/rear/SideBackground;

    return-object v0
.end method


# virtual methods
.method available(Landroid/content/Context;)Z
    .locals 1

    .line 38
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lcom/drivedeck/rear/Trial;->open(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 39
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->CUSTOM:Lcom/drivedeck/rear/SideBackground;

    if-ne p0, v0, :cond_2

    sget-boolean v0, Lcom/drivedeck/rear/License;->unlocked:Z

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/drivedeck/rear/SideBackground;->customFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method cover(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;
    .locals 7

    .line 70
    invoke-virtual {p0, p1, p4}, Lcom/drivedeck/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 71
    const/4 p4, 0x0

    if-nez p1, :cond_0

    return-object p4

    .line 72
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 73
    new-instance v1, Landroid/graphics/RectF;

    int-to-float p2, p2

    int-to-float p3, p3

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 74
    sget-object v2, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    if-eq p0, v2, :cond_1

    .line 75
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, p2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, p3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    .line 77
    sub-float v2, p2, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    sub-float v6, p3, v4

    div-float/2addr v6, v5

    add-float/2addr p2, v3

    div-float/2addr p2, v5

    add-float/2addr p3, v4

    div-float/2addr p3, v5

    invoke-virtual {v1, v2, v6, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 79
    :cond_1
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance p3, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {p3, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p2, p1, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 81
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 82
    return-object v0
.end method

.method load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;
    .locals 4

    .line 86
    sget-object v0, Lcom/drivedeck/rear/SideBackground;->BACKLIGHT:Lcom/drivedeck/rear/SideBackground;

    if-ne p0, v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p2, p1}, Lcom/drivedeck/rear/Backlight;->scene(ZZ)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 87
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 88
    if-eqz p2, :cond_1

    const/4 p2, 0x4

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    :goto_0
    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 89
    sget-object p2, Lcom/drivedeck/rear/SideBackground;->CUSTOM:Lcom/drivedeck/rear/SideBackground;

    const/4 v1, 0x0

    if-ne p0, p2, :cond_3

    .line 90
    invoke-static {p1}, Lcom/drivedeck/rear/SideBackground;->customFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p2

    if-nez p2, :cond_2

    return-object v1

    .line 91
    :cond_2
    invoke-static {p1}, Lcom/drivedeck/rear/SideBackground;->customFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 93
    :cond_3
    sget-object p2, Lcom/drivedeck/rear/SideBackground;->PURPLE:Lcom/drivedeck/rear/SideBackground;

    if-ne p0, p2, :cond_4

    const-string p2, "img_home_gy_purple"

    goto :goto_1

    :cond_4
    const-string p2, "img_home_bg"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "side-backgrounds/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".webp"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 94
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    :try_start_1
    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 95
    :cond_5
    return-object v0

    .line 94
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_6

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 96
    :catch_0
    move-exception p1

    .line 97
    const-string v0, "SideBackground"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    return-object v1
.end method
