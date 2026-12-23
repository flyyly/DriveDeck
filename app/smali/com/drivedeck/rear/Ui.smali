.class final Lcom/drivedeck/rear/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Ui$Toggle;,
        Lcom/drivedeck/rear/Ui$Seg;,
        Lcom/drivedeck/rear/Ui$Flow;,
        Lcom/drivedeck/rear/Ui$Modal;,
        Lcom/drivedeck/rear/Ui$Choice;,
        Lcom/drivedeck/rear/Ui$Drawer;,
        Lcom/drivedeck/rear/Ui$Drawers;
    }
.end annotation


# static fields
.field static final ACCENT:I = -0x1fcfd5

.field static final ACCENT_SOFT:I = 0x22e0302b

.field static final BAD:I = -0xfa8b2

.field static final BAD_SOFT:I = 0x18f0574e

.field static final BG:I = -0x1000000

.field static final BOLD:Landroid/graphics/Typeface;

.field static final DANGER:I = 0x2

.field static final DIM:I = -0xa7a7a3

.field static final LIGHT:Landroid/graphics/Typeface;

.field static final LINE:I = -0xe1e1df

.field static final MEDIUM:Landroid/graphics/Typeface;

.field static final MONO:Landroid/graphics/Typeface;

.field static final MUTED:I = -0x72726e

.field static final NORMAL:I = 0x0

.field static final OK:I = -0x121217

.field static final ON_ACCENT:I = -0x1

.field static final ON_PRIMARY:I = -0xf4f4f4

.field static final PANEL:I = -0xf2f2f2

.field static final PANEL2:I = -0xeaeae9

.field static final PANEL3:I = -0xd9d9d7

.field static final PRIMARY:I = 0x1

.field static final PRIMARY_BG:I = -0x121217

.field static final R:I = 0x6

.field static final R_SM:I = 0x4

.field static final TEXT:I = -0x121217

.field private static final TOAST_TAG:I = 0x5747

.field static final WARN:I = -0x164db4

.field static final WARN_SOFT:I = 0x18e9b24c


# instance fields
.field final c:Landroid/content/Context;

.field private final density:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 45
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/Ui;->MEDIUM:Landroid/graphics/Typeface;

    .line 46
    const-string v0, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/Ui;->BOLD:Landroid/graphics/Typeface;

    .line 47
    const-string v0, "sans-serif-light"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/Ui;->LIGHT:Landroid/graphics/Typeface;

    .line 48
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    sput-object v0, Lcom/drivedeck/rear/Ui;->MONO:Landroid/graphics/Typeface;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/drivedeck/rear/Ui;->density:F

    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 113
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$chip$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$drawer$7(Lcom/drivedeck/rear/Ui$Drawers;Lcom/drivedeck/rear/Ui$Drawer;)V
    .locals 0

    .line 411
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui$Drawers;->close(Lcom/drivedeck/rear/Ui$Drawer;)V

    return-void
.end method

