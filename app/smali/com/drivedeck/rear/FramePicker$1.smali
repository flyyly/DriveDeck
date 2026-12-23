.class Lcom/drivedeck/rear/FramePicker$1;
.super Ljava/lang/Object;
.source "FramePicker.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/FramePicker;->show(FFFFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/FramePicker;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/FramePicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker$1;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 92
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$1;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetwindow(Lcom/drivedeck/rear/FramePicker;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$1;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {v0}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$fgetcallback(Lcom/drivedeck/rear/FramePicker;)Lcom/drivedeck/rear/FramePicker$Callback;

    move-result-object v0

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/drivedeck/rear/FramePicker$Callback;->surface(Landroid/view/Surface;)V

    :cond_0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker$1;->this$0:Lcom/drivedeck/rear/FramePicker;

    invoke-static {p1}, Lcom/drivedeck/rear/FramePicker;->-$$Nest$mcancel(Lcom/drivedeck/rear/FramePicker;)V

    return-void
.end method
