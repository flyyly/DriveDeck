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
    .locals 17

    .line 632
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 627
    const/16 v2, 0x8

    new-array v2, v2, [Landroid/widget/LinearLayout;

    iput-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    .line 628
    invoke-static {}, Lcom/drivedeck/rear/ControlPager;->count()I

    move-result v2

    new-array v2, v2, [Landroid/widget/LinearLayout;

    iput-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    .line 632
    iput-object v1, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->setOrientation(I)V

    .line 633
    invoke-static {v1}, Lcom/drivedeck/rear/ControlPager;->selection(Landroid/content/Context;)[I

    move-result-object v3

    iput-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    .line 634
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 635
    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    const-string v5, "\u2039"

    invoke-static {v1, v5, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    const-string v5, "\u8fd4\u56de\u8bbe\u7f6e"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    const-string v4, "\u80cc\u5c4f\u6309\u94ae\u8bbe\u7f6e"

    const/high16 v5, 0x41a80000    # 21.0f

    const v7, -0xa0c11

    invoke-static {v1, v4, v5, v7, v2}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v1, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;Landroid/app/Activity;)V

    const-string v5, "\u4fdd\u5b58"

    invoke-static {v1, v5, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 645
    const v5, -0xeeeeef

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const v11, -0x102e7c

    invoke-static {v11, v8, v9}, Lcom/drivedeck/rear/DriveDeckUi;->access$400(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42960000    # 75.0f

    invoke-static {v1, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v9, v12, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0, v3, v8}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 646
    const-string v3, "\u5148\u9009\u62e9\u80cc\u5c4f\u4f4d\u7f6e\uff0c\u518d\u4ece\u4e0b\u65b9\u6dfb\u52a0\u5feb\u6377\u8f66\u63a7\u3002"

    const/high16 v4, 0x41600000    # 14.0f

    const v6, -0x55565a

    invoke-static {v1, v3, v4, v6, v8}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v3, v9}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 647
    move v3, v8

    :goto_0
    const/4 v9, 0x2

    const/high16 v12, 0x41200000    # 10.0f

    const/high16 v13, 0x41700000    # 15.0f

    const/high16 v14, 0x41000000    # 8.0f

    const/4 v15, 0x4

    if-ge v3, v9, :cond_3

    .line 648
    if-nez v3, :cond_0

    const-string v9, "\u7b2c\u4e00\u9875"

    goto :goto_1

    :cond_0
    const-string v9, "\u7b2c\u4e8c\u9875"

    :goto_1
    invoke-static {v1, v9, v13, v11, v2}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-static {v1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v9, v13}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 649
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 650
    move v13, v8

    :goto_2
    if-ge v13, v15, :cond_2

    .line 651
    mul-int/lit8 v16, v3, 0x4

    add-int v4, v16, v13

    iget-object v11, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    aget v15, v15, v4

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda3;

    invoke-direct {v5, v0, v4}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;I)V

    invoke-direct {v0, v1, v15, v5}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v5

    aput-object v5, v11, v4

    .line 652
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x429c0000    # 78.0f

    invoke-static {v1, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v5, v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v13, :cond_1

    invoke-static {v1, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_1
    iget-object v11, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->positions:[Landroid/widget/LinearLayout;

    aget-object v4, v11, v4

    invoke-virtual {v9, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    add-int/lit8 v13, v13, 0x1

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41400000    # 12.0f

    const v11, -0x102e7c

    const/4 v15, 0x4

    goto :goto_2

    .line 654
    :cond_2
    invoke-static {v1, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v9, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 647
    add-int/lit8 v3, v3, 0x1

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x41400000    # 12.0f

    const v11, -0x102e7c

    goto :goto_0

    .line 656
    :cond_3
    const-string v3, ""

    invoke-static {v1, v3, v13, v7, v2}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selection:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selection:Landroid/widget/TextView;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 657
    const-string v2, "\u53ef\u7528\u529f\u80fd\u53d6\u51b3\u4e8e\u8f66\u578b\u548c\u5b98\u65b9\u5e94\u7528\u7684\u5feb\u6377\u8f66\u63a7\u3002"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v1, v2, v3, v6, v8}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v1, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 658
    move v2, v8

    :goto_3
    iget-object v3, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    array-length v3, v3

    if-ge v2, v3, :cond_7

    .line 659
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 660
    move v4, v8

    :goto_4
    const/4 v5, 0x4

    if-ge v4, v5, :cond_6

    .line 661
    add-int v6, v2, v4

    .line 662
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 663
    iget-object v9, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    array-length v9, v9

    if-ge v6, v9, :cond_4

    .line 664
    iget-object v7, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    new-instance v9, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0, v6}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;I)V

    invoke-direct {v0, v1, v6, v9}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v9

    aput-object v9, v7, v6

    .line 665
    iget-object v7, v0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    aget-object v7, v7, v6

    .line 667
    :cond_4
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42aa0000    # 85.0f

    invoke-static {v1, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v6, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 668
    if-lez v4, :cond_5

    invoke-static {v1, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 669
    :cond_5
    invoke-virtual {v3, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 671
    :cond_6
    invoke-static {v1, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 658
    add-int/lit8 v2, v2, 0x4

    goto :goto_3

    .line 673
    :cond_7
    invoke-direct {v0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    .line 674
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;)V
    .locals 1

    .line 635
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->access$200(Landroid/app/Activity;Z)V

    return-void
.end method

.method static synthetic lambda$tile$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 692
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private paintTile(Landroid/widget/LinearLayout;IZ)V
    .locals 6

    .line 695
    if-eqz p3, :cond_0

    const v0, -0xc4cfe0

    goto :goto_0

    :cond_0
    const v0, -0xe3e3e4

    :goto_0
    const v1, -0x102e7c

    if-eqz p3, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    const v2, -0xcbcbcc

    :goto_1
    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->access$400(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 696
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 697
    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->key(I)Ljava/lang/String;

    move-result-object v3

    .line 698
    invoke-virtual {v2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 699
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 700
    iget-object v4, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    invoke-static {v4, v3}, Lcom/drivedeck/rear/ControlPager;->loadIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 702
    :cond_2
    if-eqz p3, :cond_3

    const v3, -0xb4c4dd

    goto :goto_2

    :cond_3
    const v3, -0xd5d5d6

    :goto_2
    iget-object v4, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->panel:Landroid/app/Activity;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->access$400(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 703
    const v0, -0xa0c11

    if-eqz p3, :cond_4

    move v3, v1

    goto :goto_3

    :cond_4
    move v3, v0

    :goto_3
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 704
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->title(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_5

    goto :goto_4

    :cond_5
    move v1, v0

    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 705
    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->title(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 706
    return-void
.end method

.method private render()V
    .locals 7

    .line 708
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

    .line 709
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x8

    if-ge v1, v3, :cond_1

    .line 710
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

    .line 711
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

    .line 709
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 713
    :cond_1
    move v1, v0

    :goto_2
    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->options:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget v5, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    aget v3, v3, v5

    if-ne v3, v1, :cond_2

    move v3, v4

    goto :goto_3

    :cond_2
    move v3, v0

    :goto_3
    invoke-direct {p0, v2, v1, v3}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->paintTile(Landroid/widget/LinearLayout;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 714
    :cond_3
    return-void
.end method

.method private selectOption(I)V
    .locals 4

    .line 676
    const-string v0, "lock"

    invoke-static {p1}, Lcom/drivedeck/rear/ControlPager;->key(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 677
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 678
    iget v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget v3, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    aget v2, v2, v3

    aput v2, v1, v0

    .line 677
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 681
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    iget v1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    aput p1, v0, v1

    .line 682
    invoke-direct {p0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    .line 683
    return-void
.end method

.method private tile(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 8

    .line 686
    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->access$600(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 687
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 688
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 689
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 690
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42380000    # 46.0f

    invoke-static {p1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0xa0c11

    const-string v6, ""

    invoke-static {p1, v6, v3, v4, v5}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    new-instance p1, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p3}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0, p2, v5}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->paintTile(Landroid/widget/LinearLayout;IZ)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$1$com-drivedeck-rear-DriveDeckUi$ButtonEditor(Landroid/app/Activity;)V
    .locals 3

    .line 638
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->choices:[I

    invoke-static {p1, v0}, Lcom/drivedeck/rear/ControlPager;->save(Landroid/content/Context;[I)V

    .line 640
    :try_start_0
    const-string v0, "staticView"

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 641
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 642
    :cond_0
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "apply rear shortcuts"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 643
    :goto_0
    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->access$200(Landroid/app/Activity;Z)V

    .line 644
    const-string v0, "\u80cc\u5c4f\u6309\u94ae\u5df2\u4fdd\u5b58"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 645
    return-void
.end method

.method synthetic lambda$new$2$com-drivedeck-rear-DriveDeckUi$ButtonEditor(I)V
    .locals 0

    .line 651
    iput p1, p0, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->active:I

    invoke-direct {p0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->render()V

    return-void
.end method

.method synthetic lambda$new$3$com-drivedeck-rear-DriveDeckUi$ButtonEditor(I)V
    .locals 0

    .line 664
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->selectOption(I)V

    return-void
.end method
