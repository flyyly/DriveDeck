.class Lcom/drivedeck/rear/Ui$1;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Ui;->option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/drivedeck/rear/Ui;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Ui;Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 249
    iput-boolean p3, p0, Lcom/drivedeck/rear/Ui$1;->val$on:Z

    iput-object p1, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 250
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    .line 249
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 252
    invoke-virtual {p0}, Lcom/drivedeck/rear/Ui$1;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lcom/drivedeck/rear/Ui$1;->val$on:Z

    if-eqz v2, :cond_0

    const v2, -0x121217

    goto :goto_0

    :cond_0
    const v2, -0xa7a7a3

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    invoke-virtual {v1, v3}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v0, v1

    iget-object v2, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-boolean v1, p0, Lcom/drivedeck/rear/Ui$1;->val$on:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v1, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v4, v0, v1

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    invoke-virtual {v1, v2}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$1;->this$0:Lcom/drivedeck/rear/Ui;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v0

    int-to-float v6, v0

    const v7, -0x1fcfd5

    iget-object v8, p0, Lcom/drivedeck/rear/Ui$1;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    .line 254
    :cond_1
    return-void
.end method