.method static synthetic lambda$iconButton$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 126
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$modal$4(Lcom/drivedeck/rear/Ui$Choice;Lcom/drivedeck/rear/Ui$Modal;Landroid/view/View;)V
    .locals 0

    .line 328
    iget-object p0, p0, Lcom/drivedeck/rear/Ui$Choice;->click:Ljava/util/function/BooleanSupplier;

    invoke-interface {p0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui$Modal;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$option$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 260
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$toast$5(Landroid/view/ViewGroup;Landroid/widget/TextView;)V
    .locals 0

    .line 354
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$toast$6(Landroid/widget/TextView;Landroid/view/ViewGroup;)V
    .locals 3

    .line 354
    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1, p0}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda7;-><init>(Landroid/view/ViewGroup;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method


# virtual methods
.method add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 85
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    return-void
.end method

.method addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 2

    .line 89
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    return-void
.end method

.method area(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 2

    .line 153
    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Ui;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setMinLines(I)V

    const p2, 0x800033

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setGravity(I)V

    .line 154
    const p2, 0x20001

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 p2, 0x41900000    # 18.0f

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p1, p3, v1, p2, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 155
    return-object p1
.end method

.method badge(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 141
    const/high16 v0, 0x41600000    # 14.0f

    const v1, -0x72726e

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x0

    const/high16 v1, 0x40800000    # 4.0f

    const v2, -0xeaeae9

    invoke-virtual {p0, v2, v0, v1}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .locals 0

    .line 71
    invoke-virtual {p0, p1, p2, p3}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    sget-object p2, Lcom/drivedeck/rear/Ui;->BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object p1
.end method

.method button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1

    .line 116
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/drivedeck/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 8

    .line 107
    const v0, -0x121217

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    const v3, -0xf4f4f4

    goto :goto_0

    :cond_0
    if-ne p2, v1, :cond_1

    const v3, -0xfa8b2

    goto :goto_0

    :cond_1
    move v3, v0

    .line 108
    :goto_0
    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {p0, p1, v4, v3}, Lcom/drivedeck/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 v4, 0x11

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 109
    const/high16 v4, 0x42500000    # 52.0f

    invoke-virtual {p0, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/high16 v4, 0x41c00000    # 24.0f

    const/high16 v5, 0x41a00000    # 20.0f

    if-nez p3, :cond_2

    move v6, v4

    goto :goto_1

    :cond_2
    move v6, v5

    :goto_1
    invoke-virtual {p0, v6}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v6

    invoke-virtual {p0, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {p1, v6, v7, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    const/high16 v4, 0x40800000    # 4.0f

    if-ne p2, v2, :cond_3

    invoke-virtual {p0, v0, v7, v4}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_3

    :cond_3
    if-ne p2, v1, :cond_4

    const p2, 0x55f0574e

    goto :goto_2

    :cond_4
    const p2, -0xd9d9d7

    :goto_2
    invoke-virtual {p0, v7, p2, v4}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    :goto_3
    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 111
    if-eqz p3, :cond_5

    invoke-virtual {p0, p3, v3}, Lcom/drivedeck/rear/Ui;->icon(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, v5}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    invoke-virtual {p0, v5}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p2, v7, v7, p3, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41000000    # 8.0f

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 112
    :cond_5
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 113
    if-eqz p4, :cond_6

    new-instance p2, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    :cond_6
    return-object p1
.end method

.method card()Landroid/widget/LinearLayout;
    .locals 4

    .line 91
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0xe1e1df

    const/high16 v2, 0x40c00000    # 6.0f

    const v3, -0xf2f2f2

    invoke-virtual {p0, v3, v1, v2}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method chip(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 133
    const v0, -0x121217

    if-eqz p2, :cond_0

    const v1, -0xf4f4f4

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {p0, p1, v2, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 134
    const/high16 v3, 0x42180000    # 38.0f

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 135
    const/high16 v2, 0x40800000    # 4.0f

    if-eqz p2, :cond_1

    invoke-virtual {p0, v0, v4, v2}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_1

    :cond_1
    const p2, -0xd9d9d7

    invoke-virtual {p0, v4, p2, v2}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    :goto_1
    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    if-eqz p3, :cond_2

    new-instance p2, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda2;

    invoke-direct {p2, p3}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    :cond_2
    return-object p1
.end method

.method col()Landroid/widget/LinearLayout;
    .locals 2

    .line 77
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method dp(F)I
    .locals 1

    .line 54
    iget v0, p0, Lcom/drivedeck/rear/Ui;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method drawer(Ljava/lang/String;ILcom/drivedeck/rear/Ui$Drawers;)Lcom/drivedeck/rear/Ui$Drawer;
    .locals 2

    .line 410
    new-instance v0, Lcom/drivedeck/rear/Ui$Drawer;

    invoke-direct {v0, p0, p1, p2}, Lcom/drivedeck/rear/Ui$Drawer;-><init>(Lcom/drivedeck/rear/Ui;Ljava/lang/String;I)V

    .line 411
    new-instance p1, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda4;

    invoke-direct {p1, p3, v0}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/Ui$Drawers;Lcom/drivedeck/rear/Ui$Drawer;)V

    const-string p2, "close"

    const-string p3, "\u5173\u95ed"

    invoke-virtual {p0, p2, p3, p1}, Lcom/drivedeck/rear/Ui;->iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/ImageView;

    move-result-object p1

    .line 412
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42300000    # 44.0f

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    invoke-direct {p2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object p3, v0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    return-object v0
.end method

.method drawerBody(Lcom/drivedeck/rear/Ui$Drawer;)Landroid/widget/LinearLayout;
    .locals 6

    .line 421
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 422
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {p0, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {p0, v5}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    iget-object p1, p1, Lcom/drivedeck/rear/Ui$Drawer;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method enable(Landroid/view/View;Z)V
    .locals 0

    .line 119
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p2, 0x3ecccccd    # 0.4f

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 3

    .line 147
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const v2, -0x121217

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0xa7a7a3

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 148
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x42600000    # 56.0f

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setMinHeight(I)V

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    invoke-virtual {v0, p1, v2, v1, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 149
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui;->fieldBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 150
    return-object v0
.end method

.method fieldBackground()Landroid/graphics/drawable/Drawable;
    .locals 5

    .line 159
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 160
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0xeaeae9

    const v3, -0x72726e

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {p0, v2, v3, v4}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 161
    const/4 v1, 0x0

    new-array v1, v1, [I

    const v3, -0xe1e1df

    invoke-virtual {p0, v2, v3, v4}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 162
    return-object v0
.end method

.method flow(I)Lcom/drivedeck/rear/Ui$Flow;
    .locals 3

    .line 297
    new-instance v0, Lcom/drivedeck/rear/Ui$Flow;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lcom/drivedeck/rear/Ui$Flow;-><init>(Landroid/content/Context;II)V

    return-object v0
.end method

.method headerInsert(Lcom/drivedeck/rear/Ui$Drawer;Landroid/view/View;I)V
    .locals 2

    .line 417
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object p3, p1, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    iget-object p1, p1, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p3, p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 418
    return-void
.end method

.method hline()Landroid/view/View;
    .locals 2

    .line 80
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, -0xe1e1df

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-object v0
.end method

.method icon(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 96
    iget-object v0, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ic_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 97
    iget-object v0, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    return-object p1
.end method

.method iconButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/ImageView;
    .locals 4

    .line 123
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, -0x121217

    invoke-virtual {p0, p1, v1}, Lcom/drivedeck/rear/Ui;->icon(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 124
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 125
    const p1, -0xd9d9d7

    const/high16 v1, 0x40800000    # 4.0f

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1, v1}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 126
    if-eqz p3, :cond_0

    new-instance p1, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42300000    # 44.0f

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    return-object v0
.end method

.method image(Ljava/lang/String;II)Landroid/widget/ImageView;
    .locals 2

    .line 100
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Ui;->icon(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p3

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 145
    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0x72726e

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3cf5c28f    # 0.03f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method line(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 1

    .line 75
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object p1
.end method

.method lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 81
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .locals 0

    .line 70
    invoke-virtual {p0, p1, p2, p3}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    sget-object p2, Lcom/drivedeck/rear/Ui;->MEDIUM:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object p1
.end method

.method varargs modal(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;I[Lcom/drivedeck/rear/Ui$Choice;)Lcom/drivedeck/rear/Ui$Modal;
    .locals 16

    .line 314
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p4

    move-object/from16 v3, p5

    new-instance v4, Lcom/drivedeck/rear/Ui$Modal;

    invoke-direct {v4}, Lcom/drivedeck/rear/Ui$Modal;-><init>()V

    .line 315
    new-instance v5, Landroid/app/Dialog;

    move-object/from16 v6, p1

    invoke-direct {v5, v6}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v5, v4, Lcom/drivedeck/rear/Ui$Modal;->dialog:Landroid/app/Dialog;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 316
    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v4, Lcom/drivedeck/rear/Ui$Modal;->box:Landroid/widget/LinearLayout;

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-virtual {v0, v7}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v8

    invoke-virtual {v0, v7}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v9

    invoke-virtual {v0, v7}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v7

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-virtual {v0, v10}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v10

    invoke-virtual {v6, v8, v9, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v7, -0xd9d9d7

    const/high16 v8, 0x40c00000    # 6.0f

    const v9, -0xf2f2f2

    invoke-virtual {v0, v9, v7, v8}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    const v7, -0x121217

    const/high16 v8, 0x41b00000    # 22.0f

    move-object/from16 v9, p2

    invoke-virtual {v0, v9, v8, v7}, Lcom/drivedeck/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v4, Lcom/drivedeck/rear/Ui$Modal;->title:Landroid/widget/TextView;

    iget-object v7, v4, Lcom/drivedeck/rear/Ui$Modal;->title:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    iput-object v7, v4, Lcom/drivedeck/rear/Ui$Modal;->body:Landroid/widget/LinearLayout;

    .line 319
    instance-of v9, v1, Ljava/lang/CharSequence;

    const/4 v10, -0x2

    const/4 v11, -0x1

    if-eqz v9, :cond_0

    move-object v9, v1

    check-cast v9, Ljava/lang/CharSequence;

    const/high16 v12, 0x41900000    # 18.0f

    const v13, -0x72726e

    invoke-virtual {v0, v9, v12, v13}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v9

    const/4 v12, 0x0

    const v13, 0x3fa66666    # 1.3f

    invoke-virtual {v9, v12, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 320
    :cond_0
    instance-of v9, v1, Landroid/view/View;

    if-eqz v9, :cond_1

    move-object v9, v1

    check-cast v9, Landroid/view/View;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    :cond_1
    :goto_0
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v9, v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v0, v12}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 323
    instance-of v12, v1, Landroid/widget/ListView;

    if-nez v12, :cond_3

    instance-of v12, v1, Landroid/widget/ScrollView;

    if-nez v12, :cond_3

    instance-of v12, v1, Landroid/view/View;

    if-eqz v12, :cond_2

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v12, "fixed"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 324
    :cond_2
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v12, v0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v1, v12}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v6, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 323
    :cond_3
    :goto_1
    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v4, Lcom/drivedeck/rear/Ui$Modal;->buttons:Landroid/widget/LinearLayout;

    const v7, 0x800015

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 326
    array-length v7, v3

    move v9, v13

    :goto_3
    if-ge v9, v7, :cond_4

    aget-object v12, v3, v9

    .line 327
    iget-object v14, v12, Lcom/drivedeck/rear/Ui$Choice;->label:Ljava/lang/String;

    iget v15, v12, Lcom/drivedeck/rear/Ui$Choice;->style:I

    const/4 v13, 0x0

    invoke-virtual {v0, v14, v15, v13}, Lcom/drivedeck/rear/Ui;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v13

    const/high16 v14, 0x42600000    # 56.0f

    invoke-virtual {v0, v14}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 328
    new-instance v14, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;

    invoke-direct {v14, v12, v4}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/Ui$Choice;Lcom/drivedeck/rear/Ui$Modal;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 329
    iget-object v12, v4, Lcom/drivedeck/rear/Ui$Modal;->choices:Ljava/util/List;

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0xc

    invoke-virtual {v0, v1, v13, v12}, Lcom/drivedeck/rear/Ui;->addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 326
    add-int/lit8 v9, v9, 0x1

    const/4 v13, 0x0

    goto :goto_3

    .line 331
    :cond_4
    array-length v3, v3

    if-lez v3, :cond_5

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v6, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    :cond_5
    invoke-virtual {v5, v6}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 333
    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 334
    if-eqz v1, :cond_7

    .line 335
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 336
    iget-object v3, v0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 337
    const/high16 v6, 0x42000000    # 32.0f

    invoke-virtual {v0, v6}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v6

    sub-int/2addr v3, v6

    if-lez v2, :cond_6

    int-to-float v2, v2

    goto :goto_4

    :cond_6
    const/high16 v2, 0x44200000    # 640.0f

    :goto_4
    invoke-virtual {v0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0, v10}, Landroid/view/Window;->setLayout(II)V

    .line 338
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v0}, Landroid/view/Window;->setDimAmount(F)V

    const/4 v0, 0x2

    invoke-virtual {v1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 339
    const/16 v0, 0x13

    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 341
    :cond_7
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    .line 342
    return-object v4
.end method

.method mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .locals 0

    .line 73
    invoke-virtual {p0, p1, p2, p3}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    sget-object p2, Lcom/drivedeck/rear/Ui;->MONO:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p2, 0x3dcccccd    # 0.1f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAllCaps(Z)V

    return-object p1
.end method

.method note(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 170
    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0x72726e

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x0

    const/high16 v1, 0x40800000    # 4.0f

    const v2, -0xeaeae9

    invoke-virtual {p0, v2, v0, v1}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 8

    .line 247
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 248
    const v2, -0x121217

    const/high16 v3, 0x40800000    # 4.0f

    const/4 v4, 0x0

    const v5, -0xeaeae9

    if-eqz p3, :cond_0

    invoke-virtual {p0, v5, v2, v3}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v5, v4, v3}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    :goto_0
    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 249
    new-instance v3, Lcom/drivedeck/rear/Ui$1;

    iget-object v5, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v3, p0, v5, p3}, Lcom/drivedeck/rear/Ui$1;-><init>(Lcom/drivedeck/rear/Ui;Landroid/content/Context;Z)V

    .line 256
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-virtual {p0, v6}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p0, p1, v1, v2}, Lcom/drivedeck/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/high16 v1, 0x41700000    # 15.0f

    const v2, -0x72726e

    invoke-virtual {p0, p2, v1, v2}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    :cond_1
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v4, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    if-eqz p4, :cond_2

    new-instance p2, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda3;

    invoke-direct {p2, p4}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    :cond_2
    if-eqz p3, :cond_3

    const-string p2, "\uff0c\u5df2\u9009\u62e9"

    goto :goto_1

    :cond_3
    const-string p2, ""

    :goto_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 262
    return-object v0
.end method

.method press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 64
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x30ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    if-nez p1, :cond_0

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-direct {v0, v1, p1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method round(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 59
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 60
    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    const/4 p3, 0x1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 3

    .line 78
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    return-object v0
.end method

.method screenHeightDp()I
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    return v0
.end method

.method screenWidthDp()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    return v0
.end method

.method seg([Ljava/lang/String;ILcom/drivedeck/rear/Ui$Seg$Listener;)Lcom/drivedeck/rear/Ui$Seg;
    .locals 1

    .line 243
    new-instance v0, Lcom/drivedeck/rear/Ui$Seg;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/drivedeck/rear/Ui$Seg;-><init>(Lcom/drivedeck/rear/Ui;[Ljava/lang/String;ILcom/drivedeck/rear/Ui$Seg$Listener;)V

    return-object v0
.end method

.method small(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 3

    .line 118
    const/high16 v0, 0x42380000    # 46.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    sub-int/2addr v2, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method spacer()Landroid/view/View;
    .locals 5

    .line 79
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method sub(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 172
    const/high16 v0, 0x41700000    # 15.0f

    const v1, -0x72726e

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object p1
.end method

.method text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .locals 2

    .line 68
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 6

    .line 348
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 349
    const/16 v0, 0x5747

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 350
    :cond_0
    const/high16 v1, 0x41700000    # 15.0f

    const v2, -0x121217

    invoke-virtual {p0, p2, v1, v2}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/16 v0, 0x11

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x44340000    # 720.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 351
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v4, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    const v0, -0xcfcfcc

    const/high16 v2, 0x40800000    # 4.0f

    const v4, -0xe5e5e4

    invoke-virtual {p0, v4, v0, v2}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setElevation(F)V

    .line 352
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x42dc0000    # 110.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v2, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {p0, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 353
    invoke-virtual {p1, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 354
    new-instance v0, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda5;

    invoke-direct {v0, v1, p1}, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda5;-><init>(Landroid/widget/TextView;Landroid/view/ViewGroup;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    mul-int/lit8 p1, p1, 0x78

    const/16 p2, 0x1388

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x898

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {v1, v0, p1, p2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 355
    return-void
.end method

.method toggle(ZLjava/lang/String;Lcom/drivedeck/rear/Ui$Toggle$Listener;)Lcom/drivedeck/rear/Ui$Toggle;
    .locals 2

    .line 213
    new-instance v0, Lcom/drivedeck/rear/Ui$Toggle;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/drivedeck/rear/Ui$Toggle;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v0, p2}, Lcom/drivedeck/rear/Ui$Toggle;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Lcom/drivedeck/rear/Ui$Toggle;->setListener(Lcom/drivedeck/rear/Ui$Toggle$Listener;)V

    return-object v0
.end method

.method warn(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 166
    const/high16 v0, 0x41800000    # 16.0f

    const v1, -0x164db4

    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x0

    const/high16 v1, 0x40800000    # 4.0f

    const v2, 0x18e9b24c

    invoke-virtual {p0, v2, v0, v1}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method weight(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 82
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method
