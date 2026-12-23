.class Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;
.super Landroid/view/InputEventReceiver;
.source "GestureEdgeLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;->createReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;Landroid/view/InputChannel;Landroid/os/Looper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 639
    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;->this$0:Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;

    invoke-direct {p0, p2, p3}, Landroid/view/InputEventReceiver;-><init>(Landroid/view/InputChannel;Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public onInputEvent(Landroid/view/InputEvent;)V
    .locals 3

    .line 642
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;->this$0:Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;

    invoke-static {v1}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;->-$$Nest$fgetclosed(Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;)Z

    move-result v1

    if-nez v1, :cond_0

    instance-of v1, p1, Landroid/view/MotionEvent;

    if-eqz v1, :cond_0

    .line 643
    iget-object v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;->this$0:Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;

    move-object v2, p1

    check-cast v2, Landroid/view/MotionEvent;

    invoke-static {v1, v2}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;->-$$Nest$mhandle(Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 646
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;->finishInputEvent(Landroid/view/InputEvent;Z)V

    .line 647
    nop

    .line 648
    return-void

    .line 646
    :catchall_0
    move-exception v1

    invoke-virtual {p0, p1, v0}, Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer$1;->finishInputEvent(Landroid/view/InputEvent;Z)V

    .line 647
    throw v1
.end method
