.class public final synthetic Lcom/like/rear/CastGpuView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/CastGpuView;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/CastGpuView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/like/rear/CastGpuView;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/like/rear/CastGpuView;

    invoke-virtual {v0, p1}, Lcom/like/rear/CastGpuView;->lambda$onSurfaceCreated$1$com-like-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
