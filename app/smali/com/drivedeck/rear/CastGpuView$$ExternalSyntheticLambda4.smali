.class public final synthetic Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/CastGpuView;

.field public final synthetic f$1:Landroid/view/Surface;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/CastGpuView;Landroid/view/Surface;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;->f$0:Lcom/drivedeck/rear/CastGpuView;

    iput-object p2, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;->f$1:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;->f$0:Lcom/drivedeck/rear/CastGpuView;

    iget-object v1, p0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;->f$1:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/CastGpuView;->lambda$onSurfaceCreated$2$com-drivedeck-rear-CastGpuView(Landroid/view/Surface;)V

    return-void
.end method
