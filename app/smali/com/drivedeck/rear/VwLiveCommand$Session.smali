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

.field submitted:Z


# direct methods
.method constructor <init>(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;I)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    return-void
.end method

.method private swipe(IIIII)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    new-instance v0, Ljava/lang/ProcessBuilder;

    iget v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    .line 178
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    const-string v2, "input"

    const-string v3, "-d"

    const-string v5, "swipe"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 177
    :goto_0
    return p1
.end method

.method private tap(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.dssomobile.oneApp"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 157
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 158
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    const/16 v4, 0x18

    if-lt v3, v4, :cond_6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v3, v4, :cond_1

    goto/16 :goto_0

    .line 160
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    .line 161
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

    .line 162
    :cond_2
    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->access$300(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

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

    .line 163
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

    .line 164
    if-eqz p2, :cond_4

    iput-boolean v2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    .line 165
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-nez p1, :cond_5

    move v1, v2

    :cond_5
    return v1

    .line 158
    :cond_6
    :goto_0
    return v1

    .line 156
    :cond_7
    :goto_1
    return v1
.end method


# virtual methods
.method back()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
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

    .line 169
    :cond_0
    return-void
.end method

.method reconnect()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    move-object/from16 v0, p0

    iget v1, v0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_0

    return-object v2

    .line 116
    :cond_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    iget v4, v0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const-string v15, "-n"

    const-string v16, "com.dssomobile.oneApp/com.dssomobile.oneapp.app.app.MainActivity"

    const-string v5, "am"

    const-string v6, "start"

    const-string v7, "--display"

    const-string v9, "-f"

    const-string v10, "0x10000000"

    const-string v11, "-a"

    const-string v12, "android.intent.action.MAIN"

    const-string v13, "-c"

    const-string v14, "android.intent.category.LAUNCHER"

    filled-new-array/range {v5 .. v16}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 119
    invoke-virtual {v1, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 121
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x640

    invoke-virtual {v1, v4, v5, v3}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 122
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    nop

    .line 127
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 123
    return-object v2

    .line 125
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_2

    .line 127
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 125
    return-object v2

    .line 127
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 128
    nop

    .line 131
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 132
    nop

    .line 133
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v6, v3

    :goto_0
    const/16 v8, 0x18

    if-ge v5, v8, :cond_8

    .line 134
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->access$000(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 135
    invoke-static {v8}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 136
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 137
    const-string v10, "lock"

    invoke-static {v8, v10}, Lcom/drivedeck/rear/VwLiveCommand;->access$200(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v10

    .line 138
    if-nez v10, :cond_3

    move-object v10, v8

    :cond_3
    invoke-virtual {v10, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 140
    invoke-virtual {v9, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    cmp-long v12, v6, v3

    if-lez v12, :cond_4

    sub-long v12, v10, v6

    const-wide/16 v14, 0x28a

    cmp-long v12, v12, v14

    if-ltz v12, :cond_4

    return-object v8

    .line 141
    :cond_4
    invoke-virtual {v9, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    cmp-long v8, v6, v3

    if-nez v8, :cond_6

    .line 142
    :cond_5
    invoke-virtual {v1, v9}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 143
    move-wide v6, v10

    .line 145
    :cond_6
    goto :goto_1

    :cond_7
    move-wide v6, v3

    .line 146
    :goto_1
    const-wide/16 v8, 0x78

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    .line 133
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 148
    :cond_8
    return-object v2

    .line 127
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 128
    throw v0
.end method

.method root()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iget v3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "com.dssomobile.oneApp"

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 108
    :catch_0
    move-exception v1

    .line 109
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Ljava/io/IOException;

    if-eqz v2, :cond_0

    return-object v0

    .line 110
    :cond_0
    throw v1
.end method

.method scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le v0, v1, :cond_5

    if-eqz p1, :cond_5

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 182
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    const/16 v1, 0xc8

    if-lt p1, v1, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    const/16 v1, 0x190

    if-ge p1, v1, :cond_1

    goto :goto_2

    .line 183
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    iget p1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    if-eqz p2, :cond_2

    const v2, 0x3f4a3d71    # 0.79f

    goto :goto_0

    :cond_2
    const v2, 0x3ea3d70a    # 0.32f

    :goto_0
    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int v5, p1, v1

    iget p1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    if-eqz p2, :cond_3

    const p2, 0x3f147ae1    # 0.58f

    goto :goto_1

    :cond_3
    const p2, 0x3f1eb852    # 0.62f

    :goto_1
    mul-float/2addr v0, p2

    float-to-int p2, v0

    add-int v7, p1, p2

    .line 184
    const/16 v8, 0x12c

    move v6, v4

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/drivedeck/rear/VwLiveCommand$Session;->swipe(IIIII)Z

    move-result p1

    return p1

    .line 182
    :cond_4
    :goto_2
    return v2

    .line 181
    :cond_5
    :goto_3
    return v2
.end method

.method scrollShortcuts(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 172
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 173
    iget p1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    div-int/lit8 v1, v1, 0x8

    add-int/2addr p1, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    sub-int/2addr v1, v2

    .line 174
    if-eqz p2, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, p1

    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    if-eqz p2, :cond_2

    move v5, p1

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v6

    const/16 v7, 0x10e

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/drivedeck/rear/VwLiveCommand$Session;->swipe(IIIII)Z

    move-result p1

    return p1

    .line 171
    :cond_3
    :goto_2
    const/4 p1, 0x0

    return p1
.end method

.method submit(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result p1

    return p1
.end method

.method tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result p1

    return p1
.end method
