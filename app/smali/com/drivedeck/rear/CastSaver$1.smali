.class Lcom/drivedeck/rear/CastSaver$1;
.super Ljava/lang/Object;
.source "CastSaver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CastSaver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/CastSaver;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/CastSaver;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 39
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v0}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetwokenAt(Lcom/drivedeck/rear/CastSaver;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v4, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v4}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetwokenAt(Lcom/drivedeck/rear/CastSaver;)J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 41
    iget-object v4, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v4}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/CastSaver;)Lcom/drivedeck/rear/Panel;

    move-result-object v4

    iget-object v4, v4, Lcom/drivedeck/rear/Panel;->video:Lcom/drivedeck/rear/CastGpuView;

    .line 42
    const-string v5, "DriveDeckSaver"

    if-eqz v4, :cond_1

    iget-wide v6, v4, Lcom/drivedeck/rear/CastGpuView;->frames:J

    iget-object v8, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v8}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetframesThen(Lcom/drivedeck/rear/CastSaver;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_1

    .line 43
    iget-object v4, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    iput-wide v0, v4, Lcom/drivedeck/rear/CastSaver;->lastWakeMs:J

    .line 44
    iget-object v4, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v4, v2, v3}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fputwokenAt(Lcom/drivedeck/rear/CastSaver;J)V

    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "picture back after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    return-void

    .line 49
    :cond_1
    const/4 v2, 0x1

    if-eqz v4, :cond_2

    iget-object v3, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v3}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetlooks(Lcom/drivedeck/rear/CastSaver;)I

    move-result v6

    add-int/2addr v6, v2

    invoke-static {v3, v6}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fputlooks(Lcom/drivedeck/rear/CastSaver;I)V

    rem-int/lit8 v6, v6, 0x8

    if-nez v6, :cond_2

    invoke-virtual {v4}, Lcom/drivedeck/rear/CastGpuView;->lookForFrame()V

    .line 50
    :cond_2
    iget-object v3, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v3}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetlooks(Lcom/drivedeck/rear/CastSaver;)I

    move-result v3

    rem-int/lit8 v3, v3, 0x64

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v3}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/CastSaver;)Lcom/drivedeck/rear/Panel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/drivedeck/rear/Panel;->castDraws()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 51
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no new picture after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, connecting again"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v0}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/CastSaver;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->drawCast(Z)V

    .line 53
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v0}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetpanel(Lcom/drivedeck/rear/CastSaver;)Lcom/drivedeck/rear/Panel;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/drivedeck/rear/Panel;->drawCast(Z)V

    .line 55
    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver$1;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {v0}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$fgetmain(Lcom/drivedeck/rear/CastSaver;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 56
    return-void
.end method
