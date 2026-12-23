.class public final Lcom/like/rear/DriveDeckUi;
.super Ljava/lang/Object;
.source "DriveDeckUi.java"


# static fields
.field private static final BG:I = -0xf5efea

.field private static final CARD:I = -0xece2da

.field private static final LINE:I = -0xd3c3b7

.field private static final MUTED:I = -0x5a493f

.field private static final TEAL:I = -0x971e3b

.field private static final VW:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final VW_PROVIDER:Ljava/lang/String; = "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider."

.field private static final WHITE:I = -0xe0909


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 119
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 120
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 121
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    return-void
.end method

.method private static addAuxiliary(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 319
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/like/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 320
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p2, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 321
    const p2, -0xe3d1c9

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p2, v0, v1}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 322
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v0, 0x3

    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    return-void
.end method

.method private static append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 3

    .line 374
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    .line 375
    array-length p0, p0

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 376
    return-object v0
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    .line 80
    const v0, -0xe0909

    const/4 v1, 0x1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 81
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 82
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 83
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const v0, -0xece2da

    const v1, -0xd3c3b7

    invoke-static {v0, v1, p0}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    new-instance p0, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda8;

    invoke-direct {p0, p2}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    return-object p1
.end method

.method public static buttonLabel(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;
    .locals 2

    .line 350
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 351
    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 352
    :cond_2
    const-string v0, ""

    if-nez p0, :cond_3

    move-object p0, v0

    goto :goto_1

    :cond_3
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 353
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p1}, Lcom/like/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 354
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0xc

    if-gt p1, v1, :cond_5

    move-object v0, p0

    :cond_5
    return-object v0
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 53
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 54
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 113
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    return-object v0
.end method

