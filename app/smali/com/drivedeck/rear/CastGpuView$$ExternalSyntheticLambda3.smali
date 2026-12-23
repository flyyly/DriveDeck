.class public final synthetic Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/CastGpuView;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/CastGpuView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/drivedeck/rear/CastGpuView;

    return-void
.end method


# virtual methods
.method public final onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/drivedeck/rear/CastGpuView;

    invoke-virtual {v0, p1}, Lcom/drivedeck/rear/CastGpuView;->lambda$onSurfaceCreated$1$com-drivedeck-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
