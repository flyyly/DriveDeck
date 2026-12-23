.class final Lcom/drivedeck/rear/CarWidgetCache;
.super Ljava/lang/Object;
.source "CarWidgetCache.java"


# static fields
.field private static final DISK:Ljava/util/concurrent/ExecutorService;


# instance fields
.field buttons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;"
        }
    .end annotation
.end field

.field data:Lorg/json/JSONObject;

.field private final folder:Ljava/io/File;

.field photo:Landroid/graphics/Bitmap;

.field final pkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetCache;->DISK:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    .line 30
    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->pkg:Ljava/lang/String;

    .line 31
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "widget-cache/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    .line 32
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    const-string v0, "photo.png"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    .line 34
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/String;

    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    const-string v3, "state.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    const-string p2, "data"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    .line 36
    const-string p2, "buttons"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 37
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 38
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "icon"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 39
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "key"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "label"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcom/drivedeck/rear/CarWidgetButtons$Button;->waiting(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Lcom/drivedeck/rear/CarWidgetButtons$Button;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 41
    :cond_1
    goto :goto_1

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 42
    :goto_1
    return-void
.end method

.method private static png(Landroid/graphics/Bitmap;)[B
    .locals 3

    .line 86
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 87
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p0, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 88
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private same(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;)Z"
        }
    .end annotation

    .line 79
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 80
    :cond_0
    move v0, v2

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 81
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v1, v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iget-object v3, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v3, v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v1, v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    iget-object v3, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v3, v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 82
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v1, v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v3, v3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 80
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 82
    :cond_2
    :goto_1
    return v2

    .line 83
    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method private write(Ljava/lang/String;[B)V
    .locals 3

    .line 91
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 92
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/drivedeck/rear/CarWidgetCache;->folder:Ljava/io/File;

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 93
    nop

    .line 94
    :try_start_0
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 95
    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cache "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DriveDeckWidget"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    :goto_1
    return-void
.end method


# virtual methods
.method keep(Landroid/graphics/Bitmap;Lorg/json/JSONObject;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;)V"
        }
    .end annotation

    .line 46
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 47
    :cond_0
    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    .line 48
    sget-object v0, Lcom/drivedeck/rear/CarWidgetCache;->DISK:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/CarWidgetCache;Landroid/graphics/Bitmap;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 50
    :cond_1
    nop

    .line 51
    const/4 p1, 0x1

    if-eqz p2, :cond_3

    .line 52
    nop

    .line 54
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string p2, "charge"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p2

    :goto_0
    move-object v1, v0

    .line 55
    :goto_1
    if-eqz v1, :cond_3

    iget-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    if-eqz p2, :cond_2

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    :cond_2
    iput-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    move p2, p1

    goto :goto_2

    .line 57
    :cond_3
    const/4 p2, 0x0

    :goto_2
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 58
    xor-int/2addr v0, p1

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-boolean v2, v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;->busy:Z

    xor-int/2addr v2, p1

    and-int/2addr v0, v2

    goto :goto_3

    .line 59
    :cond_4
    if-eqz v0, :cond_6

    invoke-direct {p0, p3}, Lcom/drivedeck/rear/CarWidgetCache;->same(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 60
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    .line 61
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    iget-object v1, p3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iget-object v2, p3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    iget-object p3, p3, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-static {v1, v2, p3}, Lcom/drivedeck/rear/CarWidgetButtons$Button;->waiting(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Lcom/drivedeck/rear/CarWidgetButtons$Button;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 62
    :cond_5
    goto :goto_5

    .line 64
    :cond_6
    move p1, p2

    :goto_5
    if-nez p1, :cond_7

    return-void

    .line 65
    :cond_7
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 66
    iget-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache;->buttons:Ljava/util/List;

    .line 68
    :try_start_2
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 69
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "key"

    iget-object v4, v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "label"

    iget-object v1, v1, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    .line 70
    :cond_8
    const-string v0, "data"

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "buttons"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    .line 71
    nop

    .line 72
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 73
    sget-object p3, Lcom/drivedeck/rear/CarWidgetCache;->DISK:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/CarWidgetCache;Ljava/util/List;[B)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 77
    return-void

    .line 71
    :catch_2
    move-exception p1

    return-void
.end method

.method synthetic lambda$keep$0$com-drivedeck-rear-CarWidgetCache(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 48
    const-string v0, "photo.png"

    invoke-static {p1}, Lcom/drivedeck/rear/CarWidgetCache;->png(Landroid/graphics/Bitmap;)[B

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/drivedeck/rear/CarWidgetCache;->write(Ljava/lang/String;[B)V

    return-void
.end method

.method synthetic lambda$keep$1$com-drivedeck-rear-CarWidgetCache(Ljava/util/List;[B)V
    .locals 3

    .line 74
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "icon"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v2, v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-static {v2}, Lcom/drivedeck/rear/CarWidgetCache;->png(Landroid/graphics/Bitmap;)[B

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/drivedeck/rear/CarWidgetCache;->write(Ljava/lang/String;[B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    :cond_0
    const-string p1, "state.json"

    invoke-direct {p0, p1, p2}, Lcom/drivedeck/rear/CarWidgetCache;->write(Ljava/lang/String;[B)V

    .line 76
    return-void
.end method
