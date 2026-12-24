.class final Lcom/drivedeck/rear/VwLiveCommand$Session;
.super Ljava/lang/Object;
.source "VwLiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/VwLiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field final automation:Landroid/app/UiAutomation;

.field final display:I

.field final method:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;I)V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    return-void
.end method


# virtual methods
.method back()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    new-instance v0, Ljava/lang/ProcessBuilder;

    iget v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "keyevent"

    const-string v3, "4"

    const-string v4, "input"

    const-string v5, "-d"

    filled-new-array {v4, v5, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 87
    :cond_0
    return-void
.end method

.method root()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iget v2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    return-object v0
.end method

.method scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-le v2, v4, :cond_6

    if-eqz v1, :cond_6

    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 90
    :cond_0
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/16 v5, 0xc8

    if-lt v1, v5, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/16 v5, 0x190

    if-ge v1, v5, :cond_1

    goto :goto_2

    .line 91
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    iget v5, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    if-eqz p2, :cond_2

    const v7, 0x3f4a3d71    # 0.79f

    goto :goto_0

    :cond_2
    const v7, 0x3ea3d70a    # 0.32f

    :goto_0
    mul-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    iget v6, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    if-eqz p2, :cond_3

    const v7, 0x3f147ae1    # 0.58f

    goto :goto_1

    :cond_3
    const v7, 0x3f1eb852    # 0.62f

    :goto_1
    mul-float/2addr v2, v7

    float-to-int v2, v2

    add-int/2addr v6, v2

    .line 92
    new-instance v2, Ljava/lang/ProcessBuilder;

    iget v0, v0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    const-string v15, "380"

    const-string v7, "input"

    const-string v8, "-d"

    const-string v10, "swipe"

    filled-new-array/range {v7 .. v15}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0

    if-nez v0, :cond_4

    move v3, v4

    :cond_4
    return v3

    .line 90
    :cond_5
    :goto_2
    return v3

    .line 89
    :cond_6
    :goto_3
    return v3
.end method

.method tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.dssomobile.oneApp"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 77
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 78
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    const/16 v4, 0x18

    if-lt v3, v4, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v3, v4, :cond_1

    goto/16 :goto_0

    .line 80
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    .line 81
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "android.widget.CheckBox"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget v4, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/2addr v4, v5

    .line 82
    :cond_2
    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->access$000(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "\u5145\u7535\u4e2d\u5fc3"

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget p1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v3, p1

    iget p1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    const/16 v4, 0x2d

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int v4, p1, v0

    .line 83
    :cond_3
    new-instance p1, Ljava/lang/ProcessBuilder;

    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    const-string v5, "input"

    const-string v6, "-d"

    const-string v8, "tap"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-nez p1, :cond_4

    move v1, v2

    :cond_4
    return v1

    .line 78
    :cond_5
    :goto_0
    return v1

    .line 76
    :cond_6
    :goto_1
    return v1
.end method
