.class Lcom/drivedeck/rear/Panel$4;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 504
    invoke-static {p0}, Lcom/drivedeck/rear/Panel;->-$$Nest$mstartRearGuard(Lcom/drivedeck/rear/Panel;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 500
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->updateHome()V

    .line 501
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgethomePolls(Lcom/drivedeck/rear/Panel;)I

    move-result v0

    rem-int/lit8 v0, v0, 0x5

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$mwatchLicense(Lcom/drivedeck/rear/Panel;)V

    .line 503
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgethomePolls(Lcom/drivedeck/rear/Panel;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fputhomePolls(Lcom/drivedeck/rear/Panel;I)V

    rem-int/lit8 v1, v1, 0x32

    if-nez v1, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->running:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->staging:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->rear:Lcom/drivedeck/rear/Screen;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetrearHomeRequested(Lcom/drivedeck/rear/Panel;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->keepAliveRunning()Z

    move-result v0

    if-nez v0, :cond_2

    .line 504
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    new-instance v2, Lcom/drivedeck/rear/Panel$4$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/drivedeck/rear/Panel$4$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Panel;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 505
    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$4;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x258

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 506
    return-void
.end method
