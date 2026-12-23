.class public Lcom/drivedeck/rear/OpenLynk;
.super Landroid/app/Activity;
.source "OpenLynk.java"


# static fields
.field static final LYNK:Ljava/lang/String; = "com.lynkco.customer"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private openNormally(Ljava/lang/String;)V
    .locals 3

    .line 41
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 42
    if-eqz p1, :cond_0

    .line 43
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object v1

    .line 44
    const/high16 v2, 0x10000000

    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/drivedeck/rear/OpenLynk;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 47
    goto :goto_0

    .line 42
    :cond_0
    new-instance p1, Landroid/content/ActivityNotFoundException;

    invoke-direct {p1}, Landroid/content/ActivityNotFoundException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    :catch_0
    move-exception p1

    .line 46
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u5e94\u7528\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u5df2\u5b89\u88c5"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 48
    :goto_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->finish()V

    .line 49
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-drivedeck-rear-OpenLynk(ZLjava/lang/String;)V
    .locals 0

    .line 32
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->finish()V

    goto :goto_0

    .line 33
    :cond_0
    invoke-direct {p0, p2}, Lcom/drivedeck/rear/OpenLynk;->openNormally(Ljava/lang/String;)V

    .line 34
    :goto_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/drivedeck/rear/OpenLynk;->overridePendingTransition(II)V

    .line 35
    return-void
.end method

.method synthetic lambda$onCreate$1$com-drivedeck-rear-OpenLynk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 27
    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 28
    const-string v0, "com.lynkco.customer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 29
    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "hide"

    goto :goto_0

    :cond_0
    const-string v1, "show"

    :goto_0
    const-string v2, "lend"

    filled-new-array {v2, p2, v1}, [Ljava/lang/String;

    move-result-object p2

    const-string v1, "OK:lent"

    const-wide/16 v2, 0x1f40

    invoke-static {v0, v1, v2, v3, p2}, Lcom/drivedeck/rear/Shizuku;->helperUntil(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    .line 30
    :cond_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "take"

    filled-new-array {v1, p2, p1}, [Ljava/lang/String;

    move-result-object p2

    const-string v1, "OK:moved"

    const-wide/16 v2, 0xfa0

    invoke-static {v0, v1, v2, v3, p2}, Lcom/drivedeck/rear/Shizuku;->helperUntil(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    :goto_1
    const/4 p2, 0x1

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    .line 31
    :goto_2
    new-instance v0, Lcom/drivedeck/rear/OpenLynk$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Lcom/drivedeck/rear/OpenLynk$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/OpenLynk;ZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/OpenLynk;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 36
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 13
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 14
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 16
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/OpenLynk;->setContentView(Landroid/view/View;)V

    .line 17
    invoke-virtual {p0}, Lcom/drivedeck/rear/OpenLynk;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "app"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 18
    const-string v0, "com.lynkco.customer"

    if-nez p1, :cond_0

    move-object p1, v0

    .line 19
    :cond_0
    sget-object v1, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    .line 20
    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Lcom/drivedeck/rear/Panel;->castForShortcut(Ljava/lang/String;)Lcom/drivedeck/rear/ShellDisplay;

    move-result-object v1

    .line 21
    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    if-nez v1, :cond_2

    .line 22
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/OpenLynk;->openNormally(Ljava/lang/String;)V

    .line 23
    return-void

    .line 25
    :cond_2
    if-eqz v1, :cond_3

    iget v0, v1, Lcom/drivedeck/rear/ShellDisplay;->id:I

    goto :goto_1

    :cond_3
    const/4 v0, -0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 26
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/drivedeck/rear/OpenLynk$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/drivedeck/rear/OpenLynk$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/OpenLynk;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "open-cast-app"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 36
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 37
    return-void
.end method
