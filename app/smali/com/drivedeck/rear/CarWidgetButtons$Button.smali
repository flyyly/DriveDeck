.class final Lcom/drivedeck/rear/CarWidgetButtons$Button;
.super Ljava/lang/Object;
.source "CarWidgetButtons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CarWidgetButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Button"
.end annotation


# instance fields
.field final busy:Z

.field final enabled:Z

.field final icon:Landroid/graphics/Bitmap;

.field final key:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field private final target:Landroid/view/View;

.field waiting:Z


# direct methods
.method static bridge synthetic -$$Nest$fgettarget(Lcom/drivedeck/rear/CarWidgetButtons$Button;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->target:Landroid/view/View;

    return-object p0
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/view/View;Z)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->target:Landroid/view/View;

    iput-boolean p5, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->busy:Z

    .line 30
    if-eqz p4, :cond_0

    if-nez p5, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->enabled:Z

    .line 31
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/view/View;ZLcom/drivedeck/rear/CarWidgetButtons$Button-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/drivedeck/rear/CarWidgetButtons$Button;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/view/View;Z)V

    return-void
.end method

.method static waiting(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)Lcom/drivedeck/rear/CarWidgetButtons$Button;
    .locals 7

    .line 35
    new-instance v6, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/drivedeck/rear/CarWidgetButtons$Button;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/view/View;Z)V

    .line 36
    const/4 p0, 0x1

    iput-boolean p0, v6, Lcom/drivedeck/rear/CarWidgetButtons$Button;->waiting:Z

    .line 37
    return-object v6
.end method
