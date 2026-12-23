.class public final synthetic Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;


# instance fields
.field public final synthetic f$0:Landroid/view/SurfaceControl;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/view/SurfaceControl;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;->f$0:Landroid/view/SurfaceControl;

    iput p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;->f$0:Landroid/view/SurfaceControl;

    iget v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;->lambda$createContainerSurface$0(Landroid/view/SurfaceControl;ILjava/lang/Object;)V

    return-void
.end method
