.class Lcom/drivedeck/rear/ControlPager$1;
.super Ljava/lang/Object;
.source "ControlPager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/ControlPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/ControlPager;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/ControlPager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$1;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$1;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$1;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->getWindowVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$1;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {v0}, Lcom/drivedeck/rear/ControlPager;->access$000(Lcom/drivedeck/rear/ControlPager;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    .line 48
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$1;->this$0:Lcom/drivedeck/rear/ControlPager;

    const-wide/16 v1, 0x2ee0

    invoke-virtual {v0, p0, v1, v2}, Lcom/drivedeck/rear/ControlPager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 49
    return-void

    .line 46
    :cond_1
    :goto_0
    return-void
.end method
