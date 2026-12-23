.class final Lcom/drivedeck/rear/MirrorFrame;
.super Ljava/lang/Object;
.source "MirrorFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/MirrorFrame$Callback;,
        Lcom/drivedeck/rear/MirrorFrame$BoxView;
    }
.end annotation


# instance fields
.field private bar:Landroid/widget/LinearLayout;

.field private barParams:Landroid/view/WindowManager$LayoutParams;

.field private box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

.field private boxParams:Landroid/view/WindowManager$LayoutParams;

.field private final callback:Lcom/drivedeck/rear/MirrorFrame$Callback;

.field private final context:Landroid/content/Context;

.field private editToggle:Landroid/widget/TextView;

.field private editing:Z

.field private final handle:I

.field private final minSize:I

.field private final screenH:I

.field private final screenW:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$55o_wVDyHzONsPhnA6_2pHWBTT8(Lcom/drivedeck/rear/MirrorFrame;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/MirrorFrame;->toggleEdit()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbox(Lcom/drivedeck/rear/MirrorFrame;)Lcom/drivedeck/rear/MirrorFrame$BoxView;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetboxParams(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetediting(Lcom/drivedeck/rear/MirrorFrame;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethandle(Lcom/drivedeck/rear/MirrorFrame;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetminSize(Lcom/drivedeck/rear/MirrorFrame;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenH(Lcom/drivedeck/rear/MirrorFrame;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenW(Lcom/drivedeck/rear/MirrorFrame;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwm(Lcom/drivedeck/rear/MirrorFrame;)Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreport(Lcom/drivedeck/rear/MirrorFrame;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/MirrorFrame;->report()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/drivedeck/rear/MirrorFrame$Callback;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    .line 40
    iput-object p1, p0, Lcom/drivedeck/rear/MirrorFrame;->context:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/drivedeck/rear/MirrorFrame;->callback:Lcom/drivedeck/rear/MirrorFrame$Callback;

    .line 42
    const-class p2, Landroid/view/WindowManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager;

    iput-object p2, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    .line 43
    const-class p2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/hardware/display/DisplayManager;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p2

    .line 44
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 45
    invoke-virtual {p2, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 46
    iget p2, v0, Landroid/graphics/Point;->x:I

    iput p2, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    .line 47
    iget p2, v0, Landroid/graphics/Point;->y:I

    iput p2, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 49
    const/high16 p2, 0x41e00000    # 28.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    .line 50
    const/high16 p2, 0x42a00000    # 80.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    .line 51
    return-void
.end method

.method private barButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 91
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v2, v2, 0x3

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v3, v3, 0x2

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v4, v4, 0x3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    new-instance v1, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda2;

    invoke-direct {v1, p2}, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    const-string p2, "\u9501\u5b9a"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editToggle:Landroid/widget/TextView;

    .line 98
    :cond_0
    return-object v0
.end method

.method private base()Landroid/view/WindowManager$LayoutParams;
    .locals 4

    .line 112
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x308

    const/4 v2, -0x3

    const/16 v3, 0x7f6

    invoke-direct {v0, v3, v1, v2}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    .line 118
    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 119
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 120
    return-object v0
.end method

.method static synthetic lambda$barButton$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 96
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private report()V
    .locals 6

    .line 124
    iget v0, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 125
    iget v2, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 126
    iget v2, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    sub-int/2addr v3, v0

    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 127
    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame;->minSize:I

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    sub-int/2addr v4, v1

    iget-object v5, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 128
    iget-object v4, p0, Lcom/drivedeck/rear/MirrorFrame;->callback:Lcom/drivedeck/rear/MirrorFrame$Callback;

    invoke-interface {v4, v0, v1, v2, v3}, Lcom/drivedeck/rear/MirrorFrame$Callback;->onBox(IIII)V

    .line 129
    return-void
.end method

.method private toggleEdit()V
    .locals 3

    .line 103
    iget-boolean v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    .line 104
    iget-boolean v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 106
    :goto_0
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editToggle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->editToggle:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/drivedeck/rear/MirrorFrame;->editing:Z

    if-eqz v1, :cond_1

    const-string v1, "\u9501\u5b9a"

    goto :goto_1

    :cond_1
    const-string v1, "\u7f16\u8f91"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    invoke-virtual {v0}, Lcom/drivedeck/rear/MirrorFrame$BoxView;->invalidate()V

    .line 109
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    iput-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    iput-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    .line 87
    :cond_1
    return-void
.end method

.method synthetic lambda$show$0$com-drivedeck-rear-MirrorFrame()V
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/drivedeck/rear/MirrorFrame;->hide()V

    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->callback:Lcom/drivedeck/rear/MirrorFrame$Callback;

    invoke-interface {v0}, Lcom/drivedeck/rear/MirrorFrame$Callback;->onExit()V

    return-void
.end method

.method screenH()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    return v0
.end method

.method screenW()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    return v0
.end method

.method show()V
    .locals 5

    .line 57
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    if-eqz v0, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance v0, Lcom/drivedeck/rear/MirrorFrame$BoxView;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->context:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/drivedeck/rear/MirrorFrame$BoxView;-><init>(Lcom/drivedeck/rear/MirrorFrame;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    .line 59
    invoke-direct {p0}, Lcom/drivedeck/rear/MirrorFrame;->base()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    .line 60
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 62
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    int-to-float v1, v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 63
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 64
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->screenW:I

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 65
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->screenH:I

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 66
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->box:Lcom/drivedeck/rear/MirrorFrame$BoxView;

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->boxParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    .line 69
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    const v1, -0x33e4e0d9    # -4.066422E7f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 71
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v2, v2, 0x4

    iget v3, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v3, v3, 0x2

    iget v4, p0, Lcom/drivedeck/rear/MirrorFrame;->handle:I

    div-int/lit8 v4, v4, 0x4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 72
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/MirrorFrame;)V

    const-string v2, "\u9501\u5b9a"

    invoke-direct {p0, v2, v1}, Lcom/drivedeck/rear/MirrorFrame;->barButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/MirrorFrame$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/MirrorFrame;)V

    const-string v2, "\u9000\u51fa"

    invoke-direct {p0, v2, v1}, Lcom/drivedeck/rear/MirrorFrame;->barButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    invoke-direct {p0}, Lcom/drivedeck/rear/MirrorFrame;->base()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    .line 75
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v1, v1, 0x2000

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 76
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 77
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 78
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 79
    iget-object v0, p0, Lcom/drivedeck/rear/MirrorFrame;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/drivedeck/rear/MirrorFrame;->bar:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/drivedeck/rear/MirrorFrame;->barParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-direct {p0}, Lcom/drivedeck/rear/MirrorFrame;->report()V

    .line 82
    return-void
.end method
