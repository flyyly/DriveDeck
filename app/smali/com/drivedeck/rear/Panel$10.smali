.class Lcom/drivedeck/rear/Panel$10;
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

    .line 2469
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2471
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetstaticWidget(Lcom/drivedeck/rear/Panel;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2472
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$mpublishStaticState(Lcom/drivedeck/rear/Panel;)V

    .line 2473
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$10;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x708

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2474
    return-void

    .line 2471
    :cond_1
    :goto_0
    return-void
.end method
