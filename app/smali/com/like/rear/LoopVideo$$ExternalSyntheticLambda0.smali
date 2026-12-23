.class public final synthetic Lcom/like/rear/LoopVideo$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/LoopVideo;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/LoopVideo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/LoopVideo$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/LoopVideo;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/LoopVideo$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/LoopVideo;

    invoke-virtual {v0, p1}, Lcom/like/rear/LoopVideo;->lambda$onSurfaceTextureAvailable$0$com-like-rear-LoopVideo(Landroid/media/MediaPlayer;)V

    return-void
.end method
