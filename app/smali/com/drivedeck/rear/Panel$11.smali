.class Lcom/drivedeck/rear/Panel$11;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lcom/drivedeck/rear/CastGpuView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->attach(Lcom/drivedeck/rear/Screen;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$screen:Lcom/drivedeck/rear/Screen;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/Screen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2710
    iput-object p2, p0, Lcom/drivedeck/rear/Panel$11;->val$screen:Lcom/drivedeck/rear/Screen;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public gone(Landroid/view/Surface;)V
    .locals 2

    .line 2717
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->pending:Landroid/view/Surface;

    if-eq p1, v0, :cond_0

    return-void

    .line 2718
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2719
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/drivedeck/rear/Panel;->pending:Landroid/view/Surface;

    .line 2720
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iput-object v0, p1, Lcom/drivedeck/rear/Panel;->surface:Landroid/view/Surface;

    .line 2721
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    const/4 v1, 0x0

    iput-boolean v1, p1, Lcom/drivedeck/rear/Panel;->tracking:Z

    .line 2722
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetframer(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/FramePicker;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 2723
    :cond_1
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetsaver(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/CastSaver;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetsaver(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/CastSaver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/drivedeck/rear/CastSaver;->ended()V

    .line 2724
    :cond_2
    return-void
.end method

.method public ready(Landroid/view/Surface;)V
    .locals 2

    .line 2712
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->rear:Lcom/drivedeck/rear/Screen;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$11;->val$screen:Lcom/drivedeck/rear/Screen;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2713
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    iput-object p1, v0, Lcom/drivedeck/rear/Panel;->pending:Landroid/view/Surface;

    .line 2714
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$11;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->openSurface()V

    .line 2715
    return-void

    .line 2712
    :cond_1
    :goto_0
    return-void
.end method
