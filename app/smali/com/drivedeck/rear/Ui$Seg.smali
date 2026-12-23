.class final Lcom/drivedeck/rear/Ui$Seg;
.super Landroid/widget/LinearLayout;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Seg"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Ui$Seg$Listener;
    }
.end annotation


# instance fields
.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field listener:Lcom/drivedeck/rear/Ui$Seg$Listener;

.field selected:I

.field private final ui:Lcom/drivedeck/rear/Ui;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Ui;[Ljava/lang/String;ILcom/drivedeck/rear/Ui$Seg$Listener;)V
    .locals 6

    .line 221
    iget-object v0, p1, Lcom/drivedeck/rear/Ui;->c:Landroid/content/Context;

    invoke-direct {p0, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Seg;->items:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/drivedeck/rear/Ui$Seg;->selected:I

    .line 221
    iput-object p4, p0, Lcom/drivedeck/rear/Ui$Seg;->listener:Lcom/drivedeck/rear/Ui$Seg$Listener;

    const/high16 p4, 0x40400000    # 3.0f

    invoke-virtual {p1, p4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p1, p4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p1, p4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, p4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p4

    invoke-virtual {p0, v0, v1, v2, p4}, Lcom/drivedeck/rear/Ui$Seg;->setPadding(IIII)V

    const p4, -0xd9d9d7

    const/high16 v0, 0x40800000    # 4.0f

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p4, v0}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/drivedeck/rear/Ui$Seg;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    move p4, v1

    :goto_0
    array-length v0, p2

    if-ge p4, v0, :cond_0

    .line 223
    aget-object v0, p2, p4

    const/high16 v2, 0x41700000    # 15.0f

    const v3, -0x72726e

    invoke-virtual {p1, v0, v2, v3}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 224
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v0, v4, v1, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 226
    const/16 v3, 0xf

    const/4 v4, 0x2

    const/16 v5, 0xa

    invoke-virtual {v0, v5, v3, v2, v4}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 227
    new-instance v2, Lcom/drivedeck/rear/Ui$Seg$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p4}, Lcom/drivedeck/rear/Ui$Seg$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Ui$Seg;I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lcom/drivedeck/rear/Ui$Seg;->items:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-virtual {p1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0, v2}, Lcom/drivedeck/rear/Ui$Seg;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 230
    :cond_0
    iput-object p1, p0, Lcom/drivedeck/rear/Ui$Seg;->ui:Lcom/drivedeck/rear/Ui;

    invoke-virtual {p0, p3, v1}, Lcom/drivedeck/rear/Ui$Seg;->select(IZ)V

    .line 231
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-drivedeck-rear-Ui$Seg(ILandroid/view/View;)V
    .locals 0

    .line 227
    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Ui$Seg;->select(IZ)V

    return-void
.end method

.method select(IZ)V
    .locals 7

    .line 234
    iput p1, p0, Lcom/drivedeck/rear/Ui$Seg;->selected:I

    .line 235
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/drivedeck/rear/Ui$Seg;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 236
    iget-object v2, p0, Lcom/drivedeck/rear/Ui$Seg;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-ne v1, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v0

    .line 237
    :goto_1
    const v4, -0x121217

    const v5, -0x72726e

    if-eqz v3, :cond_1

    move v6, v4

    goto :goto_2

    :cond_1
    move v6, v5

    :goto_2
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v3, :cond_2

    sget-object v6, Lcom/drivedeck/rear/Ui;->MEDIUM:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_2
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 238
    if-eqz v3, :cond_3

    const v5, -0xf4f4f4

    :cond_3
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/drivedeck/rear/Ui$Seg;->ui:Lcom/drivedeck/rear/Ui;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v3, v4, v0, v5}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 235
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 240
    :cond_5
    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Seg;->listener:Lcom/drivedeck/rear/Ui$Seg$Listener;

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/drivedeck/rear/Ui$Seg;->listener:Lcom/drivedeck/rear/Ui$Seg$Listener;

    invoke-interface {p2, p1}, Lcom/drivedeck/rear/Ui$Seg$Listener;->selected(I)V

    .line 241
    :cond_6
    return-void
.end method
