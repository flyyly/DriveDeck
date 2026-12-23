.class public final synthetic Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/LoopVideo;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/LoopVideo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/LoopVideo;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/LoopVideo$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/LoopVideo;

    invoke-virtual {v0, p1, p2, p3}, Lcom/drivedeck/rear/LoopVideo;->lambda$onSurfaceTextureAvailable$1$com-drivedeck-rear-LoopVideo(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
