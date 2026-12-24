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


# static fields
.field private static final WAIT_FOR_RESULT:I = 0x1


# instance fields
.field final automation:Landroid/app/UiAutomation;

.field final display:I

.field fastTouchChecked:Z

.field firstTouchAt:J

.field injectEvent:Ljava/lang/reflect/Method;

.field inputManager:Ljava/lang/Object;

.field final method:Ljava/lang/reflect/Method;

.field setDisplayId:Ljava/lang/reflect/Method;

.field submitted:Z

.field triggerAt:J


# direct methods
.method constructor <init>(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;I)V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iput p3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    return-void
.end method

.method private markTouch()V
    .locals 4

    .line 230
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    .line 231
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->triggerAt:J

    .line 232
    iget-wide v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->firstTouchAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->triggerAt:J

    iput-wide v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->firstTouchAt:J

    .line 233
    :cond_0
    return-void
.end method

.method private prepareFastTouch()Z
    .locals 7

    .line 202
    iget-boolean v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->fastTouchChecked:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 203
    iput-boolean v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->fastTouchChecked:Z

    .line 205
    :try_start_0
    const-string v0, "android.hardware.input.InputManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 206
    const-string v3, "injectInputEvent"

    const-class v4, Landroid/view/InputEvent;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 207
    const-class v4, Landroid/view/InputEvent;

    const-string v5, "setDisplayId"

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 208
    const-string v5, "getInstance"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v5, v2, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 209
    iput-object v3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->injectEvent:Ljava/lang/reflect/Method;

    iput-object v4, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->setDisplayId:Ljava/lang/reflect/Method;

    iput-object v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->inputManager:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    goto :goto_0

    .line 210
    :catch_0
    move-exception v0

    .line 214
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->inputManager:Ljava/lang/Object;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method private swipe(IIIII)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 253
    new-instance v0, Ljava/lang/ProcessBuilder;

    iget v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    .line 254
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

    .line 253
    :goto_0
    return p1
.end method