.method private static detach(Landroid/view/View;)V
    .locals 1

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 126
    :cond_0
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static f(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 206
    invoke-static {p0, p1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 41
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 42
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static home(Landroid/app/Activity;)V
    .locals 15

    .line 130
    const-string v0, "drive-deck-home"

    :try_start_0
    const-string v1, "homeBody"

    invoke-static {p0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 131
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    return-void

    .line 132
    :cond_0
    const v2, -0xf5efea

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 133
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {p0, v5}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {p0, v7}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    const-string v3, "homePresetName"

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 135
    move-object v4, v3

    .line 136
    :goto_0
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eq v6, v1, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/View;

    if-eqz v6, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_0

    .line 137
    :cond_1
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eq v6, v1, :cond_2

    return-void

    .line 138
    :cond_2
    const-string v6, "lookBox"

    invoke-static {p0, v6}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 139
    const-string v7, "backgroundBox"

    invoke-static {p0, v7}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    .line 140
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, 0x0

    if-lez v8, :cond_3

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    if-eq v8, v4, :cond_3

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 141
    :cond_3
    invoke-static {p0}, Lcom/like/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 142
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 143
    const-string v0, "\u9a6d\u5c4f"

    const/high16 v10, 0x420c0000    # 35.0f

    const/4 v11, 0x1

    const v12, -0xe0909

    invoke-static {p0, v0, v10, v12, v11}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 144
    const v10, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 145
    invoke-static {v8, v0, v9}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 146
    const-string v0, "DRIVEDECK  \u00b7  \u80cc\u5c4f\u8f66\u63a7"

    const v10, -0x971e3b

    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {p0, v0, v13, v10, v11}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v11, 0x40e00000    # 7.0f

    invoke-static {p0, v11}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v8, v0, v11}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 147
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v14, -0x2

    invoke-direct {v0, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 148
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    const v11, -0xece2da

    const v14, -0xd3c3b7

    invoke-static {v11, v14, v8}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 149
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v8, :cond_4

    .line 150
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 151
    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    :cond_4
    check-cast v3, Landroid/widget/TextView;

    .line 155
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 156
    const/high16 v0, 0x41c80000    # 25.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 157
    const-string v0, "homeState"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    const-string v0, "actionButton"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 159
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v10, v9, v2}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    const-string v0, "modeStatic"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "\u539f\u751f\u8f66\u63a7\u754c\u9762"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 162
    const-string v0, "mode3d"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "\u539f\u8f66 App \u6295\u5c4f"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 163
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 165
    const-string v2, "\u8fde\u63a5\u8f66\u63a7\u5361\u7247"

    new-instance v3, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v3}, Lcom/like/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 166
    const-string v3, "\u6253\u5f00\u539f\u8f66 App"

    new-instance v4, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v3, v4}, Lcom/like/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    .line 167
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {p0, v8}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 168
    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v10}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 169
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v8}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v9, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-static {v6}, Lcom/like/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    .line 172
    if-eqz v7, :cond_5

    invoke-static {v7}, Lcom/like/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    .line 173
    :cond_5
    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {p0, v2}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v0, v2}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 174
    invoke-static {p0}, Lcom/like/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 175
    const-string v2, "\u80cc\u5c4f\u8bbe\u7f6e   +"

    new-instance v3, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v1}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda2;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v2, v3}, Lcom/like/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 181
    const-string v3, "drive-deck-settings"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 182
    invoke-static {p0, v13}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 183
    invoke-static {v0, v6, v9}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 184
    if-eqz v7, :cond_6

    invoke-static {v0, v7, v9}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 185
    :cond_6
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 186
    invoke-static {v1, v0, v9}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 187
    const-string v0, "\u8f66\u63a7\u6388\u6743\u4e0e\u6267\u884c\u7531\u6240\u9009\u54c1\u724c\u5b98\u65b9 App \u63d0\u4f9b\u3002"

    const v2, -0x5a493f

    invoke-static {p0, v0, v13, v2, v9}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p0, v5}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v1, v0, p0}, Lcom/like/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "home layout"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    :goto_1
    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 84
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$home$1(Landroid/app/Activity;)V
    .locals 1

    .line 165
    const-string v0, "pickCarWidget"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$home$2(Landroid/app/Activity;)V
    .locals 0

    .line 166
    invoke-static {p0, p0}, Lcom/like/rear/DriveDeckUi;->openOfficial(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$home$3(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 176
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 177
    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    const-string p0, "drive-deck-settings"

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 179
    if-eqz v0, :cond_2

    const-string p1, "\u80cc\u5c4f\u8bbe\u7f6e   \u2212"

    goto :goto_2

    :cond_2
    const-string p1, "\u80cc\u5c4f\u8bbe\u7f6e   +"

    :goto_2
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    return-void
.end method

.method static synthetic lambda$rear$4(ILandroid/view/View;)V
    .locals 2

    .line 262
    int-to-float p0, p0

    const v0, 0x3e428f5c    # 0.19f

    mul-float/2addr p0, v0

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method static synthetic lambda$rear$5(Ljava/lang/Object;Landroid/app/Activity;)V
    .locals 4

    .line 266
    :try_start_0
    const-string v0, "refreshWidget"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v3}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u6b63\u5728\u5237\u65b0\u8f66\u51b5"

    goto :goto_0

    :cond_0
    const-string p0, "\u539f\u8f66\u5361\u7247\u6682\u65f6\u65e0\u6cd5\u5237\u65b0"

    :goto_0
    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "refresh"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method static synthetic lambda$rear$6(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 0

    .line 267
    invoke-static {p0, p1}, Lcom/like/rear/DriveDeckUi;->openOfficial(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$rear$7(Ljava/lang/Object;)V
    .locals 1

    .line 268
    const-string v0, "clockHome"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$rear$8(Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 10

    .line 280
    const-string p2, "cancelControlConfirmation"

    const-string v0, "dockPage"

    :try_start_0
    const-string v1, "pageCount"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v3, v4}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 281
    const-string v3, "deck-auxiliary"

    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 282
    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v5

    if-nez v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v2

    .line 283
    :goto_0
    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    .line 284
    new-array v7, v2, [Ljava/lang/Class;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-static {p0, p2, v7, v8}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    const-string v7, "allControls"

    const-string v8, "buildDock"

    const/16 v9, 0x8

    if-eqz v5, :cond_1

    .line 286
    :try_start_1
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 287
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/like/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-class p1, Ljava/util/List;

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    invoke-static {p0, v7}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, v8, p1, p2}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 288
    :cond_1
    add-int/2addr v6, v4

    if-ge v6, v1, :cond_2

    .line 289
    new-array p1, v2, [Ljava/lang/Class;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, p2, p1, v2}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p1

    add-int/2addr p1, v4

    rem-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/like/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 291
    const-class p1, Ljava/util/List;

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    invoke-static {p0, v7}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, v8, p1, p2}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 292
    :cond_2
    if-eqz v3, :cond_3

    .line 293
    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 294
    invoke-static {p0}, Lcom/like/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 296
    :cond_3
    :goto_1
    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string p2, "more"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    :goto_2
    return-void
.end method

.method private static openOfficial(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 4

    .line 98
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "castPackage"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 100
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.like.rear.OpenLynk"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "app"

    .line 102
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 103
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 104
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    .line 105
    invoke-virtual {v1, v0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 106
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 109
    goto :goto_0

    .line 99
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u8f66\u8f86\u5e94\u7528\u672a\u5b89\u88c5"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    :catch_0
    move-exception p1

    .line 108
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u539f\u8f66 App\uff0c\u8bf7\u5728\u4e3b\u5c4f\u68c0\u67e5\u5b89\u88c5\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 110
    :goto_0
    return-void
.end method

.method public static ownTouch(Landroid/widget/FrameLayout;FF)Z
    .locals 5

    .line 325
    const-string v0, "deck-more"

    const-string v1, "deck-auxiliary"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    .line 326
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 327
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-ltz v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v4, p1, v4

    if-gez v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gez v3, :cond_0

    const/4 p0, 0x1

    return p0

    .line 325
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 329
    :cond_1
    return v1
.end method

.method private static position(Landroid/view/View;IIII)V
    .locals 3

    .line 209
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 210
    const/16 v1, 0x33

    if-eqz v0, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v2, p1, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, p2, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v2, p3, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v2, p4, :cond_0

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v0, v1, :cond_0

    return-void

    .line 211
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 212
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 213
    iput p4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 214
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    return-void
.end method

.method public static rear(Landroid/widget/FrameLayout;)V
    .locals 27

    .line 218
    move-object/from16 v0, p0

    const-string v1, "deck-more"

    const-string v2, "safeBottom"

    const-string v3, "deck-caption"

    const-string v4, "deck-title"

    const-string v5, "deck-auxiliary"

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v6

    if-lez v6, :cond_9

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    if-gtz v6, :cond_0

    goto/16 :goto_3

    .line 220
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    check-cast v6, Landroid/app/Activity;

    .line 221
    const-string v7, "panel"

    invoke-static {v0, v7}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 222
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v9

    .line 223
    const-string v10, "safeLeft"

    invoke-static {v0, v10}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v10

    int-to-float v11, v8

    const v12, 0x3e947ae1    # 0.29f

    mul-float/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 224
    const-string v12, "safeRight"

    invoke-static {v0, v12}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v12

    const v13, 0x3d0f5c29    # 0.035f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 225
    const-string v12, "safeTop"

    invoke-static {v0, v12}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v12

    int-to-float v14, v9

    const v15, 0x3d3851ec    # 0.045f

    mul-float/2addr v15, v14

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 226
    sub-int v15, v8, v10

    sub-int/2addr v15, v11

    .line 227
    move/from16 v16, v13

    div-int/lit8 v13, v8, 0x3

    if-ge v15, v13, :cond_1

    return-void

    .line 228
    :cond_1
    const-string v13, "hero"

    invoke-static {v0, v13}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    .line 229
    move/from16 v17, v8

    const-string v8, "picture"

    invoke-static {v0, v8}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    .line 230
    move/from16 v18, v14

    const-string v14, "dock"

    invoke-static {v0, v14}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/widget/LinearLayout;

    .line 231
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v19

    check-cast v19, Landroid/widget/TextView;

    .line 232
    move-object/from16 v20, v8

    if-nez v19, :cond_2

    .line 233
    const-string v8, ""

    move/from16 v22, v11

    const/high16 v11, 0x41a00000    # 20.0f

    move-object/from16 v23, v1

    const v1, -0xe0909

    move-object/from16 v24, v5

    const/4 v5, 0x1

    invoke-static {v6, v8, v11, v1, v5}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 234
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 235
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 232
    :cond_2
    move-object/from16 v23, v1

    move-object/from16 v24, v5

    move/from16 v22, v11

    move-object/from16 v1, v19

    .line 237
    :goto_0
    const-string v4, "castAppName"

    const/4 v5, 0x0

    new-array v8, v5, [Ljava/lang/Class;

    new-array v11, v5, [Ljava/lang/Object;

    invoke-static {v7, v4, v8, v11}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 238
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 240
    const v4, 0x3d79db23    # 0.061f

    mul-float v4, v4, v18

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 241
    int-to-float v4, v15

    const v8, 0x3f2b851f    # 0.67f

    mul-float/2addr v8, v4

    float-to-int v8, v8

    const/4 v11, -0x2

    invoke-static {v1, v8, v11, v10, v12}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 242
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 243
    const v8, -0x971e3b

    if-nez v1, :cond_3

    const-string v1, "\u8fdc\u7a0b\u8f66\u63a7"

    const/high16 v11, 0x41300000    # 11.0f

    const/4 v5, 0x1

    invoke-static {v6, v1, v11, v8, v5}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    :cond_3
    const v3, 0x3d0b4396    # 0.034f

    mul-float v3, v3, v18

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 245
    const v5, 0x3da9fbe7    # 0.083f

    mul-float v5, v5, v18

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v12

    const/4 v11, -0x2

    invoke-static {v1, v11, v11, v10, v5}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 246
    const v1, 0x3f15c28f    # 0.585f

    mul-float v1, v1, v18

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v13, v15, v11, v10, v1}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 247
    const-string v1, "range"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 248
    const-string v5, "unit"

    invoke-static {v0, v5}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 249
    const v11, 0x3d6147ae    # 0.055f

    mul-float v11, v11, v18

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 250
    const v1, 0x3d072b02    # 0.033f

    mul-float v1, v1, v18

    invoke-virtual {v5, v8, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 251
    const-string v1, "energy"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 252
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 253
    const v8, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const v11, 0x3be56042    # 0.007f

    mul-float v11, v11, v18

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    move/from16 v25, v4

    const/4 v4, 0x2

    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 254
    iget v11, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-ne v11, v8, :cond_4

    iget v11, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v11, v4, :cond_5

    .line 255
    :cond_4
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    :cond_5
    const v1, 0x3e4ccccd    # 0.2f

    mul-float v1, v1, v18

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 258
    sub-int v4, v9, v1

    invoke-static {v0, v2}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    const v8, 0x3d178d50    # 0.037f

    mul-float v8, v8, v18

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int v5, v4, v5

    invoke-static {v14, v15, v1, v10, v5}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 259
    mul-float v5, v18, v16

    const v11, -0xcbb6ae

    move/from16 v16, v4

    const v4, -0x19e4d7d0

    move/from16 v26, v8

    invoke-static {v4, v11, v5}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    const v8, 0x3c03126f    # 0.008f

    mul-float v8, v8, v18

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/4 v11, 0x0

    invoke-virtual {v14, v11, v4, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 261
    const/4 v4, 0x0

    invoke-virtual {v13, v4}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {v13, v4}, Landroid/view/View;->setPivotY(F)V

    .line 262
    new-instance v4, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;

    invoke-direct {v4, v9, v13}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda3;-><init>(ILandroid/view/View;)V

    invoke-virtual {v13, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 263
    move-object/from16 v4, v24

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout;

    .line 264
    if-nez v8, :cond_6

    .line 265
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 266
    const-string v9, "\u5237\u65b0\u8f66\u51b5"

    new-instance v11, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda4;

    invoke-direct {v11, v7, v6}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;Landroid/app/Activity;)V

    invoke-static {v8, v9, v11}, Lcom/like/rear/DriveDeckUi;->addAuxiliary(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 267
    const-string v9, "\u6253\u5f00\u539f\u8f66 App"

    new-instance v11, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda5;

    invoke-direct {v11, v6, v7}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-static {v8, v9, v11}, Lcom/like/rear/DriveDeckUi;->addAuxiliary(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 268
    const-string v9, "\u7cfb\u7edf\u80cc\u5c4f"

    new-instance v11, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda6;

    invoke-direct {v11, v7}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Object;)V

    invoke-static {v8, v9, v11}, Lcom/like/rear/DriveDeckUi;->addAuxiliary(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 269
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v7, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x8

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 271
    :cond_6
    const v7, -0xcbb6ae

    const v9, -0x19e4d7d0

    invoke-static {v9, v7, v5}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 272
    invoke-static {v0, v2}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v2, v16, v2

    invoke-static {v8, v15, v1, v10, v2}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 273
    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 274
    if-nez v2, :cond_7

    .line 275
    const-string v2, "\u66f4\u591a  \u203a"

    const/high16 v5, 0x41400000    # 12.0f

    const v7, -0x971e3b

    const/4 v8, 0x1

    invoke-static {v6, v2, v5, v7, v8}, Lcom/like/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 276
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/16 v1, 0x11

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 277
    const v1, 0x3ccccccd    # 0.025f

    mul-float v1, v1, v18

    const v5, -0x22ecd5ce

    const v6, -0xcba9a0

    invoke-static {v5, v6, v1}, Lcom/like/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    new-instance v1, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0, v14}, Lcom/like/rear/DriveDeckUi$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v1, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    :cond_7
    const-string v1, "pageCount"

    const/4 v11, 0x0

    new-array v5, v11, [Ljava/lang/Class;

    new-array v6, v11, [Ljava/lang/Object;

    invoke-static {v0, v1, v5, v6}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 301
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_8

    const-string v1, "\u8fd4\u56de\u8f66\u63a7 \u2039"

    goto :goto_1

    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u66f4\u591a "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "dockPage"

    invoke-static {v0, v5}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    const/4 v11, 0x0

    invoke-virtual {v2, v11, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 303
    const v1, 0x3ea8f5c3    # 0.33f

    mul-float v4, v25, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 304
    const v3, 0x3db851ec    # 0.09f

    mul-float v14, v18, v3

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int v8, v17, v22

    sub-int/2addr v8, v1

    const v4, 0x3df5c28f    # 0.12f

    mul-float v14, v18, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v12, v4

    invoke-static {v2, v1, v3, v8, v12}, Lcom/like/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 305
    const v1, 0x3e428f5c    # 0.19f

    mul-float v14, v18, v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v1

    const v2, 0x3ebd70a4    # 0.37f

    mul-float v14, v18, v2

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v8, v20

    move/from16 v3, v22

    invoke-virtual {v8, v10, v1, v3, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 306
    const-string v1, "backdrop"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 307
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0x36f5efea

    const v5, -0xff5efea

    const v6, -0x2df4e0da

    filled-new-array {v5, v6, v4}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 309
    invoke-virtual {v1, v2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 310
    const v1, -0xf5efea

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 312
    const-string v1, "popup"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    .line 313
    const-string v1, "confirmation"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    .line 314
    const-string v1, "receipt"

    invoke-static {v0, v1}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 315
    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "rear layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    :goto_2
    return-void

    .line 218
    :cond_9
    :goto_3
    return-void
.end method

.method public static rearControls(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 341
    const-string v0, "deck-more"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 342
    if-nez v0, :cond_0

    return-void

    .line 344
    :cond_0
    :try_start_0
    const-string v1, "pageCount"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v3, v2}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 345
    const-string v2, "deck-auxiliary"

    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    const-string p0, "\u8fd4\u56de\u8f66\u63a7 \u2039"

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u66f4\u591a "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "dockPage"

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 346
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "pages"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 347
    :goto_1
    return-void
.end method

.method public static rearPicture(Landroid/widget/FrameLayout;)V
    .locals 6

    .line 332
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 334
    :cond_0
    :try_start_0
    const-string v0, "picture"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 335
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 336
    const-string v3, "safeLeft"

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    int-to-float v1, v1

    const v4, 0x3e947ae1    # 0.29f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v2, v2

    const v4, 0x3e428f5c    # 0.19f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const-string v5, "safeRight"

    invoke-static {p0, v5}, Lcom/like/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    const v5, 0x3d0f5c29    # 0.035f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    const v1, 0x3ebd70a4    # 0.37f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v3, v4, p0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 337
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "vehicle image"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 338
    :goto_0
    return-void

    .line 332
    :cond_1
    :goto_1
    return-void
.end method

.method private static run(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 89
    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1, v2}, Lcom/like/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_0

    .line 90
    :catch_0
    move-exception v1

    .line 91
    const-string v2, "DriveDeck"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    check-cast p0, Landroid/content/Context;

    const-string p1, "\u8bf7\u68c0\u67e5\u8f66\u63a7\u5e94\u7528\u53ca\u6388\u6743\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 94
    :goto_0
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 47
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 48
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 49
    return-void
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 5

    .line 193
    :try_start_0
    const-string v0, "setupBody"

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 194
    const v1, -0xf5efea

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 195
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x42280000    # 42.0f

    invoke-static {p0, v4}, Lcom/like/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v2, v3, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 197
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 198
    const-string v0, "\u9a6d\u5c4f \u00b7 \u8fde\u63a5\u8f66\u8f86"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    const v0, -0xe0909

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 203
    :cond_0
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "setup layout"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 204
    :goto_0
    return-void
.end method

.method private static shape(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 62
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 63
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 64
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 65
    if-eqz p1, :cond_0

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 66
    :cond_0
    return-object v0
.end method

.method private static shortVisibleText(Landroid/view/View;)Ljava/lang/String;
    .locals 4

    .line 358
    const-string v0, ""

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 359
    :cond_0
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 360
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 361
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xc

    if-gt v2, v3, :cond_1

    return-object v1

    .line 363
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 364
    check-cast p0, Landroid/view/ViewGroup;

    .line 365
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 366
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/like/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 367
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 365
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 370
    :cond_3
    return-object v0

    .line 358
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 70
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    const-string p0, "sans-serif"

    invoke-static {p0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 75
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 76
    return-object v0
.end method

.method public static widgetActions([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 6

    .line 404
    const-string v4, ""

    const-string v5, ""

    const-string v0, "com.dssomobile.oneApp"

    const-string v1, "frame_notify_refresh_mid|rl_notify_refresh_mid|iv_notify_refresh_mid|frame_notify_refresh_big|rl_notify_refresh_big|iv_notify_refresh_big"

    const-string v2, ""

    const-string v3, ""

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetHeight(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    .line 386
    const-string v0, "com.dssomobile.oneApp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, ".big."

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p2, 0x17c

    goto :goto_0

    :cond_0
    const/16 p2, 0xb4

    :cond_1
    :goto_0
    return p2
.end method

.method public static widgetPhotos([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 4

    .line 400
    const-string v0, "mid_layout_root|big_layout_root|ll_status_no_login"

    const-string v1, ""

    const-string v2, "com.dssomobile.oneApp"

    const-string v3, "iv_app_vehicle_picture_mid|iv_app_vehicle_picture_big|iv_app_vehicle_picture"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/like/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetProfiles([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 19

    .line 380
    const-string v17, ""

    const-string v18, ""

    const-string v1, "vwanhui"

    const-string v2, "\u5927\u4f17\u5b89\u5fbd"

    const-string v3, "com.dssomobile.oneApp"

    const-string v4, "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.mid.OneAppWidgetMidProvider"

    const-string v5, "mid_layout_root|ll_status_no_login"

    const-string v6, "tv_veh_last_miles_mid"

    const-string v7, "tv_veh_last_miles_unit_mid"

    const-string v8, ""

    const-string v9, "tv_veh_last_charge_mid"

    const-string v10, ""

    const-string v11, ""

    const-string v12, ""

    const-string v13, ""

    const-string v14, "tv_tips_mid|tv_error_mid"

    const-string v15, "tv_update_time_mid"

    const-string v16, ""

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    const-string v17, ""

    const-string v18, ""

    const-string v1, "vwanhui_big"

    const-string v2, "\u5927\u4f17\u5b89\u5fbd"

    const-string v3, "com.dssomobile.oneApp"

    const-string v4, "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.big.OneAppWidgetBigProvider"

    const-string v5, "big_layout_root|ll_status_no_login"

    const-string v6, "tv_veh_last_miles_big"

    const-string v7, "tv_veh_last_miles_unit_big"

    const-string v8, ""

    const-string v9, "tv_veh_last_charge_big"

    const-string v10, ""

    const-string v11, ""

    const-string v12, ""

    const-string v13, ""

    const-string v14, "tv_tips_big|tv_error_big"

    const-string v15, "tv_update_time_big"

    const-string v16, ""

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/like/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static widgetSlots([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 18

    .line 389
    const/16 v0, 0xc

    new-array v0, v0, [[Ljava/lang/String;

    .line 390
    const-string v1, "_mid"

    const-string v2, "_big"

    const-string v3, ""

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 391
    nop

    .line 392
    const/4 v2, 0x0

    move v4, v2

    :goto_0
    const/4 v5, 0x3

    if-ge v2, v5, :cond_2

    aget-object v5, v1, v2

    const/4 v6, 0x1

    move v7, v6

    :goto_1
    const/4 v8, 0x4

    if-gt v7, v8, :cond_1

    .line 393
    if-ne v7, v6, :cond_0

    move-object v8, v3

    goto :goto_2

    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 394
    :goto_2
    add-int/lit8 v9, v4, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ll_function"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "bt_update"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "tv_update_loading_spinner"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v16, ""

    const-string v17, "-1"

    const-string v11, "com.dssomobile.oneApp"

    const-string v14, ""

    filled-new-array/range {v11 .. v17}, [Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v4

    .line 392
    add-int/lit8 v7, v7, 0x1

    move v4, v9

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 396
    :cond_2
    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/like/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
