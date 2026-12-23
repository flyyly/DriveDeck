.class public final Lcom/drivedeck/rear/DebugControl;
.super Landroid/content/BroadcastReceiver;
.source "DebugControl.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.drivedeck.app.DEBUG"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0([Ljava/lang/String;Lcom/drivedeck/rear/Panel;Landroid/content/Intent;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 36
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Panel;->handleDebugCommand(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, p0, p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 38
    return-void

    .line 37
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 20
    if-eqz p2, :cond_5

    const-string p1, "com.drivedeck.app.DEBUG"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_3

    .line 23
    :cond_0
    sget-object p1, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    .line 24
    if-eqz p1, :cond_4

    iget-boolean v0, p1, Lcom/drivedeck/rear/Panel;->closed:Z

    if-eqz v0, :cond_1

    goto :goto_2

    .line 30
    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_2

    .line 31
    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Panel;->handleDebugCommand(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 33
    :cond_2
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    .line 34
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 35
    iget-object v0, p1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/drivedeck/rear/DebugControl$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1, p2, v2}, Lcom/drivedeck/rear/DebugControl$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;Lcom/drivedeck/rear/Panel;Landroid/content/Intent;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 39
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3

    invoke-virtual {v2, v3, v4, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 40
    :goto_0
    const/4 p1, 0x0

    aget-object p2, v1, p1

    if-nez p2, :cond_3

    const-string p1, "{\"ok\":false,\"error\":\"timeout\"}"

    goto :goto_1

    :cond_3
    aget-object p1, v1, p1

    .line 42
    :goto_1
    const/16 p2, 0xc8

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/DebugControl;->setResultCode(I)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/DebugControl;->setResultData(Ljava/lang/String;)V

    .line 44
    const-string p2, "LynxDebug"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    return-void

    .line 25
    :cond_4
    :goto_2
    const/16 p1, 0x194

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/DebugControl;->setResultCode(I)V

    .line 26
    const-string p1, "{\"ok\":false,\"error\":\"DriveDeck panel is not running\"}"

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/DebugControl;->setResultData(Ljava/lang/String;)V

    .line 27
    return-void

    .line 20
    :cond_5
    :goto_3
    return-void
.end method
