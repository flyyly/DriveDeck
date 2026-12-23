.class Lcom/drivedeck/rear/TouchLock$1;
.super Ljava/lang/Object;
.source "TouchLock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/TouchLock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/TouchLock;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/TouchLock;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 32
    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetheld(Lcom/drivedeck/rear/TouchLock;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 33
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetfresh(Lcom/drivedeck/rear/TouchLock;)Ljava/util/function/BooleanSupplier;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-nez v0, :cond_2

    .line 34
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v2}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetdownAt(Lcom/drivedeck/rear/TouchLock;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x866

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetmain(Lcom/drivedeck/rear/TouchLock;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 35
    :cond_1
    return-void

    .line 37
    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetview(Lcom/drivedeck/rear/TouchLock;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 38
    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fgetpin(Lcom/drivedeck/rear/TouchLock;)Ljava/util/function/BooleanSupplier;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-static {v0, v1}, Lcom/drivedeck/rear/TouchLock;->-$$Nest$fputheld(Lcom/drivedeck/rear/TouchLock;Z)V

    goto :goto_0

    .line 39
    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/TouchLock$1;->this$0:Lcom/drivedeck/rear/TouchLock;

    invoke-virtual {v0}, Lcom/drivedeck/rear/TouchLock;->unlock()V

    .line 40
    :goto_0
    return-void
.end method
