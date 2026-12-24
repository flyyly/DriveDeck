.class public final Lcom/drivedeck/rear/ControlPager;
.super Landroid/widget/FrameLayout;
.source "ControlPager.java"


# static fields
.field private static final KEYS:[Ljava/lang/String;

.field private static final TITLES:[Ljava/lang/String;


# instance fields
.field private animating:Z

.field private direction:I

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

.field private final lastState:[Ljava/lang/String;

.field private page:I

.field private final root:Landroid/widget/FrameLayout;

.field private final rows:[Landroid/widget/LinearLayout;

.field private swiping:Z

.field private touchX:F

.field private touchY:F


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 24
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

    .line 25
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

    .line 37
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    .line 32
    const/4 v0, 0x2

    new-array v1, v0, [Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    .line 33
    const-string v1, ""

    filled-new-array {v1, v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/drivedeck/rear/ControlPager;->lastState:[Ljava/lang/String;

    .line 37
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    .line 38
    const-string p1, "deck-controls"

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->setClipChildren(Z)V

    .line 39
    const/4 p1, 0x0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 40
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    aput-object v3, v2, v1

    .line 41
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 43
    iget-object v2, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v1

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Lcom/drivedeck/rear/ControlPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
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

    .line 39
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 46
    :cond_1
    return-void
.end method

.method private activate(Ljava/lang/String;)V
    .locals 6

    .line 145
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "refresh"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v1, "panel"

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->refresh(Ljava/lang/Object;)V

    return-void

    .line 146
    :cond_0
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v2, "allControls"

    invoke-static {v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {p0, p1, v1}, Lcom/drivedeck/rear/ControlPager;->actualIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v2

    .line 147
    if-ltz v2, :cond_3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "enabled"

    invoke-static {v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 148
    :cond_1
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v3, "cancelControlConfirmation"

    new-array v4, v0, [Ljava/lang/Class;

    new-array v5, v0, [Ljava/lang/Object;

    invoke-static {p1, v3, v4, v5}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v3, "dockPage"

    div-int/lit8 v4, v2, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v3, "buildDock"

    const-class v4, Ljava/util/List;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v3, v4, v1}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v1, "dock"

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 150
    rem-int/lit8 v2, v2, 0x4

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 151
    :cond_2
    goto :goto_1

    .line 147
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v1, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    sget-object v2, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-static {v1, p1, v2}, Lcom/drivedeck/rear/VwLiveBridge;->confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5b98\u65b9\u8f66\u63a7\u6682\u4e0d\u53ef\u7528\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result p1

    aget-object p1, v3, p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\u300d"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 151
    :catch_0
    move-exception p1

    const-string v1, "DriveDeck"

    const-string v2, "control activation"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "\u8f66\u63a7\u5361\u7247\u6682\u4e0d\u53ef\u7528"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 152
    :goto_1
    return-void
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

    .line 84
    nop

    .line 85
    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 86
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/drivedeck/rear/ControlPager;->semantic(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 87
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return v1

    .line 88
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

    .line 85
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 90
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

    .line 99
    const-string v0, "air"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v0, -0x1f0e15

    if-nez p1, :cond_0

    return v0

    .line 100
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->climate(Landroid/widget/FrameLayout;)Ljava/lang/String;

    move-result-object p1

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    if-ltz p3, :cond_1

    .line 102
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

    .line 104
    :cond_1
    :goto_0
    const-string p2, "heat"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p1, -0x5ba5

    return p1

    .line 105
    :cond_2
    const-string p2, "cool"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const p1, -0x9c4701

    return p1

    .line 106
    :cond_3
    return v0
.end method

.method static configure(Landroid/app/Activity;)V
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->showButtonEditor(Landroid/app/Activity;)V

    .line 53
    return-void
.end method

.method static count()I
    .locals 1

    .line 57
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method private drag(F)V
    .locals 5

    .line 166
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 167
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

    .line 168
    neg-int v1, v0

    int-to-float v1, v1

    int-to-float v3, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 169
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    aget-object v1, v1, v3

    iget-object v3, p0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    iget v4, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    sub-int/2addr v2, v4

    aget-object v2, v3, v2

    .line 170
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 171
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 172
    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    mul-int/2addr v1, v0

    int-to-float v0, v1

    add-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 173
    return-void
.end method

.method private icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 94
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

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager;->images:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private static index(Ljava/lang/String;)I
    .locals 3

    .line 48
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

    .line 56
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->KEYS:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method

.method static loadIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 65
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

    .line 66
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 66
    :cond_0
    return-object p1

    .line 65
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

    .line 67
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 47
    const-string v0, "deck_buttons"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static save(Landroid/content/Context;[I)V
    .locals 4

    .line 60
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 61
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

    .line 62
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    return-void
.end method

.method static selection(Landroid/content/Context;I)I
    .locals 0

    .line 58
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

    .line 71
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

    .line 72
    const-string v0, "\u89e3\u9501"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "unlock"

    if-nez v0, :cond_f

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 73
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

    .line 74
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

    .line 75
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

    .line 76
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

    .line 77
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

    .line 78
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

    .line 79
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

    .line 80
    :cond_7
    const-string p1, ""

    return-object p1

    .line 79
    :cond_8
    :goto_0
    return-object v1

    .line 78
    :cond_9
    :goto_1
    return-object v1

    .line 77
    :cond_a
    :goto_2
    return-object v1

    .line 76
    :cond_b
    :goto_3
    return-object v1

    .line 75
    :cond_c
    :goto_4
    const-string p1, "find"

    return-object p1

    .line 74
    :cond_d
    :goto_5
    return-object v1

    .line 73
    :cond_e
    :goto_6
    return-object v1

    .line 72
    :cond_f
    :goto_7
    return-object v1
.end method

.method private settle(Z)V
    .locals 7

    .line 176
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    if-nez v0, :cond_0

    return-void

    .line 177
    :cond_0
    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    iget v1, p0, Lcom/drivedeck/rear/ControlPager;->page:I

    const/4 v2, 0x1

    rsub-int/lit8 v1, v1, 0x1

    .line 178
    iget v3, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->getWidth()I

    move-result v4

    mul-int/2addr v3, v4

    int-to-float v3, v3

    .line 179
    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    .line 180
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v2, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 181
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

    .line 182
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

    new-instance v2, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v1}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/ControlPager;ZI)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 187
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 188
    return-void
.end method

.method private static slot(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4

    .line 49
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

    .line 55
    sget-object v0, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$settle$1$com-drivedeck-rear-ControlPager(ZI)V
    .locals 2

    .line 183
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

    .line 184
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

    .line 185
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

    .line 186
    iput-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    iput v0, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->update()V

    .line 187
    return-void
.end method

.method synthetic lambda$update$0$com-drivedeck-rear-ControlPager(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 136
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    if-nez v0, :cond_0

    const/4 v0, 0x6

    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->activate(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 155
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 156
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 157
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/ControlPager;->touchY:F

    iput-boolean v2, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    iput v2, p0, Lcom/drivedeck/rear/ControlPager;->direction:I

    return v2

    .line 159
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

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

    if-lez v0, :cond_2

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

    if-lez v0, :cond_2

    .line 160
    iput-boolean v1, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->drag(F)V

    return v1

    .line 162
    :cond_2
    return v2
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 205
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 206
    if-eq p2, p4, :cond_0

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->lastState:[Ljava/lang/String;

    const/4 p2, 0x0

    const-string p3, ""

    aput-object p3, p1, p2

    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager;->lastState:[Ljava/lang/String;

    const/4 p2, 0x1

    aput-object p3, p1, p2

    new-instance p1, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/ControlPager;)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager;->post(Ljava/lang/Runnable;)Z

    .line 207
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 191
    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager;->animating:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 192
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 201
    return v1

    .line 200
    :pswitch_0
    invoke-direct {p0, v2}, Lcom/drivedeck/rear/ControlPager;->settle(Z)V

    return v1

    .line 195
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

    .line 196
    :cond_1
    iput-boolean v1, p0, Lcom/drivedeck/rear/ControlPager;->swiping:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/drivedeck/rear/ControlPager;->touchX:F

    sub-float/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/ControlPager;->drag(F)V

    .line 197
    :cond_2
    return v1

    .line 199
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

    .line 193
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
    .locals 17

    .line 111
    move-object/from16 v0, p0

    :try_start_0
    iget-object v1, v0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    const-string v2, "allControls"

    invoke-static {v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 112
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_a

    .line 113
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 114
    const/4 v5, 0x4

    new-array v6, v5, [Z

    .line 115
    new-array v7, v5, [Ljava/lang/String;

    .line 116
    new-array v8, v5, [I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    move v9, v2

    :goto_1
    const-string v10, "lock"

    if-ge v9, v5, :cond_4

    .line 118
    :try_start_1
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v11

    mul-int/lit8 v12, v3, 0x4

    add-int/2addr v12, v9

    invoke-static {v11, v12}, Lcom/drivedeck/rear/ControlPager;->slot(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v9

    .line 119
    aget-object v11, v7, v9

    invoke-direct {v0, v11, v1}, Lcom/drivedeck/rear/ControlPager;->actualIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v11

    .line 120
    if-ltz v11, :cond_0

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    const-string v13, "enabled"

    invoke-static {v12, v13}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-nez v12, :cond_1

    :cond_0
    iget-object v12, v0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    aget-object v13, v7, v9

    invoke-static {v12, v13}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    :cond_1
    const/4 v12, 0x1

    goto :goto_2

    :cond_2
    move v12, v2

    :goto_2
    aput-boolean v12, v6, v9

    .line 121
    aget-object v12, v7, v9

    invoke-direct {v0, v12, v1, v11}, Lcom/drivedeck/rear/ControlPager;->color(Ljava/lang/String;Ljava/util/List;I)I

    move-result v11

    aput v11, v8, v9

    .line 122
    const/16 v11, 0x7c

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    aget-object v12, v7, v9

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v12, 0x3a

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    aget-boolean v13, v6, v9

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    aget v13, v8, v9

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 123
    aget-object v11, v7, v9

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v11}, Lcom/drivedeck/rear/VwLiveBridge;->unlocked(Landroid/widget/FrameLayout;)Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 117
    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 125
    :cond_4
    iget-object v9, v0, Lcom/drivedeck/rear/ControlPager;->rows:[Landroid/widget/LinearLayout;

    aget-object v9, v9, v3

    .line 126
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Lcom/drivedeck/rear/ControlPager;->lastState:[Ljava/lang/String;

    aget-object v12, v12, v3

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v11

    if-ne v11, v5, :cond_5

    goto/16 :goto_6

    .line 127
    :cond_5
    iget-object v11, v0, Lcom/drivedeck/rear/ControlPager;->lastState:[Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v11, v3

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 128
    move v4, v2

    :goto_3
    if-ge v4, v5, :cond_9

    .line 129
    aget-object v11, v7, v4

    .line 130
    new-instance v12, Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    iget-object v13, v0, Lcom/drivedeck/rear/ControlPager;->root:Landroid/widget/FrameLayout;

    invoke-static {v13}, Lcom/drivedeck/rear/VwLiveBridge;->unlocked(Landroid/widget/FrameLayout;)Z

    move-result v13

    if-eqz v13, :cond_6

    const-string v13, "unlock"

    goto :goto_4

    :cond_6
    move-object v13, v11

    :goto_4
    invoke-direct {v0, v13}, Lcom/drivedeck/rear/ControlPager;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    aget v13, v8, v4

    invoke-static {v13}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 132
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 133
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v15, Lcom/drivedeck/rear/ControlPager;->TITLES:[Ljava/lang/String;

    invoke-static {v11}, Lcom/drivedeck/rear/ControlPager;->index(Ljava/lang/String;)I

    move-result v16

    aget-object v15, v15, v16

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    aget-boolean v15, v6, v4

    if-eqz v15, :cond_7

    const-string v15, ""

    goto :goto_5

    :cond_7
    const-string v15, "\uff0c\u6682\u4e0d\u53ef\u7528"

    :goto_5
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->getHeight()I

    move-result v14

    int-to-float v14, v14

    const v15, 0x3e75c28f    # 0.24f

    mul-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    if-gtz v14, :cond_8

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object v14

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v14, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 135
    :cond_8
    invoke-virtual {v12, v14, v14, v14, v14}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 136
    new-instance v14, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda1;

    invoke-direct {v14, v0, v11}, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v2, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 128
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 112
    :cond_9
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 140
    :cond_a
    goto :goto_7

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "control pager"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    :goto_7
    return-void
.end method
