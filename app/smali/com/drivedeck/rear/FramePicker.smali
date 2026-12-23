.class final Lcom/drivedeck/rear/FramePicker;
.super Ljava/lang/Object;
.source "FramePicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/FramePicker$Callback;,
        Lcom/drivedeck/rear/FramePicker$BoxView;
    }
.end annotation


# instance fields
.field private bar:Landroid/widget/LinearLayout;

.field private box:Lcom/drivedeck/rear/FramePicker$BoxView;

.field private final callback:Lcom/drivedeck/rear/FramePicker$Callback;

.field private final camera:F

.field private clock:Landroid/graphics/RectF;

.field private clockText:F

.field private final context:Landroid/content/Context;

.field private final corner:F

.field private cutH:F

.field private cutY:F

.field private final density:F

.field private final handle:I

.field private locked:Z

.field private final ratio:F

.field final screenH:I

.field final screenW:I

.field private final sourceH:I

.field private final sourceW:I

.field private w:F

.field private window:Landroid/app/Dialog;

.field private x:F

.field private y:F


# direct methods
.method public static synthetic $r8$lambda$wIY7NgpznC93ig8lYIiDH27-Ios(Lcom/drivedeck/rear/FramePicker;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->cancel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcallback(Lcom/drivedeck/rear/FramePicker;)Lcom/drivedeck/rear/FramePicker$Callback;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/FramePicker;->callback:Lcom/drivedeck/rear/FramePicker$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcamera(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->camera:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetclock(Lcom/drivedeck/rear/FramePicker;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/FramePicker;->clock:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclockText(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->clockText:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcorner(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->corner:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcutH(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcutY(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethandle(Lcom/drivedeck/rear/FramePicker;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->handle:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlocked(Lcom/drivedeck/rear/FramePicker;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/drivedeck/rear/FramePicker;->locked:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetratio(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetw(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwindow(Lcom/drivedeck/rear/FramePicker;)Landroid/app/Dialog;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetx(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->x:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgety(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputcutH(Lcom/drivedeck/rear/FramePicker;F)V
    .locals 0

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcutY(Lcom/drivedeck/rear/FramePicker;F)V
    .locals 0

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancel(Lcom/drivedeck/rear/FramePicker;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->cancel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplace(Lcom/drivedeck/rear/FramePicker;FFF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/FramePicker;->place(FFF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msize(Lcom/drivedeck/rear/FramePicker;F)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/FramePicker;->size(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtall(Lcom/drivedeck/rear/FramePicker;)F
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->tall()F

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;IIFFFLcom/drivedeck/rear/FramePicker$Callback;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput p6, p0, Lcom/drivedeck/rear/FramePicker;->corner:F

    .line 68
    iput p2, p0, Lcom/drivedeck/rear/FramePicker;->sourceW:I

    .line 69
    iput p3, p0, Lcom/drivedeck/rear/FramePicker;->sourceH:I

    .line 70
    iput p5, p0, Lcom/drivedeck/rear/FramePicker;->camera:F

    .line 71
    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    .line 72
    iput p4, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    .line 73
    iput-object p7, p0, Lcom/drivedeck/rear/FramePicker;->callback:Lcom/drivedeck/rear/FramePicker$Callback;

    .line 74
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    .line 75
    const-class p3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/hardware/display/DisplayManager;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 76
    iget p3, p2, Landroid/graphics/Point;->x:I

    iput p3, p0, Lcom/drivedeck/rear/FramePicker;->screenW:I

    .line 77
    iget p2, p2, Landroid/graphics/Point;->y:I

    iput p2, p0, Lcom/drivedeck/rear/FramePicker;->screenH:I

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    .line 79
    const/high16 p1, 0x42300000    # 44.0f

    iget p2, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->handle:I

    .line 80
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 200
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 205
    iget p1, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v4, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, p1, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 206
    new-instance p1, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda7;

    invoke-direct {p1, p2}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    return-object v0
.end method

.method private cancel()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/FramePicker;->hide()V

    .line 148
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->callback:Lcom/drivedeck/rear/FramePicker$Callback;

    invoke-interface {v0}, Lcom/drivedeck/rear/FramePicker$Callback;->cancelled()V

    .line 149
    return-void
.end method

.method private cuts()Z
    .locals 4

    .line 158
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    iget v3, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$button$5(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 206
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private place(FFF)V
    .locals 4

    .line 193
    invoke-direct {p0, p3}, Lcom/drivedeck/rear/FramePicker;->size(F)F

    move-result p3

    iput p3, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    .line 194
    iget p3, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    mul-float/2addr p3, v0

    const/high16 v0, 0x42900000    # 72.0f

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr v1, v0

    .line 195
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    sub-float v0, v1, v0

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float v2, v2

    iget v3, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    sub-float/2addr v2, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->x:F

    .line 196
    sub-float p1, v1, p3

    iget p3, p0, Lcom/drivedeck/rear/FramePicker;->screenH:I

    int-to-float p3, p3

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v1, v0

    sub-float/2addr p3, v1

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    .line 197
    return-void
.end method

.method private size(F)F
    .locals 3

    .line 190
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float v0, v0

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->screenW:I

    int-to-float v1, v1

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private tall()F
    .locals 2

    .line 159
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    mul-float/2addr v0, v1

    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->cuts()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-float/2addr v0, v1

    return v0
.end method

.method private zoom(F)V
    .locals 4

    .line 178
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    mul-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/FramePicker;->size(F)F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    sub-float v0, p1, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 179
    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->x:F

    sub-float/2addr v1, v0

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    iget v3, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    invoke-virtual {p0, v1, v2, p1}, Lcom/drivedeck/rear/FramePicker;->set(FFF)V

    .line 180
    return-void
.end method


# virtual methods
.method clock(Landroid/graphics/RectF;F)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker;->clock:Landroid/graphics/RectF;

    iput p2, p0, Lcom/drivedeck/rear/FramePicker;->clockText:F

    return-void
.end method

.method cut(FF)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    .line 165
    iput p2, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    .line 166
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    invoke-virtual {p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->invalidate()V

    .line 167
    return-void
.end method

.method finish()V
    .locals 7

    .line 152
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    if-nez v0, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/FramePicker;->hide()V

    .line 154
    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->cuts()Z

    move-result v0

    .line 155
    iget-object v1, p0, Lcom/drivedeck/rear/FramePicker;->callback:Lcom/drivedeck/rear/FramePicker$Callback;

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->x:F

    iget v3, p0, Lcom/drivedeck/rear/FramePicker;->y:F

    iget v4, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    iget v6, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    if-eqz v0, :cond_2

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    goto :goto_1

    :cond_2
    move v0, v5

    :goto_1
    move v5, v6

    move v6, v0

    invoke-interface/range {v1 .. v6}, Lcom/drivedeck/rear/FramePicker$Callback;->done(FFFFF)V

    .line 156
    return-void
.end method

.method hide()V
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    .line 184
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    .line 185
    iput-object v1, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    .line 186
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 187
    :cond_0
    return-void
.end method

.method synthetic lambda$show$0$com-drivedeck-rear-FramePicker([Landroid/widget/TextView;)V
    .locals 1

    .line 107
    iget-boolean v0, p0, Lcom/drivedeck/rear/FramePicker;->locked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/FramePicker;->locked:Z

    .line 108
    const/4 v0, 0x0

    aget-object p1, p1, v0

    iget-boolean v0, p0, Lcom/drivedeck/rear/FramePicker;->locked:Z

    if-eqz v0, :cond_0

    const-string v0, "\u8c03\u6574\u6846"

    goto :goto_0

    :cond_0
    const-string v0, "\u64cd\u4f5c\u5e94\u7528"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    invoke-virtual {p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->invalidate()V

    .line 110
    return-void
.end method

.method synthetic lambda$show$1$com-drivedeck-rear-FramePicker(F[Landroid/widget/TextView;)V
    .locals 3

    .line 113
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iput v1, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    goto :goto_0

    .line 115
    :cond_0
    const/high16 v0, 0x42200000    # 40.0f

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr v2, v0

    iput v2, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    .line 116
    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->w:F

    iget v2, p0, Lcom/drivedeck/rear/FramePicker;->ratio:F

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-float/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    .line 118
    :goto_0
    const/4 p1, 0x0

    aget-object p1, p2, p1

    iget p2, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1

    const-string p2, "\u4e0d\u88c1\u7a7a\u767d"

    goto :goto_1

    :cond_1
    const-string p2, "\u88c1\u7a7a\u767d"

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    invoke-virtual {p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->invalidate()V

    .line 120
    return-void
.end method

.method synthetic lambda$show$2$com-drivedeck-rear-FramePicker()V
    .locals 1

    .line 121
    const v0, 0x3f788b30

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/FramePicker;->zoom(F)V

    return-void
.end method

.method synthetic lambda$show$3$com-drivedeck-rear-FramePicker()V
    .locals 1

    .line 122
    const v0, 0x3f83d70a    # 1.03f

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/FramePicker;->zoom(F)V

    return-void
.end method

.method synthetic lambda$show$4$com-drivedeck-rear-FramePicker(Landroid/content/DialogInterface;)V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/drivedeck/rear/FramePicker;->cancel()V

    return-void
.end method

.method set(FFF)V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    if-nez v0, :cond_0

    return-void

    .line 172
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/FramePicker;->place(FFF)V

    .line 173
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    invoke-virtual {p1}, Lcom/drivedeck/rear/FramePicker$BoxView;->invalidate()V

    .line 174
    return-void
.end method

.method show(FFFFF)V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    return-void

    .line 84
    :cond_0
    iput p4, p0, Lcom/drivedeck/rear/FramePicker;->cutY:F

    .line 85
    iput p5, p0, Lcom/drivedeck/rear/FramePicker;->cutH:F

    .line 86
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/FramePicker;->place(FFF)V

    .line 87
    new-instance p1, Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    invoke-direct {p1, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 88
    new-instance p3, Landroid/view/SurfaceView;

    iget-object p4, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    invoke-direct {p3, p4}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p4

    iget v0, p0, Lcom/drivedeck/rear/FramePicker;->sourceW:I

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->sourceH:I

    invoke-interface {p4, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 90
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p4

    new-instance v0, Lcom/drivedeck/rear/FramePicker$1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/FramePicker$1;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    invoke-interface {p4, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 96
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p4, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance p3, Lcom/drivedeck/rear/FramePicker$BoxView;

    iget-object p4, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    invoke-direct {p3, p0, p4}, Lcom/drivedeck/rear/FramePicker$BoxView;-><init>(Lcom/drivedeck/rear/FramePicker;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    .line 98
    iget-object p3, p0, Lcom/drivedeck/rear/FramePicker;->box:Lcom/drivedeck/rear/FramePicker$BoxView;

    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p4, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    invoke-direct {p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/drivedeck/rear/FramePicker;->bar:Landroid/widget/LinearLayout;

    .line 100
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    const p4, -0xfe7e4e0

    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 102
    const/high16 p4, 0x41600000    # 14.0f

    iget v1, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr v1, p4

    invoke-virtual {p3, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    iget-object p4, p0, Lcom/drivedeck/rear/FramePicker;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    new-instance p3, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    const-string p4, "\u53d6\u6d88"

    invoke-direct {p0, p4, p3}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 105
    const/4 p3, 0x1

    new-array p4, p3, [Landroid/widget/TextView;

    .line 106
    new-instance v1, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p4}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/FramePicker;[Landroid/widget/TextView;)V

    const-string v2, "\u64cd\u4f5c\u5e94\u7528"

    invoke-direct {p0, v2, v1}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, p4, v2

    .line 111
    new-array p3, p3, [Landroid/widget/TextView;

    .line 112
    const/4 p4, 0x0

    cmpl-float p4, p5, p4

    if-lez p4, :cond_1

    const-string p4, "\u4e0d\u88c1\u7a7a\u767d"

    goto :goto_0

    :cond_1
    const-string p4, "\u88c1\u7a7a\u767d"

    :goto_0
    new-instance p5, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda2;

    invoke-direct {p5, p0, p2, p3}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/FramePicker;F[Landroid/widget/TextView;)V

    invoke-direct {p0, p4, p5}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    aput-object p2, p3, v2

    .line 121
    new-instance p2, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    const-string p3, "\uff0d"

    invoke-direct {p0, p3, p2}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 122
    new-instance p2, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    const-string p3, "\uff0b"

    invoke-direct {p0, p3, p2}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 123
    new-instance p2, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda5;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    const-string p3, "\u5b8c\u6210"

    invoke-direct {p0, p3, p2}, Lcom/drivedeck/rear/FramePicker;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 124
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x51

    const/4 p4, -0x2

    invoke-direct {p2, p4, p4, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 125
    const/high16 p3, 0x42400000    # 48.0f

    iget p4, p0, Lcom/drivedeck/rear/FramePicker;->density:F

    mul-float/2addr p4, p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 126
    iget-object p3, p0, Lcom/drivedeck/rear/FramePicker;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance p2, Landroid/app/Dialog;

    iget-object p3, p0, Lcom/drivedeck/rear/FramePicker;->context:Landroid/content/Context;

    const p4, 0x103000a

    invoke-direct {p2, p3, p4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    .line 128
    iget-object p2, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 129
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    new-instance p2, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/FramePicker;)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 130
    iget-object p1, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 131
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 132
    const/4 p3, 0x3

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 133
    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 134
    invoke-virtual {p1, v2}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 135
    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 136
    const/16 p2, 0x80

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 137
    iget-object p2, p0, Lcom/drivedeck/rear/FramePicker;->window:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    .line 138
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    .line 139
    if-eqz p1, :cond_2

    .line 140
    const/4 p2, 0x2

    invoke-interface {p1, p2}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 141
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p2

    invoke-interface {p1, p2}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 143
    :cond_2
    return-void
.end method
