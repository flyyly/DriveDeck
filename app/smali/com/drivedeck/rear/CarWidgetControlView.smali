.class final Lcom/drivedeck/rear/CarWidgetControlView;
.super Landroid/widget/FrameLayout;
.source "CarWidgetControlView.java"


# instance fields
.field private final expired:Ljava/lang/Runnable;

.field private final expiry:Ljava/lang/Runnable;

.field private final gate:Lcom/drivedeck/rear/CarWidgetTouchGate;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 12
    new-instance p1, Lcom/drivedeck/rear/CarWidgetTouchGate;

    invoke-direct {p1}, Lcom/drivedeck/rear/CarWidgetTouchGate;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetControlView;->gate:Lcom/drivedeck/rear/CarWidgetTouchGate;

    .line 14
    new-instance p1, Lcom/drivedeck/rear/CarWidgetControlView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/CarWidgetControlView$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/CarWidgetControlView;)V

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expiry:Ljava/lang/Runnable;

    .line 17
    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expired:Ljava/lang/Runnable;

    .line 18
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CarWidgetControlView;->setFilterTouchesWhenObscured(Z)V

    .line 19
    const/high16 p1, 0x60000

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CarWidgetControlView;->setDescendantFocusability(I)V

    .line 20
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CarWidgetControlView;->setImportantForAccessibility(I)V

    .line 21
    return-void
.end method

.method private unlocked()Z
    .locals 2

    .line 23
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 24
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method disable()V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->gate:Lcom/drivedeck/rear/CarWidgetTouchGate;

    invoke-virtual {v0}, Lcom/drivedeck/rear/CarWidgetTouchGate;->disable()V

    .line 35
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expiry:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/CarWidgetControlView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 36
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->cancelPendingInputEvents()V

    .line 37
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expired:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 38
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 40
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v8, v2

    goto :goto_0

    :cond_0
    move v8, v1

    .line 41
    :goto_0
    iget-object v3, p0, Lcom/drivedeck/rear/CarWidgetControlView;->gate:Lcom/drivedeck/rear/CarWidgetTouchGate;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-direct {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->unlocked()Z

    move-result v6

    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    move v7, v2

    goto :goto_1

    :cond_1
    move v7, v1

    :goto_1
    invoke-virtual/range {v3 .. v8}, Lcom/drivedeck/rear/CarWidgetTouchGate;->allows(JZZZ)Z

    move-result v0

    if-nez v0, :cond_2

    .line 42
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->disable()V

    .line 43
    return v2

    .line 45
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-eq v0, v2, :cond_3

    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->disable()V

    return v2

    .line 46
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method enableTouch()Z
    .locals 3

    .line 27
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->unlocked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->gate:Lcom/drivedeck/rear/CarWidgetTouchGate;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/CarWidgetTouchGate;->enable(J)V

    .line 29
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expiry:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/CarWidgetControlView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 30
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetControlView;->expiry:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7530

    invoke-virtual {p0, v0, v1, v2}, Lcom/drivedeck/rear/CarWidgetControlView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 31
    const/4 v0, 0x1

    return v0

    .line 27
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->disable()V

    .line 54
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 55
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    .line 50
    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetControlView;->disable()V

    .line 51
    :cond_0
    return-void
.end method
