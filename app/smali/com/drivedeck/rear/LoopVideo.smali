.class final Lcom/drivedeck/rear/LoopVideo;
.super Landroid/view/TextureView;
.source "LoopVideo.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field private final asset:Ljava/lang/String;

.field private player:Landroid/media/MediaPlayer;

.field private ready:Z

.field private surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 20
    iput-object p2, p0, Lcom/drivedeck/rear/LoopVideo;->asset:Ljava/lang/String;

    .line 21
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/LoopVideo;->setOpaque(Z)V

    .line 22
    invoke-virtual {p0, p0}, Lcom/drivedeck/rear/LoopVideo;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 23
    return-void
.end method

.method private close()V
    .locals 1

    .line 58
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/LoopVideo;->ready:Z

    .line 59
    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 61
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    .line 62
    iput-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->surface:Landroid/view/Surface;

    .line 63
    return-void
.end method

.method private play()V
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/drivedeck/rear/LoopVideo;->ready:Z

    if-nez v0, :cond_0

    return-void

    .line 53
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/LoopVideo;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/LoopVideo;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    .line 54
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->close()V

    .line 56
    :goto_1
    return-void
.end method


# virtual methods
.method synthetic lambda$onSurfaceTextureAvailable$0$com-drivedeck-rear-LoopVideo(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/drivedeck/rear/LoopVideo;->ready:Z

    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->play()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onSurfaceTextureAvailable$1$com-drivedeck-rear-LoopVideo(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 34
    iget-object p2, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-ne p1, p2, :cond_0

    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->close()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->close()V

    .line 27
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/drivedeck/rear/LoopVideo;->surface:Landroid/view/Surface;

    .line 28
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    .line 29
    :try_start_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/LoopVideo;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    iget-object p3, p0, Lcom/drivedeck/rear/LoopVideo;->asset:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :try_start_1
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/res/AssetFileDescriptor;)V

    .line 31
    iget-object p3, p0, Lcom/drivedeck/rear/LoopVideo;->surface:Landroid/view/Surface;

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 32
    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 33
    new-instance p3, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/LoopVideo;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 34
    new-instance p3, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/LoopVideo;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 35
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    if-eqz p2, :cond_0

    :try_start_2
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 39
    :cond_0
    goto :goto_1

    .line 29
    :catchall_0
    move-exception p1

    if-eqz p2, :cond_1

    :try_start_3
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 36
    :catch_0
    move-exception p1

    .line 37
    const-string p2, "LoopVideo"

    iget-object p3, p0, Lcom/drivedeck/rear/LoopVideo;->asset:Ljava/lang/String;

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->close()V

    .line 40
    :goto_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->close()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 41
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 42
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 47
    invoke-super {p0, p1}, Landroid/view/TextureView;->onVisibilityAggregated(Z)V

    .line 48
    invoke-direct {p0}, Lcom/drivedeck/rear/LoopVideo;->play()V

    .line 49
    return-void
.end method
