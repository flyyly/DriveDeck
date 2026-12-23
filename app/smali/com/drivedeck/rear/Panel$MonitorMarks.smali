.class final Lcom/drivedeck/rear/Panel$MonitorMarks;
.super Landroid/view/View;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MonitorMarks"
.end annotation


# instance fields
.field final paint:Landroid/graphics/Paint;

.field final rings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 2660
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2658
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->rings:Ljava/util/List;

    .line 2659
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    .line 2660
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static synthetic lambda$onDraw$0(J[F)Z
    .locals 0

    .line 2667
    long-to-float p0, p0

    const/4 p1, 0x2

    aget p1, p2, p1

    sub-float/2addr p0, p1

    const p1, 0x44bb8000    # 1500.0f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method mark(IIZ)V
    .locals 4

    .line 2662
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->rings:Ljava/util/List;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-float v1, v1

    if-eqz p3, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    const/4 v2, 0x4

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 p1, 0x1

    aput p2, v2, p1

    const/4 p1, 0x2

    aput v1, v2, p1

    const/4 p1, 0x3

    aput p3, v2, p1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2663
    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->invalidate()V

    .line 2664
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 2666
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2667
    iget-object v2, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->rings:Ljava/util/List;

    new-instance v3, Lcom/drivedeck/rear/Panel$MonitorMarks$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/drivedeck/rear/Panel$MonitorMarks$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-interface {v2, v3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 2668
    iget-object v2, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->rings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 2669
    long-to-float v4, v0

    const/4 v5, 0x2

    aget v5, v3, v5

    sub-float/2addr v4, v5

    const v5, 0x44bb8000    # 1500.0f

    div-float/2addr v4, v5

    .line 2670
    iget-object v5, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x3

    aget v6, v3, v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_0

    const/16 v6, -0x5dc6

    goto :goto_1

    :cond_0
    const v6, -0xe10e3a

    :goto_1
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2671
    iget-object v5, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v4

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2672
    iget-object v5, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    div-float/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2673
    sget-object v5, Lcom/drivedeck/rear/Panel;->active:Lcom/drivedeck/rear/Panel;

    .line 2674
    if-eqz v5, :cond_1

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz v5, :cond_2

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2675
    :cond_2
    const/4 v5, 0x0

    aget v5, v3, v5

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v5, v6

    const/16 v6, 0x260

    int-to-float v6, v6

    div-float/2addr v5, v6

    const/4 v6, 0x1

    aget v3, v3, v6

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v3, v6

    const/16 v6, 0x52c

    int-to-float v6, v6

    div-float/2addr v3, v6

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v7

    add-float/2addr v4, v7

    mul-float/2addr v6, v4

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v6, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2676
    goto :goto_0

    .line 2677
    :cond_3
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$MonitorMarks;->rings:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/drivedeck/rear/Panel$MonitorMarks;->postInvalidateOnAnimation()V

    .line 2678
    :cond_4
    return-void
.end method
