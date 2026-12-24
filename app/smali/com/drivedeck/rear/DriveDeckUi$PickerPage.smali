.class final Lcom/drivedeck/rear/DriveDeckUi$PickerPage;
.super Landroid/widget/LinearLayout;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PickerPage"
.end annotation


# instance fields
.field final header:Landroid/widget/LinearLayout;

.field final panel:Landroid/app/Activity;

.field final returnToSettings:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Z)V
    .locals 5

    .line 386
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->panel:Landroid/app/Activity;

    iput-boolean p3, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->returnToSettings:Z

    .line 387
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->setOrientation(I)V

    const-string v0, "deck-picker"

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->setTag(Ljava/lang/Object;)V

    .line 388
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    const-string v1, "deck-picker-header"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 389
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    const v1, -0xeeeeef

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 390
    new-instance v0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/DriveDeckUi$PickerPage;)V

    const-string v1, "\u2039"

    invoke-static {p1, v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 391
    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {p1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    const/high16 v0, 0x41b00000    # 22.0f

    const v1, -0xa0c11

    invoke-static {p1, p2, v0, v1, p3}, Lcom/drivedeck/rear/DriveDeckUi;->access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 393
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p3, v2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 394
    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 396
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->panel:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->returnToSettings:Z

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->access$200(Landroid/app/Activity;Z)V

    return-void
.end method
