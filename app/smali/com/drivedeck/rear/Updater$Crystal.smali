.class final Lcom/drivedeck/rear/Updater$Crystal;
.super Landroid/view/View;
.source "Updater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Updater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Crystal"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final s:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .locals 1

    .line 205
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 203
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/Updater$Crystal;->paint:Landroid/graphics/Paint;

    .line 205
    iput p2, p0, Lcom/drivedeck/rear/Updater$Crystal;->s:I

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Updater$Crystal;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 206
    iget v0, p0, Lcom/drivedeck/rear/Updater$Crystal;->s:I

    int-to-float v4, v0

    const v5, -0x1fcfd5

    iget-object v6, p0, Lcom/drivedeck/rear/Updater$Crystal;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    return-void
.end method
