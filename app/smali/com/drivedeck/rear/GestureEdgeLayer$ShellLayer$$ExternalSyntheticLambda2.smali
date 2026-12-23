.class public final synthetic Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;


# instance fields
.field public final synthetic f$0:Landroid/view/SurfaceControl;


# direct methods
.method public synthetic constructor <init>(Landroid/view/SurfaceControl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2;->f$0:Landroid/view/SurfaceControl;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2;->f$0:Landroid/view/SurfaceControl;

    invoke-static {v0, p1}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;->lambda$releaseSurface$6(Landroid/view/SurfaceControl;Ljava/lang/Object;)V

    return-void
.end method
