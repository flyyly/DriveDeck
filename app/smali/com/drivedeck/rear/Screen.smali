.class public Lcom/drivedeck/rear/Screen;
.super Landroid/app/Activity;
.source "Screen.java"


# instance fields
.field private wasOnRear:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private waitForRear(I)V
    .locals 4

    .line 20
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    if-nez v0, :cond_0

    goto :goto_1

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 22
    if-lez p1, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/Screen$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/Screen$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Screen;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 23
    :cond_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->finish()V

    .line 24
    :goto_0
    return-void

    .line 26
    :cond_2
    iput-boolean v1, p0, Lcom/drivedeck/rear/Screen;->wasOnRear:Z

    .line 27
    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Screen;->setShowWhenLocked(Z)V

    .line 28
    sget-object p1, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1, p0}, Lcom/drivedeck/rear/Panel;->attach(Lcom/drivedeck/rear/Screen;)V

    .line 29
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 30
    return-void

    .line 20
    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-drivedeck-rear-Screen()V
    .locals 1

    .line 17
    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/Screen;->waitForRear(I)V

    return-void
.end method

.method synthetic lambda$waitForRear$1$com-drivedeck-rear-Screen(I)V
    .locals 0

    .line 22
    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/Screen;->waitForRear(I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 42
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 35
    sget-object p1, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    .line 36
    iget-boolean v0, p0, Lcom/drivedeck/rear/Screen;->wasOnRear:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    iget-boolean p1, p1, Lcom/drivedeck/rear/Panel;->staging:Z

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Screen;->setShowWhenLocked(Z)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->finishAndRemoveTask()V

    .line 37
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 12
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 13
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 14
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 15
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x3

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 16
    sget-object p1, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->finish()V

    return-void

    .line 17
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/drivedeck/rear/Screen$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/Screen$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/Screen;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 18
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    sget-object v0, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearDestroyed(Landroid/app/Activity;Landroid/app/Activity;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 46
    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/drivedeck/rear/Screen;->wasOnRear:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 47
    :cond_0
    return-void
.end method
