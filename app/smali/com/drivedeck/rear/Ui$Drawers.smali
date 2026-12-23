.class final Lcom/drivedeck/rear/Ui$Drawers;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawers"
.end annotation


# instance fields
.field final root:Landroid/widget/FrameLayout;

.field final scrim:Landroid/view/View;

.field final stack:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/Ui$Drawer;",
            ">;"
        }
    .end annotation
.end field

.field final ui:Lcom/drivedeck/rear/Ui;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Ui;Landroid/widget/FrameLayout;)V
    .locals 2

    .line 380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    .line 381
    iput-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$Drawers;->root:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/view/View;

    iget-object p1, p1, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    const/high16 v0, -0x5a000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 382
    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    new-instance v0, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/Ui$Drawers;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    return-void
.end method


# virtual methods
.method close(Lcom/drivedeck/rear/Ui$Drawer;)V
    .locals 4

    .line 394
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 395
    :cond_0
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Drawers;->hideKeyboard(Landroid/view/View;)V

    .line 396
    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui$Drawer;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui$Drawer;->getWidth()I

    move-result v1

    neg-int v1, v1

    iget-object v2, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {v2, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Ui$Drawers;Lcom/drivedeck/rear/Ui$Drawer;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 397
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/Ui$Drawers;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 398
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Drawers;->top()Lcom/drivedeck/rear/Ui$Drawer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/drivedeck/rear/Ui$Drawer;->bringToFront()V

    .line 399
    :goto_0
    iget-object v0, p1, Lcom/drivedeck/rear/Ui$Drawer;->onClose:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lcom/drivedeck/rear/Ui$Drawer;->onClose:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 400
    :cond_2
    return-void
.end method

.method closeAll()V
    .locals 1

    .line 402
    nop

    :goto_0
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Drawers;->top()Lcom/drivedeck/rear/Ui$Drawer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui$Drawers;->close(Lcom/drivedeck/rear/Ui$Drawer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method closeTop()V
    .locals 1

    .line 401
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Drawers;->top()Lcom/drivedeck/rear/Ui$Drawer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui$Drawers;->close(Lcom/drivedeck/rear/Ui$Drawer;)V

    :cond_0
    return-void
.end method

.method hideKeyboard(Landroid/view/View;)V
    .locals 3

    .line 404
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    iget-object v0, v0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 405
    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 406
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 407
    :cond_1
    return-void
.end method

.method synthetic lambda$close$1$com-drivedeck-rear-Ui$Drawers(Lcom/drivedeck/rear/Ui$Drawer;)V
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$close$2$com-drivedeck-rear-Ui$Drawers()V
    .locals 2

    .line 397
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-drivedeck-rear-Ui$Drawers(Landroid/view/View;)V
    .locals 0

    .line 382
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Drawers;->closeTop()V

    return-void
.end method

.method open()Z
    .locals 1

    .line 384
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method show(Lcom/drivedeck/rear/Ui$Drawer;)V
    .locals 5

    .line 387
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    iget v1, p1, Lcom/drivedeck/rear/Ui$Drawer;->widthDp:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    const/high16 v2, 0x42200000    # 40.0f

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    iget-object v1, v1, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_0
    iget-object v3, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    invoke-virtual {v3, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 388
    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const v4, 0x800003

    invoke-direct {v2, v0, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui$Drawer;->bringToFront()V

    .line 390
    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->scrim:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 391
    neg-int v0, v0

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->ui:Lcom/drivedeck/rear/Ui;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/Ui$Drawer;->setTranslationX(F)V

    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui$Drawer;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x118

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 392
    return-void
.end method

.method top()Lcom/drivedeck/rear/Ui$Drawer;
    .locals 2

    .line 385
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers;->stack:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/drivedeck/rear/Ui$Drawer;

    :goto_0
    return-object v0
.end method