.method private tap(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;Z)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 174
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 190
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 174
    if-le v0, v2, :cond_b

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "com.dssomobile.oneApp"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 175
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 176
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    const/16 v5, 0x18

    if-lt v4, v5, :cond_a

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-ge v4, v5, :cond_1

    goto/16 :goto_1

    .line 178
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    .line 179
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v6, "android.widget.CheckBox"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/2addr v5, p1

    .line 180
    :cond_2
    if-eqz p2, :cond_4

    .line 181
    iget p1, p2, Landroid/graphics/Point;->x:I

    iget v4, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, p1, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    .line 182
    :cond_3
    iget v4, p2, Landroid/graphics/Point;->x:I

    iget v5, p2, Landroid/graphics/Point;->y:I

    move v10, v4

    move v11, v5

    goto :goto_0

    .line 180
    :cond_4
    move v10, v4

    move v11, v5

    .line 184
    :goto_0
    invoke-direct {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->prepareFastTouch()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 185
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 186
    const/4 v9, 0x0

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/drivedeck/rear/VwLiveCommand$Session;->touchEvent(JIII)Landroid/view/MotionEvent;

    move-result-object p1

    .line 187
    const/4 v9, 0x1

    invoke-direct/range {v6 .. v11}, Lcom/drivedeck/rear/VwLiveCommand$Session;->touchEvent(JIII)Landroid/view/MotionEvent;

    move-result-object p2

    .line 189
    if-eqz p3, :cond_5

    :try_start_0
    invoke-direct {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->markTouch()V

    .line 190
    :cond_5
    iget-object p3, v6, Lcom/drivedeck/rear/VwLiveCommand$Session;->injectEvent:Ljava/lang/reflect/Method;

    iget-object v0, v6, Lcom/drivedeck/rear/VwLiveCommand$Session;->inputManager:Ljava/lang/Object;

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    .line 191
    iget-object v0, v6, Lcom/drivedeck/rear/VwLiveCommand$Session;->injectEvent:Ljava/lang/reflect/Method;

    iget-object v4, v6, Lcom/drivedeck/rear/VwLiveCommand$Session;->inputManager:Ljava/lang/Object;

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 192
    if-eqz p3, :cond_6

    if-eqz v0, :cond_6

    move v1, v2

    .line 194
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 192
    return v1

    .line 194
    :catchall_0
    move-exception v0

    move-object p3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->recycle()V

    .line 195
    throw p3

    .line 197
    :cond_7
    move-object v6, p0

    if-eqz p3, :cond_8

    invoke-direct {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->markTouch()V

    .line 198
    :cond_8
    new-instance p1, Ljava/lang/ProcessBuilder;

    iget p2, v6, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const-string v3, "input"

    const-string v4, "-d"

    const-string v6, "tap"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-nez p1, :cond_9

    move v1, v2

    :cond_9
    return v1

    .line 176
    :cond_a
    :goto_1
    return v1

    .line 174
    :cond_b
    :goto_2
    return v1
.end method

.method private touchEvent(JIII)Landroid/view/MotionEvent;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    int-to-float v5, p4

    int-to-float v6, p5

    const/4 v7, 0x0

    move-wide v0, p1

    move v4, p3

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 220
    const/16 p2, 0x1002

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->setSource(I)V

    .line 221
    iget-object p2, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->setDisplayId:Ljava/lang/reflect/Method;

    iget p3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    return-object p1

    .line 223
    :catch_0
    move-exception v0

    move-object p2, v0

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 225
    throw p2
.end method


# virtual methods
.method back()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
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

    .line 245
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

    .line 131
    move-object/from16 v0, p0

    iget v1, v0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_0

    return-object v2

    .line 132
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

    .line 135
    invoke-virtual {v1, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 137
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x640

    invoke-virtual {v1, v4, v5, v3}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 138
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    nop

    .line 143
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 139
    return-object v2

    .line 141
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_2

    .line 143
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 141
    return-object v2

    .line 143
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 144
    nop

    .line 147
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 148
    nop

    .line 149
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v6, v3

    :goto_0
    const/16 v8, 0x18

    if-ge v5, v8, :cond_8

    .line 150
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->access$000(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 151
    invoke-static {v8}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 152
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 153
    const-string v10, "lock"

    invoke-static {v8, v10}, Lcom/drivedeck/rear/VwLiveCommand;->access$200(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v10

    .line 154
    if-nez v10, :cond_3

    move-object v10, v8

    :cond_3
    invoke-virtual {v10, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 155
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 156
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

    .line 157
    :cond_4
    invoke-virtual {v9, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    cmp-long v8, v6, v3

    if-nez v8, :cond_6

    .line 158
    :cond_5
    invoke-virtual {v1, v9}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 159
    move-wide v6, v10

    .line 161
    :cond_6
    goto :goto_1

    :cond_7
    move-wide v6, v3

    .line 162
    :goto_1
    const-wide/16 v8, 0x78

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    .line 149
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 164
    :cond_8
    return-object v2

    .line 143
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 144
    throw v0
.end method

.method returnTowardTop(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 236
    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 237
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 238
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 239
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    iget v1, v0, Landroid/graphics/Rect;->top:I

    div-int/lit8 v3, p1, 0x4

    add-int/2addr v3, v1

    .line 240
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    iget v0, v0, Landroid/graphics/Rect;->top:I

    mul-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x4

    add-int v5, v0, p1

    .line 239
    const/16 v6, 0x12c

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/drivedeck/rear/VwLiveCommand$Session;->swipe(IIIII)Z

    move-result p1

    return p1
.end method

.method root()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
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

    .line 124
    :catch_0
    move-exception v1

    .line 125
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Ljava/io/IOException;

    if-eqz v2, :cond_0

    return-object v0

    .line 126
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

    .line 257
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le v0, v1, :cond_5

    if-eqz p1, :cond_5

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 258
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

    .line 259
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

    .line 260
    const/16 v8, 0x12c

    move v6, v4

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/drivedeck/rear/VwLiveCommand$Session;->swipe(IIIII)Z

    move-result p1

    return p1

    .line 258
    :cond_4
    :goto_2
    return v2

    .line 257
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

    .line 247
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

    .line 248
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 249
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

    .line 250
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

    const/16 v7, 0xd2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/drivedeck/rear/VwLiveCommand$Session;->swipe(IIIII)Z

    move-result p1

    return p1

    .line 247
    :cond_3
    :goto_2
    const/4 p1, 0x0

    return p1
.end method

.method submit(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 169
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;Z)Z

    move-result p1

    return p1
.end method

.method submit(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;Z)Z

    move-result p1

    return p1
.end method

.method tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;Z)Z

    move-result p1

    return p1
.end method
