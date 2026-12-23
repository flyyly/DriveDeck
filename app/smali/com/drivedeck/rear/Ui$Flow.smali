.class final Lcom/drivedeck/rear/Ui$Flow;
.super Landroid/view/ViewGroup;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Flow"
.end annotation


# instance fields
.field final gapX:I

.field final gapY:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0

    .line 268
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/drivedeck/rear/Ui$Flow;->gapX:I

    iput p3, p0, Lcom/drivedeck/rear/Ui$Flow;->gapY:I

    return-void
.end method

.method private place(Ljava/util/List;Ljava/util/List;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    .line 293
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingTop()I

    move-result v3

    add-int/2addr v3, p3

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    sub-int v4, p4, v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    .line 294
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingLeft()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v5, v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v1, v4, v3, v5, v2}, Landroid/view/View;->layout(IIII)V

    .line 293
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 295
    :cond_0
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 7

    .line 282
    sub-int/2addr p4, p2

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingLeft()I

    move-result p1

    sub-int/2addr p4, p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingRight()I

    move-result p1

    sub-int/2addr p4, p1

    .line 283
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 284
    const/4 p3, 0x0

    move p5, p3

    move v0, p5

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getChildCount()I

    move-result v3

    if-ge p5, v3, :cond_2

    .line 285
    invoke-virtual {p0, p5}, Lcom/drivedeck/rear/Ui$Flow;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 286
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 287
    if-lez v2, :cond_1

    add-int v6, v2, v4

    if-le v6, p4, :cond_1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/drivedeck/rear/Ui$Flow;->place(Ljava/util/List;Ljava/util/List;II)V

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-interface {p2}, Ljava/util/List;->clear()V

    iget v2, p0, Lcom/drivedeck/rear/Ui$Flow;->gapY:I

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    move v1, p3

    move v2, v1

    .line 288
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, p0, Lcom/drivedeck/rear/Ui$Flow;->gapX:I

    add-int/2addr v4, v3

    add-int/2addr v2, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 284
    :goto_1
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 290
    :cond_2
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/drivedeck/rear/Ui$Flow;->place(Ljava/util/List;Ljava/util/List;II)V

    .line 291
    return-void
.end method

.method protected onMeasure(II)V
    .locals 10

    .line 270
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    .line 271
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 272
    :goto_0
    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_1
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getChildCount()I

    move-result v7

    if-ge v2, v7, :cond_5

    .line 273
    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/Ui$Flow;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_1

    goto :goto_4

    .line 274
    :cond_1
    if-eqz v0, :cond_2

    move v8, v1

    goto :goto_2

    :cond_2
    move v8, p2

    :goto_2
    if-eqz v0, :cond_3

    move v9, v1

    goto :goto_3

    :cond_3
    const/high16 v9, -0x80000000

    :goto_3
    invoke-static {v8, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Landroid/view/View;->measure(II)V

    .line 275
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    .line 276
    if-nez v0, :cond_4

    if-lez v6, :cond_4

    add-int v9, v6, v8

    if-le v9, p2, :cond_4

    iget v6, p0, Lcom/drivedeck/rear/Ui$Flow;->gapY:I

    add-int/2addr v5, v6

    add-int/2addr v4, v5

    move v5, v1

    move v6, v5

    .line 277
    :cond_4
    iget v9, p0, Lcom/drivedeck/rear/Ui$Flow;->gapX:I

    add-int/2addr v8, v9

    add-int/2addr v6, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v7, p0, Lcom/drivedeck/rear/Ui$Flow;->gapX:I

    sub-int v7, v6, v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 272
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 279
    :cond_5
    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingLeft()I

    move-result p1

    add-int/2addr v3, p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingRight()I

    move-result p1

    add-int/2addr v3, p1

    goto :goto_5

    :cond_6
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    :goto_5
    add-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingTop()I

    move-result p1

    add-int/2addr v4, p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$Flow;->getPaddingBottom()I

    move-result p1

    add-int/2addr v4, p1

    invoke-virtual {p0, v3, v4}, Lcom/drivedeck/rear/Ui$Flow;->setMeasuredDimension(II)V

    .line 280
    return-void
.end method
