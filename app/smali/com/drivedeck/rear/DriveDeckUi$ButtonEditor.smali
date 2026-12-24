.class final Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;
.super Landroid/widget/LinearLayout;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ButtonEditor"
.end annotation


# instance fields
.field private active:I

.field private final choices:[I

.field private final options:[Landroid/widget/LinearLayout;

.field private final panel:Landroid/app/Activity;

.field private final positions:[Landroid/widget/LinearLayout;

.field private final selection:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 16

    .line 350
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 344
    const/16 v2, 0x8

    new-array v3, v2, [I

    iput-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    .line 345
    new-array v3, v2, [Landroid/widget/LinearLayout;

    iput-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    .line 346
    new-array v3, v2, [Landroid/widget/LinearLayout;

    iput-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    .line 350
    iput-object v1, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->setOrientation(I)V

    .line 351
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_0

    iget-object v6, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    invoke-static {v1, v5}, Lcom/drivedeck/rear/ControlPager;->selection(Landroid/content/Context;I)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 352
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 353
    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    const-string v6, "\u2039"

    invoke-static {v1, v6, v5}, Lcom/drivedeck/rear/DriveDeckUi;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "\u8fd4\u56de\u8bbe\u7f6e"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    const-string v5, "\u80cc\u5c4f\u6309\u94ae\u8bbe\u7f6e"

    const/high16 v6, 0x41a80000    # 21.0f

    const v8, -0xe0909

    invoke-static {v1, v5, v6, v8, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v1, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;Landroid/app/Activity;)V

    const-string v6, "\u4fdd\u5b58"

    invoke-static {v1, v6, v5}, Lcom/drivedeck/rear/DriveDeckUi;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 357
    const v6, -0xf5efea

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const v9, -0x971e3b

    invoke-static {v9, v4, v6}, Lcom/drivedeck/rear/DriveDeckUi;->access$200(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42960000    # 75.0f

    invoke-static {v1, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v6, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 358
    const/high16 v2, 0x41600000    # 14.0f

    const v5, -0x5a493f

    const-string v6, "\u70b9\u51fb\u4e00\u4e2a\u4f4d\u7f6e\uff0c\u7136\u540e\u9009\u62e9\u529f\u80fd"

    invoke-static {v1, v6, v2, v5, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v1, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v2, v6}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 359
    move v2, v4

    :goto_1
    const/high16 v6, 0x41000000    # 8.0f

    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v11, 0x41700000    # 15.0f

    const/4 v12, 0x2

    const/4 v13, 0x4

    if-ge v2, v12, :cond_4

    .line 360
    if-nez v2, :cond_1

    const-string v12, "\u7b2c\u4e00\u9875"

    goto :goto_2

    :cond_1
    const-string v12, "\u7b2c\u4e8c\u9875"

    :goto_2
    invoke-static {v1, v12, v11, v9, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    invoke-static {v1, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v11, v12}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 361
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 362
    move v12, v4

    :goto_3
    if-ge v12, v13, :cond_3

    .line 363
    mul-int/lit8 v14, v2, 0x4

    add-int/2addr v14, v12

    iget-object v15, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    aget v5, v5, v14

    new-instance v9, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda3;

    invoke-direct {v9, v0, v14}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;I)V

    invoke-direct {v0, v1, v5, v9}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v5

    aput-object v5, v15, v14

    .line 364
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x429c0000    # 78.0f

    invoke-static {v1, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v5, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v12, :cond_2

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_2
    iget-object v9, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    aget-object v9, v9, v14

    invoke-virtual {v11, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    add-int/lit8 v12, v12, 0x1

    const/high16 v5, 0x41a00000    # 20.0f

    const v9, -0x971e3b

    goto :goto_3

    .line 366
    :cond_3
    invoke-static {v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v11, v5}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 359
    add-int/lit8 v2, v2, 0x1

    const/high16 v5, 0x41a00000    # 20.0f

    const v9, -0x971e3b

    goto :goto_1

    .line 368
    :cond_4
    const-string v2, ""

    invoke-static {v1, v2, v11, v8, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selection:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selection:Landroid/widget/TextView;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 369
    move v2, v4

    :goto_4
    if-ge v2, v12, :cond_7

    .line 370
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 371
    move v5, v4

    :goto_5
    if-ge v5, v13, :cond_6

    .line 372
    mul-int/lit8 v8, v2, 0x4

    add-int/2addr v8, v5

    iget-object v9, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    new-instance v11, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda4;

    invoke-direct {v11, v0, v8}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;I)V

    invoke-direct {v0, v1, v8, v11}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v11

    aput-object v11, v9, v8

    .line 373
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42ac0000    # 86.0f

    invoke-static {v1, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v4, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v5, :cond_5

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_5
    iget-object v11, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    aget-object v8, v11, v8

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 375
    :cond_6
    invoke-static {v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v3, v5}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 369
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 377
    :cond_7
    invoke-direct {v0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    .line 378
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;)V
    .locals 1

    .line 353
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/app/Activity;Z)V

    return-void
.end method

.method static synthetic lambda$tile$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 383
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private paintTile(Landroid/widget/LinearLayout;IZ)V
    .locals 5

    .line 386
    if-eqz p3, :cond_0

    const v0, -0xdebec1

    goto :goto_0

    :cond_0
    const v0, -0xece2da

    :goto_0
    const v1, -0x971e3b

    if-eqz p3, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    const v2, -0xd3c3b7

    :goto_1
    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$200(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 387
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->key(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/drivedeck/rear/ControlPager;->loadIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v2, -0xe0909

    if-eqz p3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 388
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->title(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 389
    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->title(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 390
    return-void
.end method

.method private render()V
    .locals 7

    .line 392
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selection:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b2c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    div-int/lit8 v3, v3, 0x4

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u9875 \u00b7 \u4f4d\u7f6e "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    rem-int/lit8 v3, v3, 0x4

    add-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 \u9009\u62e9\u529f\u80fd"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x8

    if-ge v1, v3, :cond_2

    .line 394
    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v1

    iget-object v5, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    aget v5, v5, v1

    iget v6, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    if-ne v1, v6, :cond_0

    move v6, v4

    goto :goto_1

    :cond_0
    move v6, v0

    :goto_1
    invoke-direct {p0, v3, v5, v6}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->paintTile(Landroid/widget/LinearLayout;IZ)V

    .line 395
    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    div-int/lit8 v6, v1, 0x4

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u9875\u4f4d\u7f6e"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    rem-int/lit8 v6, v1, 0x4

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    aget v6, v6, v1

    invoke-static {v6}, Lcom/drivedeck/rear/ControlPager;->title(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 396
    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v1

    iget-object v5, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget v6, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    aget v5, v5, v6

    if-ne v5, v1, :cond_1

    move v5, v4

    goto :goto_2

    :cond_1
    move v5, v0

    :goto_2
    invoke-direct {p0, v3, v1, v5}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->paintTile(Landroid/widget/LinearLayout;IZ)V

    .line 393
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 398
    :cond_2
    return-void
.end method

.method private tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 7

    .line 380
    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->access$400(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {p1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 381
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41e80000    # 29.0f

    invoke-static {p1, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p1, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0xe0909

    const-string v5, ""

    invoke-static {p1, v5, v2, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    new-instance p1, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p3}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0, p2, v4}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->paintTile(Landroid/widget/LinearLayout;IZ)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$1$com-drivedeck-rear-DriveDeckUi$ButtonEditor(Landroid/app/Activity;)V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    invoke-static {p1, v0}, Lcom/drivedeck/rear/ControlPager;->save(Landroid/content/Context;[I)V

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/app/Activity;Z)V

    const-string v0, "\u80cc\u5c4f\u6309\u94ae\u5df2\u4fdd\u5b58"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 357
    return-void
.end method

.method synthetic lambda$new$2$com-drivedeck-rear-DriveDeckUi$ButtonEditor(I)V
    .locals 0

    .line 363
    iput p1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    invoke-direct {p0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    return-void
.end method

.method synthetic lambda$new$3$com-drivedeck-rear-DriveDeckUi$ButtonEditor(I)V
    .locals 2

    .line 372
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    aput p1, v0, v1

    invoke-direct {p0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    return-void
.end method
