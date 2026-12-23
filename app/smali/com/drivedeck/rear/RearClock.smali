.class final Lcom/drivedeck/rear/RearClock;
.super Landroid/widget/TextClock;
.source "RearClock.java"


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/drivedeck/rear/Panel;)V
    .locals 3

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V

    .line 16
    invoke-virtual {p0}, Lcom/drivedeck/rear/RearClock;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p1, v0

    .line 17
    const-string v0, "HH:mm"

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    .line 18
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    .line 19
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setTextColor(I)V

    .line 20
    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/drivedeck/rear/RearClock;->setTextSize(IF)V

    .line 21
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setSingleLine(Z)V

    .line 22
    const/16 v2, 0x11

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/RearClock;->setGravity(I)V

    .line 23
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, v2, v0}, Lcom/drivedeck/rear/RearClock;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 24
    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/RearClock;->setIncludeFontPadding(Z)V

    .line 25
    const v0, 0x3fd9999a    # 1.7f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setMinHeight(I)V

    .line 26
    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 27
    invoke-virtual {p0, v0, v1, v0, v1}, Lcom/drivedeck/rear/RearClock;->setPadding(IIII)V

    .line 28
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 29
    const/high16 v1, 0x78000000

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 30
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 31
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 32
    new-instance v0, Lcom/drivedeck/rear/RearClock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/drivedeck/rear/RearClock$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Panel;)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    new-instance p2, Lcom/drivedeck/rear/RearClock$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lcom/drivedeck/rear/RearClock$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/RearClock;F)V

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/RearClock;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 41
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/drivedeck/rear/Panel;Landroid/view/View;)V
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel;->clockHome()V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$1$com-drivedeck-rear-RearClock(FLandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 34
    invoke-virtual {p3}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p2

    .line 35
    invoke-virtual {p0}, Lcom/drivedeck/rear/RearClock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 36
    const/4 v1, 0x0

    if-nez p2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    :goto_0
    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 37
    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v1

    :goto_1
    const p2, 0x3fe66666    # 1.8f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v1, p1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 38
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/RearClock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    return-object p3
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .line 44
    invoke-super {p0, p1}, Landroid/widget/TextClock;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 45
    invoke-virtual {p0}, Lcom/drivedeck/rear/RearClock;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u8fd4\u56de\u80cc\u5c4f\u4e3b\u9875"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 46
    return-void
.end method
