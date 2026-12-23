.class final Lcom/drivedeck/rear/HomeButton;
.super Landroid/view/View;
.source "HomeButton.java"


# instance fields
.field private final disc:Landroid/graphics/Paint;

.field private final house:Landroid/graphics/Path;

.field private final icon:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 15
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/HomeButton;->disc:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    .line 12
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    .line 16
    iget-object p1, p0, Lcom/drivedeck/rear/HomeButton;->disc:Landroid/graphics/Paint;

    const/high16 v0, -0x67000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 17
    iget-object p1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    const v0, -0xd000001

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 18
    iget-object p1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 19
    iget-object p1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 20
    iget-object p1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 21
    const-string p1, "\u80cc\u5c4f\u4e3b\u9875"

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/HomeButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 22
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 25
    invoke-virtual {p0}, Lcom/drivedeck/rear/HomeButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/HomeButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    div-float/2addr v0, v3

    div-float/2addr v1, v3

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v2

    .line 26
    iget-object v4, p0, Lcom/drivedeck/rear/HomeButton;->disc:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 27
    iget-object v4, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    const v5, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v5

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 28
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 30
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    sub-float v4, v0, v3

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v3

    sub-float v5, v1, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 31
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v4, v3

    sub-float v4, v1, v4

    invoke-virtual {v2, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 32
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    add-float v4, v0, v3

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 34
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v4, v3

    sub-float v5, v0, v4

    const/high16 v6, 0x3e800000    # 0.25f

    mul-float/2addr v6, v3

    sub-float v6, v1, v6

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 35
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v7

    add-float/2addr v1, v3

    invoke-virtual {v2, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 36
    iget-object v2, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    add-float/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 37
    iget-object v1, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 38
    iget-object v0, p0, Lcom/drivedeck/rear/HomeButton;->house:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/drivedeck/rear/HomeButton;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 39
    return-void
.end method
