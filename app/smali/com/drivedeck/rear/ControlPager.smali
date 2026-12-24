.class public final Lcom/drivedeck/rear/ControlPager;
.super Landroid/widget/FrameLayout;
.source "ControlPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/ControlPager$Feedback;,
        Lcom/drivedeck/rear/ControlPager$ControlIcon;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x971e3b

.field private static final AMBER:I = -0x4495

.field private static final DEFAULT:I = -0x1f0e15

.field private static final ERROR:I = -0x888b

.field private static final KEYS:[Ljava/lang/String;

.field private static final TITLES:[Ljava/lang/String;


# instance fields
.field private animating:Z

.field private direction:I

.field private final feedback:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/drivedeck/rear/ControlPager$Feedback;",
            ">;"
        }
    .end annotation
.end field

.field forwarded:Z

.field private final images:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private legacyKey:Ljava/lang/String;

.field private page:I

.field private final root:Landroid/widget/FrameLayout;

.field private final rows:[Landroid/widget/LinearLayout;

.field private safetyBar:Landroid/widget/LinearLayout;

.field private safetyCancel:Ljava/lang/Runnable;

.field private swiping:Z

.field private touchX:F

.field private touchY:F


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 29
    const-string v6, "charge"

    const-string v7, "flash"

    const-string v0, "lock"

    const-string v1, "trunk"

    const-string v2, "find"

    const-string v3, "air"

    const-string v4, "unlock"

    const-string v5, "window"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    .line 30
    const-string v7, "\u5145\u7535"

    const-string v8, "\u95ea\u706f"

    const-string v1, "\u8f66\u9501"

    const-string v2, "\u540e\u5907\u7bb1"

    const-string v3, "\u5bfb\u8f66"

    const-string v4, "\u7a7a\u8c03"

    const-string v5, "\u89e3\u9501"

    const-string v6, "\u8f66\u7a97"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/widget/FrameLayout;)V
    .locals 5

    .line 45
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    .line 37
    const/4 v0, 0x2

    new-array v1, v0, [Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    .line 38
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->feedback:Ljava/util/Map;

    .line 45
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    .line 46
    const-string p1, "deck-controls"

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setClipChildren(Z)V

    .line 47
    const/4 p1, 0x0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 48
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    aput-object v3, v2, v1

    .line 49
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 51
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Lcom/drivedeck/rear/ControlPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    if-ne v1, v3, :cond_0

    move v3, p1

    goto :goto_1

    :cond_0
    const/4 v3, 0x4

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 47
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_1
    return-void
.end method

.method static synthetic access$000(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .line 28
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;)I
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/drivedeck/rear/ControlPager;)Ljava/util/Map;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/drivedeck/rear/ControlPager;->feedback:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$400(Lcom/drivedeck/rear/ControlPager;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    return p0
.end method

.method static synthetic access$500(Lcom/drivedeck/rear/ControlPager;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    return p0
.end method

.method static synthetic access$600(Lcom/drivedeck/rear/ControlPager;)Landroid/widget/LinearLayout;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->activate(Ljava/lang/String;)V

    return-void
.end method

.method private activate(Ljava/lang/String;)V
    .locals 9

    .line 265
    const-string v0, "failed"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v3, "allControls"

    invoke-static {v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {p0, p1, v2}, Lcom/drivedeck/rear/ControlPager;->actualIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v3

    .line 266
    if-ltz v3, :cond_3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "enabled"

    invoke-static {v4, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 270
    :cond_0
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    const-string v4, "pending"

    const-string v5, "\u6b63\u5728\u63d0\u4ea4\u7ed9\u5b98\u65b9\u63a7\u4ef6"

    invoke-direct {p0, p1, v4, v5}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v4, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v5, "cancelControlConfirmation"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    new-array v8, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v4, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v5, "dockPage"

    div-int/lit8 v7, v3, 0x4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v5, v7}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v5, "buildDock"

    const-class v7, Ljava/util/List;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v5, v7, v2}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v4, "dock"

    invoke-static {v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 274
    rem-int/lit8 v3, v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 275
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->performClick()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    const-string v2, "\u5b98\u65b9\u63a7\u4ef6\u672a\u54cd\u5e94"

    invoke-direct {p0, p1, v0, v2}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_2
    goto :goto_1

    .line 267
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v2, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    sget-object v3, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result v4

    aget-object v3, v3, v4

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/VwLiveBridge;->confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 268
    :cond_4
    const-string v2, "unavailable"

    const-string v3, "\u5b98\u65b9\u8f66\u63a7\u6682\u4e0d\u53ef\u7528"

    invoke-direct {p0, p1, v2, v3}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 276
    :catch_0
    move-exception v2

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    const-string v1, "DriveDeck"

    const-string v3, "control activation"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v1, "\u8f66\u63a7\u5361\u7247\u6682\u4e0d\u53ef\u7528"

    invoke-direct {p0, p1, v0, v1}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    :goto_1
    return-void
.end method

.method private active(Ljava/lang/String;)Z
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->active(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private actualIndex(Ljava/lang/String;Ljava/util/List;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 92
    nop

    .line 93
    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 94
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/drivedeck/rear/ControlPager;->semantic(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 95
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return v1

    .line 96
    :cond_0
    const-string v4, "lock"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "unlock"

    if-nez v5, :cond_1

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_1
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const-string v3, "label"

    invoke-static {v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u8f66\u9501"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v0, v1

    .line 93
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 98
    :cond_4
    return v0
.end method

.method private color(Ljava/lang/String;Ljava/util/List;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "*>;I)I"
        }
    .end annotation

    .line 107
    const-string v0, "air"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v0, -0x1f0e15

    if-nez p1, :cond_0

    return v0

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->climate(Landroid/widget/FrameLayout;)Ljava/lang/String;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    if-ltz p3, :cond_1

    .line 110
    :try_start_0
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "label"

    invoke-static {p2, p3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/drivedeck/rear/VwLiveBridge;->climateMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 112
    :cond_1
    :goto_0
    const-string p2, "heat"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p1, -0x5ba5

    return p1

    .line 113
    :cond_2
    const-string p2, "cool"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const p1, -0x9c4701

    return p1

    .line 114
    :cond_3
    return v0
.end method

.method static configure(Landroid/app/Activity;)V
    .locals 0

    .line 60
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->showButtonEditor(Landroid/app/Activity;)V

    .line 61
    return-void
.end method

.method static count()I
    .locals 1

    .line 65
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method private dismissSafety()V
    .locals 2

    .line 319
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/ControlPager;->removeView(Landroid/view/View;)V

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    .line 320
    :cond_0
    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->safetyCancel:Ljava/lang/Runnable;

    .line 321
    return-void
.end method

.method private drag(F)V
    .locals 5

    .line 340
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 341
    :cond_0
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    const/4 v2, 0x1

    if-gez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_0
    iput v1, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    .line 342
    neg-int v1, v0

    int-to-float v1, v1

    int-to-float v3, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 343
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    aget-object v1, v1, v3

    iget-object v3, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v4, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    sub-int/2addr v2, v4

    aget-object v2, v3, v2

    .line 344
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 345
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 346
    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    mul-int/2addr v1, v0

    int-to-float v0, v1

    add-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 347
    return-void
.end method

.method static feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 125
    const-string v0, "deck-controls"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/ControlPager;

    .line 126
    if-eqz p0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    :cond_0
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/drivedeck/rear/ControlPager;->loadIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private static index(Ljava/lang/String;)I
    .locals 3

    .line 56
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method static key(I)Ljava/lang/String;
    .locals 1

    .line 64
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method

.method static legacyFeedback(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 4

    .line 142
    const-string v0, "deck-controls"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/ControlPager;

    .line 143
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_3

    .line 144
    :cond_0
    const-string v1, "\u6b63\u5728"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const-string v1, "\u8bf7\u7a0d\u5019"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\u7a0d\u7b49"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    move v0, v2

    .line 145
    :cond_2
    if-eqz v0, :cond_3

    const-string v1, "pending"

    goto :goto_2

    :cond_3
    const-string v1, "\u5931\u8d25"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "\u4e0d\u53ef\u7528"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "\u65e0\u6cd5"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    .line 146
    :cond_4
    const-string v1, "\u6210\u529f"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "\u5df2\u5f00\u542f"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "\u5df2\u5173\u95ed"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    const-string v1, "submitted"

    goto :goto_2

    :cond_6
    :goto_0
    const-string v1, "success"

    goto :goto_2

    .line 145
    :cond_7
    :goto_1
    const-string v1, "failed"

    .line 147
    :goto_2
    iget-object v3, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    invoke-direct {p0, v3, v1, p1}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    if-nez v0, :cond_8

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager;->legacyKey:Ljava/lang/String;

    .line 149
    :cond_8
    return v2

    .line 143
    :cond_9
    :goto_3
    return v0
.end method

.method static loadIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 73
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vw-controls/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".png"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 74
    :cond_0
    return-object p1

    .line 73
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 75
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 55
    const-string v0, "deck_buttons"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private presentSafety(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 8

    .line 292
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/ControlPager;->removeView(Landroid/view/View;)V

    .line 293
    :cond_0
    iput-object p4, p0, Lcom/drivedeck/rear/ControlPager;->safetyCancel:Ljava/lang/Runnable;

    .line 294
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 295
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 296
    const v2, -0xeedad7

    const v4, -0x7095c7

    invoke-direct {p0, v2, v1, v4}, Lcom/drivedeck/rear/ControlPager;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 297
    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/16 v2, -0x4495

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 298
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41e80000    # 29.0f

    invoke-static {v5, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u786e\u8ba4\u5468\u8fb9\u5b89\u5168"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 300
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    const v1, -0x1f0e15

    const-string v2, "\u53d6\u6d88"

    const-string v3, "\u00d7"

    invoke-direct {p0, v3, v1, v2}, Lcom/drivedeck/rear/ControlPager;->safetyButton(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u786e\u8ba4"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u2713"

    const v5, -0x971e3b

    invoke-direct {p0, v3, v5, v2}, Lcom/drivedeck/rear/ControlPager;->safetyButton(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 302
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v7, 0x42240000    # 41.0f

    invoke-static {v5, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    new-instance v3, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p4}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    new-instance p4, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda3;

    invoke-direct {p4, p0, p3}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/Runnable;)V

    invoke-virtual {v2, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    iput-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    .line 307
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p3, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p3}, Lcom/drivedeck/rear/ControlPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    const/4 p3, 0x0

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getHeight()I

    move-result p4

    int-to-float p4, p4

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, v1

    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 309
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    invoke-virtual {p4, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    const-wide/16 v0, 0xb4

    invoke-virtual {p3, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 310
    const-string p3, "confirm"

    invoke-direct {p0, p1, p3, p2}, Lcom/drivedeck/rear/ControlPager;->setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    return-void
.end method

.method private rounded(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 286
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object p1

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 287
    if-eqz p3, :cond_0

    const/4 p1, 0x1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 288
    :cond_0
    return-object v0
.end method

.method private safetyButton(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 314
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41d00000    # 26.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method static save(Landroid/content/Context;[I)V
    .locals 4

    .line 68
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 69
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "slot"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget v3, p1, v0

    aget-object v2, v2, v3

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 70
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method

.method static selection(Landroid/content/Context;I)I
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lcom/drivedeck/rear/ControlPager;->slot(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private semantic(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 79
    const-string v0, "label"

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 80
    const-string v0, "\u89e3\u9501"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "unlock"

    if-nez v0, :cond_f

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 81
    :cond_0
    const-string v0, "\u8f66\u9501"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "lock"

    if-nez v0, :cond_e

    const-string v0, "\u9501\u8f66"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "\u843d\u9501"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_6

    .line 82
    :cond_1
    const-string v0, "\u540e\u5907\u7bb1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "trunk"

    if-nez v0, :cond_d

    const-string v0, "\u5c3e\u95e8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "\u884c\u674e"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_5

    .line 83
    :cond_2
    const-string v0, "\u5bfb\u8f66"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "\u9e23\u7b1b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "\u5587\u53ed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "carfinder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "search"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "horn"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_4

    .line 84
    :cond_3
    const-string v0, "\u95ea\u706f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "flash"

    if-nez v0, :cond_b

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 85
    :cond_4
    const-string v0, "\u7a7a\u8c03"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "air"

    if-nez v0, :cond_a

    const-string v0, "\u5236\u51b7"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "\u9884\u70ed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "climate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "preparation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 86
    :cond_5
    const-string v0, "\u8f66\u7a97"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "window"

    if-nez v0, :cond_9

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_1

    .line 87
    :cond_6
    const-string v0, "\u5145\u7535"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "charge"

    if-nez v0, :cond_8

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_0

    .line 88
    :cond_7
    const-string p1, ""

    return-object p1

    .line 87
    :cond_8
    :goto_0
    return-object v1

    .line 86
    :cond_9
    :goto_1
    return-object v1

    .line 85
    :cond_a
    :goto_2
    return-object v1

    .line 84
    :cond_b
    :goto_3
    return-object v1

    .line 83
    :cond_c
    :goto_4
    const-string p1, "find"

    return-object p1

    .line 82
    :cond_d
    :goto_5
    return-object v1

    .line 81
    :cond_e
    :goto_6
    return-object v1

    .line 80
    :cond_f
    :goto_7
    return-object v1
.end method

.method private setFeedback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 130
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->feedback:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/drivedeck/rear/ControlPager$Feedback;

    .line 131
    const-string v1, "busy"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    const-string v1, "pending"

    iget-object v0, v0, Lcom/drivedeck/rear/ControlPager$Feedback;->phase:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->feedback:Ljava/util/Map;

    new-instance v1, Lcom/drivedeck/rear/ControlPager$Feedback;

    const-string v2, ""

    if-nez p3, :cond_1

    move-object v3, v2

    goto :goto_0

    :cond_1
    move-object v3, p3

    :goto_0
    invoke-direct {v1, p2, v3}, Lcom/drivedeck/rear/ControlPager$Feedback;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    array-length v0, p2

    const/4 v1, 0x0

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_6

    aget-object v4, p2, v3

    move v5, v1

    :goto_2
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 134
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 135
    instance-of v7, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;

    if-eqz v7, :cond_4

    move-object v7, v6

    check-cast v7, Lcom/drivedeck/rear/ControlPager$ControlIcon;

    iget-object v7, v7, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 136
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result v9

    aget-object v8, v8, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_3

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\uff0c"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_3
    :goto_3
    move-object v8, v2

    :goto_4
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    .line 133
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 139
    :cond_6
    return-void
.end method

.method private settle(Z)V
    .locals 7

    .line 350
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    if-nez v0, :cond_0

    return-void

    .line 351
    :cond_0
    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    const/4 v2, 0x1

    rsub-int/lit8 v1, v1, 0x1

    .line 352
    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getWidth()I

    move-result v4

    mul-int/2addr v3, v4

    int-to-float v3, v3

    .line 353
    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    .line 354
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v2, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 355
    iget-object v4, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v0, v4, v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    neg-float v5, v3

    goto :goto_0

    :cond_1
    move v5, v4

    :goto_0
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v5, 0xf0

    invoke-virtual {v0, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 356
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    move v3, v4

    :cond_2
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v1}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/ControlPager;ZI)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 361
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 362
    return-void
.end method

.method static showSafety(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Z
    .locals 1

    .line 280
    const-string v0, "deck-controls"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/ControlPager;

    .line 281
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 282
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/drivedeck/rear/ControlPager;->presentSafety(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0

    .line 281
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static slot(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4

    .line 57
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "slot"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method static title(I)Ljava/lang/String;
    .locals 1

    .line 63
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$presentSafety$0$com-drivedeck-rear-ControlPager(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 304
    invoke-direct {p0}, Lcom/drivedeck/rear/ControlPager;->dismissSafety()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$presentSafety$1$com-drivedeck-rear-ControlPager(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 305
    invoke-direct {p0}, Lcom/drivedeck/rear/ControlPager;->dismissSafety()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$settle$2$com-drivedeck-rear-ControlPager(ZI)V
    .locals 2

    .line 357
    if-eqz p1, :cond_0

    iput p2, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "control page "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DriveDeck"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget p2, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    aget-object p1, p1, p2

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    aget-object p1, p1, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 359
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    rsub-int/lit8 v1, v1, 0x1

    aget-object p1, p1, v1

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    rsub-int/lit8 v1, v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 360
    iput-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    iput v0, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->update()V

    .line 361
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyCancel:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/drivedeck/rear/ControlPager;->dismissSafety()V

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 324
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 325
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 328
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->safetyBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 329
    :cond_0
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 330
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_2

    .line 331
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/ControlPager;->touchY:F

    iput-boolean v1, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    iput v1, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    return v1

    .line 333
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/drivedeck/rear/ControlPager;->touchY:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_3

    .line 334
    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->drag(F)V

    return v2

    .line 336
    :cond_3
    return v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 379
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 380
    if-eq p2, p4, :cond_0

    new-instance p1, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/ControlPager;)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->post(Ljava/lang/Runnable;)Z

    .line 381
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 365
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 366
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 375
    return v1

    .line 374
    :pswitch_0
    invoke-direct {p0, v2}, Lcom/drivedeck/rear/ControlPager;->settle(Z)V

    return v1

    .line 369
    :pswitch_1
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 370
    :cond_1
    iput-boolean v1, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->drag(F)V

    .line 371
    :cond_2
    return v1

    .line 373
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v3

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    move v2, v1

    :cond_3
    invoke-direct {p0, v2}, Lcom/drivedeck/rear/ControlPager;->settle(Z)V

    return v1

    .line 367
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/ControlPager;->touchY:F

    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method update()V
    .locals 12

    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v1, "allControls"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 159
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_9

    .line 160
    iget-object v3, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v3, v3, v2

    .line 161
    move v4, v1

    :goto_1
    const/4 v5, 0x4

    if-ge v4, v5, :cond_8

    .line 162
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v5

    mul-int/lit8 v6, v2, 0x4

    add-int/2addr v6, v4

    invoke-static {v5, v6}, Lcom/drivedeck/rear/ControlPager;->slot(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    .line 163
    invoke-direct {p0, v5, v0}, Lcom/drivedeck/rear/ControlPager;->actualIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v6

    .line 164
    if-ltz v6, :cond_0

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "enabled"

    invoke-static {v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_1

    :cond_0
    iget-object v7, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v7, v5}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    :cond_1
    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    move v7, v1

    .line 165
    :goto_2
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    if-ge v4, v8, :cond_3

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/drivedeck/rear/ControlPager$ControlIcon;

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    .line 166
    :goto_3
    if-eqz v8, :cond_4

    iget-object v9, v8, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    .line 167
    :cond_4
    if-eqz v8, :cond_5

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 168
    :cond_5
    new-instance v8, Lcom/drivedeck/rear/ControlPager$ControlIcon;

    invoke-direct {v8, p0, v5}, Lcom/drivedeck/rear/ControlPager$ControlIcon;-><init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V

    .line 169
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v1, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 171
    :cond_6
    const-string v9, "lock"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v9}, Lcom/drivedeck/rear/VwLiveBridge;->unlocked(Landroid/widget/FrameLayout;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, "unlock"

    goto :goto_4

    :cond_7
    move-object v9, v5

    :goto_4
    invoke-direct {p0, v5, v0, v6}, Lcom/drivedeck/rear/ControlPager;->color(Ljava/lang/String;Ljava/util/List;I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/drivedeck/rear/ControlPager;->active(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v8, v9, v6, v5, v7}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->updateIcon(Ljava/lang/String;IZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 159
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 174
    :cond_9
    goto :goto_5

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "control pager"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    :goto_5
    return-void
.end method
