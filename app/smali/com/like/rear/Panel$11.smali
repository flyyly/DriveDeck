.class Lcom/like/rear/Panel$11;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Lcom/like/rear/CastGpuView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/like/rear/Panel;->attach(Lcom/like/rear/Screen;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/like/rear/Panel;

.field final synthetic val$screen:Lcom/like/rear/Screen;


# direct methods
.method constructor <init>(Lcom/like/rear/Panel;Lcom/like/rear/Screen;)V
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
    iput-object p2, p0, Lcom/like/rear/Panel$11;->val$screen:Lcom/like/rear/Screen;

    iput-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public gone(Landroid/view/Surface;)V
    .locals 2

    .line 2717
    iget-object v0, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    if-eq p1, v0, :cond_0

    return-void

    .line 2718
    :cond_0
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object p1, p1, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2719
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    .line 2720
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iput-object v0, p1, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    .line 2721
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    const/4 v1, 0x0

    iput-boolean v1, p1, Lcom/like/rear/Panel;->tracking:Z

    .line 2722
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object p1, p1, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    invoke-static {p1}, Lcom/like/rear/Panel;->-$$Nest$fgetframer(Lcom/like/rear/Panel;)Lcom/like/rear/FramePicker;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object p1, p1, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    invoke-virtual {p1, v0}, Lcom/like/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 2723
    :cond_1
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    invoke-static {p1}, Lcom/like/rear/Panel;->-$$Nest$fgetsaver(Lcom/like/rear/Panel;)Lcom/like/rear/CastSaver;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    invoke-static {p1}, Lcom/like/rear/Panel;->-$$Nest$fgetsaver(Lcom/like/rear/Panel;)Lcom/like/rear/CastSaver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/like/rear/CastSaver;->ended()V

    .line 2724
    :cond_2
    return-void
.end method

.method public ready(Landroid/view/Surface;)V
    .locals 2

    .line 2712
    iget-object v0, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-boolean v0, v0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    iget-object v1, p0, Lcom/like/rear/Panel$11;->val$screen:Lcom/like/rear/Screen;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2713
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    iput-object p1, v0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    .line 2714
    iget-object p1, p0, Lcom/like/rear/Panel$11;->this$0:Lcom/like/rear/Panel;

    invoke-virtual {p1}, Lcom/like/rear/Panel;->openSurface()V

    .line 2715
    return-void

    .line 2712
    :cond_1
    :goto_0
    return-void
.end method
