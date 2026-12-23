.class final Lcom/drivedeck/rear/Ui$Drawer;
.super Landroid/widget/LinearLayout;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawer"
.end annotation


# instance fields
.field final content:Landroid/widget/FrameLayout;

.field final footer:Landroid/widget/LinearLayout;

.field final header:Landroid/widget/LinearLayout;

.field onClose:Ljava/lang/Runnable;

.field final title:Landroid/widget/TextView;

.field final widthDp:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Ui;Ljava/lang/String;I)V
    .locals 6

    .line 362
    iget-object v0, p1, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {p0, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui$Drawer;->setOrientation(I)V

    iput p3, p0, Lcom/drivedeck/rear/Ui$Drawer;->widthDp:I

    .line 363
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xf2f2f2

    invoke-virtual {p3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    const v3, -0xd9d9d7

    invoke-virtual {p3, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 364
    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui$Drawer;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p3, 0x41c00000    # 24.0f

    invoke-virtual {p1, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/drivedeck/rear/Ui$Drawer;->setElevation(F)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui$Drawer;->setClickable(Z)V

    .line 365
    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object p3

    iput-object p3, p0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p1, v5}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p3, v2, v0, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 366
    const/high16 p3, 0x41b00000    # 22.0f

    const v0, -0x121217

    invoke-virtual {p1, p2, p3, v0}, Lcom/drivedeck/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->title:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->title:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Ui;->line(Landroid/widget/TextView;)Landroid/widget/TextView;

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/drivedeck/rear/Ui$Drawer;->title:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v4, -0x2

    invoke-direct {v0, v2, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 367
    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p3}, Lcom/drivedeck/rear/Ui$Drawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    new-instance p2, Landroid/widget/FrameLayout;

    iget-object p3, p1, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->content:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->content:Landroid/widget/FrameLayout;

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p2, p3}, Lcom/drivedeck/rear/Ui$Drawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object p2

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->footer:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->footer:Landroid/widget/LinearLayout;

    const/high16 p3, 0x42000000    # 32.0f

    invoke-virtual {p1, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p1, p3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p3

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {p2, v2, v5, p3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->footer:Landroid/widget/LinearLayout;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 370
    invoke-virtual {p1}, Lcom/drivedeck/rear/Ui;->hline()Landroid/view/View;

    move-result-object p2

    const-string v2, "footer-line"

    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p1

    invoke-direct {p3, v0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p3}, Lcom/drivedeck/rear/Ui$Drawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    iget-object p1, p0, Lcom/drivedeck/rear/Ui$Drawer;->footer:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Ui$Drawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    return-void
.end method


# virtual methods
.method headerAdd(Landroid/view/View;ILcom/drivedeck/rear/Ui;)V
    .locals 2

    .line 374
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p2, p2

    invoke-virtual {p3, p2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Drawer;->header:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method showFooter()V
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawer;->footer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const-string v0, "footer-line"

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui$Drawer;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
