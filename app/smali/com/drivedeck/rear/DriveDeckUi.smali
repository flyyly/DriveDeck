.class public final Lcom/drivedeck/rear/DriveDeckUi;
.super Ljava/lang/Object;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/DriveDeckUi$StageGlow;,
        Lcom/drivedeck/rear/DriveDeckUi$SideScene;
    }
.end annotation


# static fields
.field private static final BG:I = -0xf5efea

.field private static final CARD:I = -0xece2da

.field private static final LINE:I = -0xd3c3b7

.field private static final MUTED:I = -0x5a493f

.field private static final TEAL:I = -0x971e3b

.field private static final VW:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final VW_PROVIDER:Ljava/lang/String; = "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider."

.field private static final WHITE:I = -0xe0909

.field private static unyx07Side:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-static {}, Lcom/drivedeck/rear/DriveDeckUi;->englishDay()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 134
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 135
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 136
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    return-void
.end method

.method public static afterUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V
    .locals 16

    .line 406
    move-object/from16 v0, p0

    const-string v1, "unit"

    const-string v2, "range"

    :try_start_0
    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const-string v5, "charging"

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const-string v6, "updated"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const-string v7, "hint"

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 407
    const-string v8, "km"

    const/4 v9, 0x0

    if-nez p1, :cond_0

    :try_start_1
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    if-eqz v10, :cond_1

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v10, v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    move-object/from16 v10, p1

    .line 408
    :cond_1
    :goto_0
    const-string v1, "energy"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 409
    const-string v11, ""

    if-eqz v10, :cond_3

    :try_start_2
    const-string v12, "readings"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-eqz v12, :cond_3

    move v13, v9

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_3

    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_2

    const-string v15, "battery"

    const-string v9, "icon"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "text"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "[0-9]{1,3}(?:\\.[0-9]+)?\\s*[%\uff05]"

    invoke-virtual {v9, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x0

    goto :goto_1

    .line 410
    :cond_3
    move-object v9, v11

    :goto_2
    if-eqz v10, :cond_4

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const-string v2, "\u2014"

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/16 v3, 0x8

    if-nez v2, :cond_7

    const-string v2, "[^0-9.]"

    invoke-virtual {v9, v2, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v4, 0x2710

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageLevel(I)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v5}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_8

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7535\u91cf "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 412
    :cond_7
    if-nez v10, :cond_8

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 413
    :cond_8
    :goto_3
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 414
    const-string v1, "facts"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 416
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 417
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 418
    goto :goto_4

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "rear data"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 419
    :goto_4
    return-void
.end method

.method private static append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 3

    .line 466
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    .line 467
    array-length p0, p0

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 468
    return-object v0
.end method

.method public static beforeUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V
    .locals 1

    .line 401
    :try_start_0
    const-string p1, "panel"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "chargePreview"

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "charging preview"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 402
    :goto_0
    return-void
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    .line 95
    const v0, -0xe0909

    const/4 v1, 0x1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 96
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 97
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 98
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const v0, -0xece2da

    const v1, -0xd3c3b7

    invoke-static {v0, v1, p0}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    new-instance p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;

    invoke-direct {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    return-object p1
.end method

.method public static buttonLabel(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;
    .locals 2

    .line 442
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 443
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

    .line 444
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

    .line 445
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 446
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0xc

    if-gt p1, v1, :cond_5

    move-object v0, p0

    :cond_5
    return-object v0
.end method

.method static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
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

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 68
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 69
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 128
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    return-object v0
.end method

.method private static detach(Landroid/view/View;)V
    .locals 1

    .line 140
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 141
    :cond_0
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 73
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

.method private static englishDay()Ljava/lang/String;
    .locals 3

    .line 340
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "EEE"

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static f(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 265
    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 56
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 57
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static forwardControls(Landroid/widget/FrameLayout;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 344
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "deck-controls"

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/ControlPager;

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->isShown()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 345
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 346
    const/4 v3, 0x1

    if-nez v2, :cond_5

    .line 347
    const-string v4, "popup"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "confirmation"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 348
    :cond_1
    const-string v4, "panel"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v4, "pinPad"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v4, "asking"

    new-array v5, v0, [Ljava/lang/Class;

    new-array v6, v0, [Ljava/lang/Object;

    invoke-static {p0, v4, v5, v6}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    .line 349
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float p0, p0, v4

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float p0, p0, v4

    if-gez p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float p0, p0, v4

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getBottom()I

    move-result v4

    int-to-float v4, v4

    cmpg-float p0, p0, v4

    if-gez p0, :cond_3

    move p0, v3

    goto :goto_0

    :cond_3
    move p0, v0

    :goto_0
    iput-boolean p0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    goto :goto_2

    .line 347
    :cond_4
    :goto_1
    return v0

    .line 351
    :cond_5
    :goto_2
    iget-boolean p0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    if-nez p0, :cond_6

    return v0

    .line 352
    :cond_6
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getLeft()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {p0, p1, v4}, Landroid/view/MotionEvent;->offsetLocation(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1, p0}, Lcom/drivedeck/rear/ControlPager;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 353
    if-eq v2, v3, :cond_7

    const/4 p0, 0x3

    if-ne v2, p0, :cond_8

    :cond_7
    iput-boolean v0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    .line 354
    :cond_8
    return v3

    .line 352
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 344
    :cond_9
    :goto_3
    return v0

    .line 355
    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v1, "control touch"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static home(Landroid/app/Activity;)V
    .locals 15

    .line 145
    const-string v0, "drive-deck-home"

    :try_start_0
    const-string v1, "homeBody"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 146
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    return-void

    .line 147
    :cond_0
    const v2, -0xf5efea

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 148
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {p0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {p0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    const-string v3, "homePresetName"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 150
    move-object v4, v3

    .line 151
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

    .line 152
    :cond_1
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eq v6, v1, :cond_2

    return-void

    .line 153
    :cond_2
    const-string v6, "lookBox"

    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 154
    const-string v7, "backgroundBox"

    invoke-static {p0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    .line 155
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, 0x0

    if-lez v8, :cond_3

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    if-eq v8, v4, :cond_3

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 156
    :cond_3
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 157
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 158
    const-string v0, "\u9a6d\u5c4f"

    const/high16 v10, 0x420c0000    # 35.0f

    const/4 v11, 0x1

    const v12, -0xe0909

    invoke-static {p0, v0, v10, v12, v11}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 159
    const v10, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 160
    invoke-static {v8, v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 161
    const-string v0, "DRIVEDECK  \u00b7  \u80cc\u5c4f\u8f66\u63a7"

    const v10, -0x971e3b

    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {p0, v0, v13, v10, v11}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v11, 0x40e00000    # 7.0f

    invoke-static {p0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v8, v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 162
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v14, -0x2

    invoke-direct {v0, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 163
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    const v11, -0xece2da

    const v14, -0xd3c3b7

    invoke-static {v11, v14, v8}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v8, :cond_4

    .line 165
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 166
    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 167
    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    :cond_4
    check-cast v3, Landroid/widget/TextView;

    .line 170
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 171
    const/high16 v0, 0x41c80000    # 25.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 172
    const-string v0, "homeState"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    const-string v0, "actionButton"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 174
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v10, v9, v2}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 176
    const-string v0, "mode3d"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const-string v2, "modeStatic"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 177
    :cond_5
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    const-string v2, "\u8fde\u63a5\u8f66\u63a7\u5361\u7247"

    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 180
    const-string v4, "\u80cc\u5c4f\u6309\u94ae\u8bbe\u7f6e"

    new-instance v8, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda4;

    invoke-direct {v8, p0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v4, v8}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 181
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42500000    # 52.0f

    invoke-static {p0, v10}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 182
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {p0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 183
    invoke-virtual {v0, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v10}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v2, v9, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    invoke-static {v6}, Lcom/drivedeck/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    .line 186
    if-eqz v7, :cond_6

    invoke-static {v7}, Lcom/drivedeck/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    .line 187
    :cond_6
    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 188
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 189
    const-string v2, "\u80cc\u5c4f\u8bbe\u7f6e   +"

    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda5;

    invoke-direct {v4, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda5;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 195
    const-string v4, "drive-deck-settings"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 196
    invoke-static {p0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 197
    invoke-static {v0, v6, v9}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 198
    if-eqz v7, :cond_7

    invoke-static {v0, v7, v9}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 199
    :cond_7
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 200
    invoke-static {v1, v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 201
    const-string v0, "\u8f66\u63a7\u6388\u6743\u4e0e\u6267\u884c\u7531\u6240\u9009\u54c1\u724c\u5b98\u65b9 App \u63d0\u4f9b\u3002"

    const v2, -0x5a493f

    invoke-static {p0, v0, v13, v2, v9}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v1, v0, p0}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 202
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "home layout"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    :goto_1
    return-void
.end method

.method public static homeData(Landroid/app/Activity;)V
    .locals 8

    .line 432
    :try_start_0
    const-string v0, "staticView"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 433
    :cond_0
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 434
    :cond_1
    const-string v1, "carRange"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "carFacts"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "carNote"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 435
    const-string v3, "range"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, " "

    const/4 v6, 0x0

    if-nez v4, :cond_2

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "unit"

    const-string v7, "km"

    invoke-virtual {v0, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 436
    :cond_2
    const-string v1, "readings"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "name"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "text"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 437
    :cond_3
    const-string v0, "\u8f66\u51b5\u5df2\u540c\u6b65"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 438
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "main readings"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 439
    :goto_0
    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 99
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$home$1(Landroid/app/Activity;)V
    .locals 1

    .line 179
    const-string v0, "pickCarWidget"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$home$2(Landroid/app/Activity;)V
    .locals 0

    .line 180
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->configure(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$home$3(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 190
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 191
    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 192
    const-string p0, "drive-deck-settings"

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 193
    if-eqz v0, :cond_2

    const-string p1, "\u80cc\u5c4f\u8bbe\u7f6e   \u2212"

    goto :goto_2

    :cond_2
    const-string p1, "\u80cc\u5c4f\u8bbe\u7f6e   +"

    :goto_2
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    return-void
.end method

.method static synthetic lambda$rear$4(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 1

    .line 319
    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshPanel(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static synthetic lambda$rear$5(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 331
    const-string p1, "clockHome"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static officialSide(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 382
    sget-object v0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "unyx07-side.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "side artwork"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 383
    :cond_1
    :goto_1
    sget-object p0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private static openOfficial(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 4

    .line 113
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "castPackage"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 114
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 115
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.drivedeck.rear.OpenLynk"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "app"

    .line 117
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 118
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 119
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    .line 120
    invoke-virtual {v1, v0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 121
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 124
    goto :goto_0

    .line 114
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u8f66\u8f86\u5e94\u7528\u672a\u5b89\u88c5"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    :catch_0
    move-exception p1

    .line 123
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u539f\u8f66 App\uff0c\u8bf7\u5728\u4e3b\u5c4f\u68c0\u67e5\u5b89\u88c5\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 125
    :goto_0
    return-void
.end method

.method public static ownTouch(Landroid/widget/FrameLayout;FF)Z
    .locals 0

    .line 341
    const/4 p0, 0x1

    return p0
.end method

.method private static position(Landroid/view/View;IIII)V
    .locals 3

    .line 268
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 269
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

    .line 270
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 271
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 272
    iput p4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 273
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    return-void
.end method

.method public static rear(Landroid/widget/FrameLayout;)V
    .locals 19

    .line 303
    move-object/from16 v0, p0

    const-string v1, "deck-weekday"

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    if-lez v2, :cond_7

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    if-gtz v2, :cond_0

    goto/16 :goto_1

    .line 305
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    const-string v3, "panel"

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 306
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    .line 307
    const-string v6, "safeLeft"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    int-to-float v7, v4

    const v8, 0x3e9eb852    # 0.31f

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 308
    const-string v8, "safeRight"

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    const v9, 0x3d0f5c29    # 0.035f

    mul-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 309
    const-string v8, "safeTop"

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    int-to-float v9, v5

    const v10, 0x3d99999a    # 0.075f

    mul-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    sub-int v10, v4, v6

    sub-int/2addr v10, v7

    .line 310
    div-int/lit8 v11, v4, 0x3

    if-ge v10, v11, :cond_1

    return-void

    .line 311
    :cond_1
    const-string v11, "hero"

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    .line 312
    const-string v12, "dock"

    invoke-static {v0, v12}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 313
    const-string v13, "range"

    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    const-string v14, "unit"

    invoke-static {v0, v14}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    const-string v15, "updated"

    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    move/from16 v16, v4

    const-string v4, "charging"

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 314
    move/from16 v17, v5

    const-string v5, "sans-serif-medium"

    move/from16 v18, v7

    const/4 v7, 0x0

    invoke-static {v5, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v5, 0x3dd70a3d    # 0.105f

    mul-float/2addr v5, v9

    invoke-virtual {v13, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v5, -0xe0909

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 315
    const v13, 0x3d48b439    # 0.049f

    mul-float/2addr v13, v9

    invoke-virtual {v14, v7, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 316
    const v13, 0x3d1ba5e3    # 0.038f

    mul-float/2addr v13, v9

    invoke-virtual {v4, v7, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const v13, -0x57193a

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 317
    const v4, 0x3d1374bc    # 0.036f

    mul-float/2addr v4, v9

    invoke-virtual {v15, v7, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const v4, -0x5a493f

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 318
    const-string v4, "facts"

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    const/16 v13, 0x8

    invoke-virtual {v4, v13}, Landroid/view/View;->setVisibility(I)V

    .line 319
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setScaleX(F)V

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setScaleY(F)V

    int-to-float v4, v10

    const/high16 v14, 0x3f400000    # 0.75f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/4 v5, -0x2

    invoke-static {v11, v14, v5, v6, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    new-instance v14, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda1;

    invoke-direct {v14, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v14, "\u7eed\u822a\u4e0e\u7535\u91cf\uff0c\u70b9\u51fb\u5237\u65b0\u8f66\u51b5"

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 320
    const-string v11, "energy"

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    invoke-virtual {v11}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout$LayoutParams;

    const v14, 0x3ec7ae14    # 0.39f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const v15, 0x3c449ba6    # 0.012f

    mul-float/2addr v15, v9

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    const/4 v5, 0x3

    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v15, v13, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-ne v15, v14, :cond_2

    iget v15, v13, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v15, v5, :cond_3

    :cond_2
    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v5, v13, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const v5, 0x3c03126f    # 0.008f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    :cond_3
    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int v11, v17, v5

    const-string v13, "safeBottom"

    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v13

    const v14, 0x3d3851ec    # 0.045f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    sub-int/2addr v11, v13

    .line 322
    invoke-static {v12, v10, v5, v6, v11}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    const/4 v5, 0x0

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v12, v7, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 323
    const-string v11, "deck-controls"

    invoke-virtual {v0, v11}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/drivedeck/rear/ControlPager;

    .line 324
    if-nez v11, :cond_4

    new-instance v11, Lcom/drivedeck/rear/ControlPager;

    invoke-direct {v11, v0}, Lcom/drivedeck/rear/ControlPager;-><init>(Landroid/widget/FrameLayout;)V

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    :cond_4
    const v13, 0x3e1eb852    # 0.155f

    mul-float/2addr v13, v9

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const v14, 0x3f48f5c3    # 0.785f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 326
    invoke-static {v11, v10, v13, v6, v14}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    invoke-virtual {v11}, Lcom/drivedeck/rear/ControlPager;->update()V

    .line 327
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v6, 0x0

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 328
    const-string v6, "clock"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const v10, -0xe0909

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v10, 0x3dac0831    # 0.084f

    mul-float/2addr v10, v9

    invoke-virtual {v6, v7, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v10, 0x35

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v7, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 329
    const v11, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sub-int v11, v16, v18

    sub-int/2addr v11, v4

    const v12, 0x3dd2f1aa    # 0.103f

    mul-float/2addr v12, v9

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v6, v4, v13, v11, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 330
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 331
    const v14, -0x50383f

    if-nez v13, :cond_5

    const-string v13, ""

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v2, v13, v15, v14, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda2;

    invoke-direct {v1, v3}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$1;

    invoke-direct {v1, v13}, Lcom/drivedeck/rear/DriveDeckUi$1;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 332
    :cond_5
    invoke-static {}, Lcom/drivedeck/rear/DriveDeckUi;->englishDay()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v9

    invoke-virtual {v13, v7, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, 0x3d75c28f    # 0.06f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v8, v2

    invoke-static {v13, v4, v1, v11, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 333
    const-string v1, "backdrop"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    if-nez v2, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-nez v2, :cond_6

    new-instance v2, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    invoke-direct {v2, v5}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;-><init>(Lcom/drivedeck/rear/DriveDeckUi$1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 334
    :cond_6
    const v1, -0xf8efea

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 335
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V

    .line 336
    const-string v1, "popup"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    const-string v1, "confirmation"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    const-string v1, "receipt"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 337
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "rear layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 338
    :goto_0
    return-void

    .line 303
    :cond_7
    :goto_1
    return-void
.end method

.method public static rearControls(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 425
    :try_start_0
    const-string v0, "dock"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 426
    const-string v0, "deck-controls"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/ControlPager;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->update()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 427
    :cond_0
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "pages"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 428
    :goto_0
    return-void
.end method

.method public static rearPicture(Landroid/widget/FrameLayout;)V
    .locals 10

    .line 387
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_1

    .line 389
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    const-string v2, "safeLeft"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    int-to-float v0, v0

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "safeRight"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    const v4, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 390
    const-string v4, "picture"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const-string v5, "panel"

    invoke-static {p0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 391
    const-string v6, "com.dssomobile.oneApp"

    const-string v7, "castPackage"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v5, v7, v9, v8}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 392
    const-string v6, "backdrop"

    if-eqz v5, :cond_2

    :try_start_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/drivedeck/rear/DriveDeckUi;->officialSide(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-nez v0, :cond_1

    new-instance v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    invoke-direct {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi$SideScene;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/16 p0, 0x8

    invoke-virtual {v4, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 393
    :cond_2
    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v5, v5, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-eqz v5, :cond_3

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;-><init>(Lcom/drivedeck/rear/DriveDeckUi$1;)V

    invoke-virtual {p0, v5}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 394
    :cond_3
    const p0, 0x3c9374bc    # 0.018f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v2, p0

    int-to-float p0, v1

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v3, v0

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v4, v2, v1, v3, p0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 395
    new-instance p0, Landroid/graphics/ColorMatrix;

    const/16 v0, 0xf

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-direct {p0, v0}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 396
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 397
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "car layout"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_0
    return-void

    .line 387
    :cond_4
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x3ea3d70a    # 0.32f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ed70a3d    # 0.42f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3eb33333    # 0.35f
        0x0
        0x0
    .end array-data
.end method

.method static refresh(Ljava/lang/Object;)V
    .locals 5

    .line 295
    :try_start_0
    const-string v0, "refreshWidget"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 296
    if-nez v0, :cond_0

    const-string v0, "staticWidget"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    invoke-static {v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v0

    .line 297
    :cond_0
    if-eqz v0, :cond_1

    const-string v2, "readWidgetSoon"

    new-array v3, v1, [Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    :cond_1
    check-cast p0, Landroid/content/Context;

    if-eqz v0, :cond_2

    const-string v0, "\u6b63\u5728\u540c\u6b65\u8f66\u51b5"

    goto :goto_0

    :cond_2
    const-string v0, "\u8bf7\u8fde\u63a5\u5b98\u65b9\u8f66\u63a7\u5361\u7247"

    :goto_0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 299
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "refresh"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    :goto_1
    return-void
.end method

.method private static refreshPanel(Landroid/widget/FrameLayout;)V
    .locals 5

    .line 421
    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    const-string v2, "castPackage"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v4, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->refresh(Landroid/widget/FrameLayout;)V

    const-string p0, "staticWidget"

    invoke-static {v0, p0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/appwidget/AppWidgetHostView;

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "refresh"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static run(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 104
    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    goto :goto_0

    .line 105
    :catch_0
    move-exception v1

    .line 106
    const-string v2, "DriveDeck"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    check-cast p0, Landroid/content/Context;

    const-string p1, "\u8bf7\u68c0\u67e5\u8f66\u63a7\u5e94\u7528\u53ca\u6388\u6743\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 109
    :goto_0
    return-void
.end method

.method static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 62
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 63
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 64
    return-void
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 19

    .line 207
    move-object/from16 v0, p0

    const-string v1, "deck-setup-header"

    :try_start_0
    const-string v2, "setupBody"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 208
    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    goto/16 :goto_14

    .line 209
    :cond_0
    const v3, -0xf6ece7

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 210
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 211
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/TextView;

    if-eqz v5, :cond_1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 212
    :cond_1
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 213
    const-string v1, "\u9a6d\u5c4f"

    const/high16 v6, 0x42080000    # 34.0f

    const v7, -0xe0909

    const/4 v8, 0x1

    invoke-static {v0, v1, v6, v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 214
    const v6, 0x3d8f5c29    # 0.07f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-static {v5, v1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 215
    const-string v1, "\u8fde\u63a5\u8f66\u8f86"

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-static {v0, v1, v6, v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v5, v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 216
    const-string v1, "\u5b8c\u6210\u6388\u6743\u4e0e\u8f66\u8f86\u8fde\u63a5\uff0c\u5373\u53ef\u5728\u80cc\u5c4f\u67e5\u770b\u8f66\u51b5\u3001\u64cd\u4f5c\u8f66\u8f86\u3002"

    const/high16 v6, 0x41600000    # 14.0f

    const v9, -0x5a493f

    invoke-static {v0, v1, v6, v9, v4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 217
    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v1, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v0, v10}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v5, v1, v12}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 218
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v1, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 219
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 220
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 221
    move v13, v8

    :goto_0
    if-ge v13, v1, :cond_1d

    .line 222
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    instance-of v15, v14, Landroid/widget/LinearLayout;

    if-nez v15, :cond_2

    move v8, v6

    move v7, v9

    move v10, v11

    goto/16 :goto_13

    .line 223
    :cond_2
    check-cast v14, Landroid/widget/LinearLayout;

    .line 224
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getAlpha()F

    move-result v15

    const v16, 0x3f333333    # 0.7f

    cmpl-float v15, v15, v16

    if-lez v15, :cond_3

    move v15, v8

    goto :goto_1

    :cond_3
    move v15, v4

    .line 225
    :goto_1
    nop

    .line 226
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v16

    const/high16 v3, 0x41100000    # 9.0f

    const/high16 v9, 0x41500000    # 13.0f

    const v17, -0x971e3b

    if-lez v16, :cond_c

    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    instance-of v10, v10, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_c

    .line 227
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    .line 228
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v18

    if-lez v18, :cond_6

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    instance-of v6, v6, Landroid/widget/TextView;

    if-eqz v6, :cond_6

    .line 229
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    if-eqz v15, :cond_4

    move/from16 v11, v17

    goto :goto_2

    :cond_4
    const v11, -0x5a493f

    :goto_2
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v11, 0x11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 230
    if-eqz v15, :cond_5

    const v11, -0xe8c2c4

    goto :goto_3

    :cond_5
    const v11, -0xe7dad4

    :goto_3
    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v11, v4, v9}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42000000    # 32.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    :cond_6
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-le v3, v8, :cond_9

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_9

    .line 233
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 234
    const-string v9, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v6, "\u9009\u62e9\u8f66\u8f86\u54c1\u724c"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 235
    :cond_7
    const-string v9, "\u6295\u5230\u80cc\u5c4f"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "\u542f\u52a8\u80cc\u5c4f"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    :cond_8
    :goto_4
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v9, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 238
    :cond_9
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v6, 0x2

    if-le v3, v6, :cond_c

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_c

    .line 239
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "\u2713"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    .line 240
    if-eqz v6, :cond_a

    move/from16 v9, v17

    goto :goto_5

    :cond_a
    const v9, -0x5a493f

    :goto_5
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v10, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v6, :cond_b

    const v7, -0xe8bdc5

    goto :goto_6

    :cond_b
    const v7, -0xdccec6

    :goto_6
    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v7, v4, v8}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_7

    .line 243
    :cond_c
    move v6, v4

    :goto_7
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v6, :cond_d

    move/from16 v6, v17

    goto :goto_8

    :cond_d
    if-eqz v15, :cond_e

    const v6, -0xca838f

    goto :goto_8

    :cond_e
    const v6, -0xdaccc6

    :goto_8
    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v7, v8

    invoke-static {v6, v4, v7}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v12, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    if-eqz v15, :cond_f

    const v3, -0xeddcd7

    goto :goto_9

    :cond_f
    const v3, -0xeee2dd

    :goto_9
    if-eqz v15, :cond_10

    const v6, -0xcea3a8

    goto :goto_a

    :cond_10
    const v6, -0xdfcfc7

    :goto_a
    const/high16 v7, 0x41980000    # 19.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v6, v7}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 246
    const/high16 v3, 0x41880000    # 17.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v14, v6, v7, v8, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 247
    if-eqz v15, :cond_11

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_11
    const v8, 0x3f3851ec    # 0.72f

    :goto_b
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 248
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_12

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    :cond_12
    const/4 v3, 0x1

    :goto_c
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_1b

    .line 250
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 251
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_1a

    check-cast v6, Landroid/widget/TextView;

    .line 252
    invoke-virtual {v6}, Landroid/widget/TextView;->isClickable()Z

    move-result v7

    if-eqz v7, :cond_19

    .line 253
    if-eqz v15, :cond_18

    invoke-virtual {v6}, Landroid/widget/TextView;->isEnabled()Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_11

    .line 254
    :cond_13
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u6682\u4e0d"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_15

    const-string v8, "\u91cd\u65b0\u9009\u62e9"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_15

    const-string v8, "\u624b\u52a8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_14

    goto :goto_d

    :cond_14
    move v7, v4

    goto :goto_e

    :cond_15
    :goto_d
    const/4 v7, 0x1

    .line 255
    :goto_e
    if-eqz v7, :cond_16

    const v8, -0xdfc9c4

    goto :goto_f

    :cond_16
    move/from16 v8, v17

    :goto_f
    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v9, v10

    invoke-static {v8, v4, v9}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v7, :cond_17

    const v7, -0xe0909

    goto :goto_10

    :cond_17
    const v7, -0xf7d6de

    :goto_10
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x42480000    # 50.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 256
    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_12

    .line 253
    :cond_18
    :goto_11
    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_12

    .line 256
    :cond_19
    const v7, -0x5a493f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v6, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    goto :goto_12

    .line 251
    :cond_1a
    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    .line 249
    :goto_12
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_c

    .line 259
    :cond_1b
    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v15, :cond_1c

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v6, 0x2

    if-gt v3, v6, :cond_1c

    const-string v3, "\u5b8c\u6210\u4e0a\u4e00\u6b65\u540e\u7ee7\u7eed"

    const v7, -0x5a493f

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v3, v9, v7, v4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v14, v3, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_13

    :cond_1c
    const v7, -0x5a493f

    .line 221
    :goto_13
    add-int/lit8 v13, v13, 0x1

    move v9, v7

    move v6, v8

    move v11, v10

    const/high16 v3, 0x41b00000    # 22.0f

    const v7, -0xe0909

    const/4 v8, 0x1

    const/high16 v10, 0x41000000    # 8.0f

    goto/16 :goto_0

    .line 261
    :cond_1d
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v5, v12, v0}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 262
    goto :goto_15

    .line 208
    :cond_1e
    :goto_14
    return-void

    .line 262
    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "setup layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    :goto_15
    return-void
.end method

.method private static shape(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 77
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 78
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 79
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 80
    if-eqz p1, :cond_0

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 81
    :cond_0
    return-object v0
.end method

.method private static shortVisibleText(Landroid/view/View;)Ljava/lang/String;
    .locals 4

    .line 450
    const-string v0, ""

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 451
    :cond_0
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 452
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 453
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xc

    if-gt v2, v3, :cond_1

    return-object v1

    .line 455
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 456
    check-cast p0, Landroid/view/ViewGroup;

    .line 457
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 458
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/drivedeck/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 459
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 457
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 462
    :cond_3
    return-object v0

    .line 450
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 85
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 86
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    const-string p0, "sans-serif"

    invoke-static {p0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 90
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 91
    return-object v0
.end method

.method public static widgetActions([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 6

    .line 496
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

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetHeight(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    .line 478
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

    .line 492
    const-string v0, "mid_layout_root|big_layout_root|ll_status_no_login"

    const-string v1, ""

    const-string v2, "com.dssomobile.oneApp"

    const-string v3, "iv_app_vehicle_picture_mid|iv_app_vehicle_picture_big|iv_app_vehicle_picture"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetProfiles([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 19

    .line 472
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

    invoke-static {v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static widgetSlots([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 18

    .line 481
    const/16 v0, 0xc

    new-array v0, v0, [[Ljava/lang/String;

    .line 482
    const-string v1, "_mid"

    const-string v2, "_big"

    const-string v3, ""

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 483
    nop

    .line 484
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

    .line 485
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

    .line 486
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

    .line 484
    add-int/lit8 v7, v7, 0x1

    move v4, v9

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 488
    :cond_2
    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
