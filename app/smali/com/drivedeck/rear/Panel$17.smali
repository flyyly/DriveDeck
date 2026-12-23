.class Lcom/drivedeck/rear/Panel$17;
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

    .line 3005
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3007
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3008
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    const-string v1, "state"

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->uiCommand(Ljava/lang/String;)V

    .line 3009
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v1, v1, Lcom/drivedeck/rear/Panel;->popupCast:Z

    if-eqz v1, :cond_1

    const-wide/16 v1, 0x7d0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->staticView:Lcom/drivedeck/rear/StaticView;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$17;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->staticView:Lcom/drivedeck/rear/StaticView;

    invoke-virtual {v1}, Lcom/drivedeck/rear/StaticView;->offline()Z

    move-result v1

    if-eqz v1, :cond_2

    const-wide/16 v1, 0x5dc

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x3a98

    :goto_0
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3010
    return-void
.end method
