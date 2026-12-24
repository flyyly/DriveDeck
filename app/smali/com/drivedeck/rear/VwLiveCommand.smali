.class public final Lcom/drivedeck/rear/VwLiveCommand;
.super Ljava/lang/Object;
.source "VwLiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/VwLiveCommand$Session;
    }
.end annotation


# static fields
.field private static final BATTERY:Ljava/util/regex/Pattern;

.field private static final COMPACT:Ljava/util/regex/Pattern;

.field private static final CONTROL_IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONTROL_LABELS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAUNCHER:Ljava/lang/String; = "com.dssomobile.oneApp/com.dssomobile.oneapp.app.app.MainActivity"

.field private static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final SHORTCUT_PREFIX:Ljava/lang/String; = "CarControlSwitchComponent_"

.field private static final START_COUNTDOWN:Ljava/util/regex/Pattern;

.field private static final TEMP:Ljava/util/regex/Pattern;

.field private static final UNLOCK_ONLY:Ljava/lang/String; = "\u4ec5\u89e3\u9501"

.field private static final UNLOCK_PROMPT:Ljava/lang/String; = "\u8fdc\u7a0b\u89e3\u9501\uff0c\u662f\u5426\u540c\u65f6\u542f\u52a8\u8f66\u8f86\uff1f"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    const-string v0, "[0-9]{2}:[0-9]{2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->START_COUNTDOWN:Ljava/util/regex/Pattern;

    .line 44
    const-string v0, "(?:100|[0-9]{1,2})\\s*[%\uff05]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->BATTERY:Ljava/util/regex/Pattern;

    .line 45
    const-string v0, "^\\s*([0-9]{1,4})\\s*km\\s*\u5269\u4f59\u7535\u91cf\\s*((?:100|[0-9]{1,2})\\s*[%\uff05])"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->COMPACT:Ljava/util/regex/Pattern;

    .line 47
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    .line 50
    const-string v0, "door"

    const-string v1, "\u8f66\u9501"

    const-string v2, "lock"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    const-string v0, "window"

    const-string v1, "\u8f66\u7a97"

    invoke-static {v0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    const-string v0, "trunk"

    const-string v1, "\u540e\u5907\u7bb1"

    invoke-static {v0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v0, "honk"

    const-string v1, "\u9e23\u7b1b"

    const-string v2, "find"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v0, "flash"

    const-string v1, "\u95ea\u706f"

    invoke-static {v0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v0, "start"

    const-string v1, "\u8fdc\u7a0b\u542f\u52a8"

    invoke-static {v0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v0, "tempLock"

    const-string v1, "\u4e34\u505c"

    const-string v2, "parking"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const-string v0, "closeAllWindows"

    const-string v1, "\u4e00\u952e\u5347\u7a97"

    const-string v2, "closeWindows"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "behindSkySunShade"

    const-string v1, "\u906e\u9633\u5e18"

    const-string v2, "sunshade"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "sunroof"

    const-string v1, "\u5929\u7a97"

    invoke-static {v0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "trunkPower"

    const-string v1, "12V\u7535\u6e90"

    const-string v2, "power12v"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "batteryWarm"

    const-string v1, "\u7535\u6c60\u9884\u70ed"

    const-string v2, "preheat"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "quickWarm"

    const-string v1, "\u6781\u901f\u5347\u6e29"

    const-string v2, "warm"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v0, "quickCool"

    const-string v1, "\u6781\u901f\u964d\u6e29"

    const-string v2, "cool"

    invoke-static {v2, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    const-string v0, "(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->TEMP:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->vehicleRoot(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 0

    .line 31
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 0

    .line 31
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    return-object p0
.end method

.method private static action(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 526
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const-string v1, "not_ready"

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    const-string p0, "\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 527
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "unavailable"

    if-nez v0, :cond_1

    const-string p0, "\u5b98\u65b9 App \u672a\u63d0\u4f9b\u6b64\u529f\u80fd"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 528
    :cond_1
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->vehicleRoot(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 529
    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->reconnect()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 530
    :cond_2
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string p0, "\u5b98\u65b9\u8f66\u8f86\u9875\u5c1a\u672a\u8fde\u63a5"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 531
    :cond_3
    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 532
    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    const-string v6, "\u5b98\u65b9\u5feb\u6377\u5165\u53e3\u6b63\u5728\u66f4\u65b0"

    if-nez v5, :cond_8

    .line 533
    const-string v4, "warm"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "cool"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_0

    .line 534
    :cond_4
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->locate(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 535
    if-nez v0, :cond_5

    const-string p0, "\u8bf7\u5148\u5728\u5b98\u65b9 App \u7684\u9996\u9875\u6dfb\u52a0\u8be5\u5feb\u6377\u8f66\u63a7"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 536
    :cond_5
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 537
    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 538
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-nez v5, :cond_8

    :cond_6
    invoke-static {v1, v6}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 533
    :cond_7
    :goto_0
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->climateAction(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 540
    :cond_8
    const-string v5, "start"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->startPending(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-eqz v5, :cond_9

    const-string p0, "already"

    const-string p1, "\u8fdc\u7a0b\u542f\u52a8\u5012\u8ba1\u65f6\u8fdb\u884c\u4e2d"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "active"

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 541
    :cond_9
    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->clearShortcutPoint(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Point;

    move-result-object v5

    .line 542
    if-nez v5, :cond_e

    .line 543
    invoke-virtual {p0, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v0

    const-string v4, "\u5b98\u65b9\u5feb\u6377\u63a7\u4ef6\u88ab\u906e\u6321"

    if-nez v0, :cond_a

    invoke-static {v3, v4}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 544
    :cond_a
    const-wide/16 v7, 0xc8

    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    .line 545
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 546
    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 547
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-static {v0, v5}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-nez v7, :cond_b

    goto :goto_1

    .line 548
    :cond_b
    invoke-static {v0, v5}, Lcom/drivedeck/rear/VwLiveCommand;->clearShortcutPoint(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Point;

    move-result-object v6

    .line 549
    if-nez v6, :cond_c

    invoke-static {v3, v4}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_c
    move-object v4, v5

    move-object v5, v6

    goto :goto_2

    .line 547
    :cond_d
    :goto_1
    invoke-static {v1, v6}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 551
    :cond_e
    :goto_2
    const-string v6, "lock"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    if-eqz p2, :cond_13

    .line 552
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x898

    add-long/2addr v5, v7

    .line 553
    :cond_f
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v7

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    const-string v9, "\u5b98\u65b9\u8f66\u9501\u6b63\u5728\u540c\u6b65"

    if-eq v7, v8, :cond_11

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    cmp-long v7, v7, v5

    if-gez v7, :cond_11

    .line 554
    const-wide/16 v7, 0x82

    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    .line 555
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 556
    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 557
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-nez v7, :cond_f

    :cond_10
    invoke-static {v1, v9}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 559
    :cond_11
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v1

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eq v1, p2, :cond_12

    const-string p0, "state_pending"

    invoke-static {p0, v9}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 560
    :cond_12
    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->clearShortcutPoint(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Point;

    move-result-object v5

    .line 561
    if-nez v5, :cond_13

    const-string p0, "\u5b98\u65b9\u8f66\u9501\u88ab\u906e\u6321"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 563
    :cond_13
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result p2

    .line 564
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v0

    .line 565
    invoke-virtual {p0, v4, v5}, Lcom/drivedeck/rear/VwLiveCommand$Session;->submit(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Point;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 566
    iget-boolean p0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    if-eqz p0, :cond_14

    const-string p0, "submitted"

    const-string p1, "\u8f66\u63a7\u5df2\u53d1\u51fa\uff0c\u7b49\u5f85\u5b98\u65b9\u56de\u6267"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_3

    .line 567
    :cond_14
    const-string p0, "\u5b98\u65b9\u8f66\u63a7\u63a7\u4ef6\u5f53\u524d\u65e0\u6cd5\u64cd\u4f5c"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 566
    :goto_3
    return-object p0

    .line 568
    :cond_15
    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->isToggle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    goto :goto_4

    :cond_16
    const/4 p2, 0x0

    :goto_4
    invoke-static {p0, p1, p2, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static clearShortcutPoint(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Point;
    .locals 13

    .line 452
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 453
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 454
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 455
    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/drivedeck/rear/VwLiveCommand;->overlappingButtons(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Ljava/util/List;I)V

    .line 456
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 457
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    iget v3, v0, Landroid/graphics/Rect;->top:I

    div-int/lit8 v4, p0, 0x2

    add-int/2addr v3, v4

    .line 458
    neg-int v4, p0

    div-int/lit8 v4, v4, 0x4

    div-int/lit8 p0, p0, 0x4

    filled-new-array {v2, v4, p0}, [I

    move-result-object p0

    move v4, v2

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_4

    aget v6, p0, v4

    .line 459
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    neg-int v7, v7

    div-int/lit8 v7, v7, 0x4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v8

    div-int/lit8 v8, v8, 0x4

    filled-new-array {v2, v7, v8}, [I

    move-result-object v7

    move v8, v2

    :goto_1
    if-ge v8, v5, :cond_3

    aget v9, v7, v8

    .line 460
    add-int/2addr v9, p1

    add-int v10, v3, v6

    .line 461
    nop

    .line 462
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Rect;

    invoke-virtual {v12, v9, v10}, Landroid/graphics/Rect;->contains(II)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v11, 0x1

    goto :goto_2

    :cond_1
    move v11, v2

    .line 463
    :goto_2
    if-nez v11, :cond_2

    invoke-virtual {v0, v9, v10}, Landroid/graphics/Rect;->contains(II)Z

    move-result v11

    if-eqz v11, :cond_2

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v9, v10}, Landroid/graphics/Point;-><init>(II)V

    return-object p0

    .line 459
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 458
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 466
    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static climateAction(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 582
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 583
    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateCardVisible(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->returnTowardTop(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 584
    const-wide/16 v0, 0xc8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 585
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 587
    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_2

    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateCardVisible(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 588
    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateBelow(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    invoke-virtual {p0, v0, v4}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 589
    :cond_1
    const-wide/16 v0, 0xb4

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 590
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 587
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 592
    :cond_2
    :goto_1
    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateCardVisible(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    const-string v3, "unavailable"

    if-eqz v0, :cond_a

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_5

    .line 595
    :cond_3
    const-string v0, "warm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "_CarHvacModeState__quickWarm"

    goto :goto_2

    :cond_4
    const-string v0, "_CarHvacModeState__quickCool"

    .line 596
    :goto_2
    move v1, v2

    :goto_3
    const/16 v4, 0xe

    if-ge v1, v4, :cond_9

    .line 597
    const-wide/16 v4, 0x41

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 598
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 599
    invoke-static {v4, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 600
    invoke-static {v5, p1}, Lcom/drivedeck/rear/VwLiveCommand;->climateModeButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 596
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 601
    :cond_5
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v1

    .line 602
    invoke-virtual {p0, v5}, Lcom/drivedeck/rear/VwLiveCommand$Session;->submit(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 603
    iget-boolean p0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    if-eqz p0, :cond_6

    const-string p0, "submitted"

    const-string p1, "\u8f66\u63a7\u5df2\u53d1\u51fa\uff0c\u7b49\u5f85\u5b98\u65b9\u56de\u6267"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_4

    .line 604
    :cond_6
    const-string p0, "\u5b98\u65b9\u7a7a\u8c03\u6a21\u5f0f\u5f53\u524d\u65e0\u6cd5\u64cd\u4f5c"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 603
    :goto_4
    return-object p0

    .line 605
    :cond_7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v4, p1, v1}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v3, v1, v2}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    .line 606
    const-string v1, "status"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "authorization"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 607
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 608
    invoke-static {v1, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    .line 610
    :cond_8
    return-object p1

    .line 612
    :cond_9
    const-string p0, "\u5b98\u65b9 App \u672a\u63d0\u4f9b\u6b64\u7a7a\u8c03\u6a21\u5f0f"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 593
    :cond_a
    :goto_5
    const-string p0, "\u5b98\u65b9\u7a7a\u8c03\u9875\u5f53\u524d\u4e0d\u53ef\u7528"

    invoke-static {v3, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static climateBelow(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4

    .line 323
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 324
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 325
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    int-to-float p0, p0

    iget p1, v3, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v3

    add-float/2addr p1, v2

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    .line 327
    :cond_1
    const-string p1, "\u5feb\u6377\u8f66\u63a7"

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    if-nez p1, :cond_3

    sget-object p1, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    .line 328
    const-string v2, "lock"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_2

    :cond_3
    :goto_1
    nop

    .line 327
    :goto_2
    return v0
.end method

.method private static climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateCards(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static climateCardVisible(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4

    .line 572
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 573
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 574
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 575
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p0

    .line 576
    iget p1, v2, Landroid/graphics/Rect;->top:I

    int-to-float p0, p0

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr p1, v3

    iput p1, v2, Landroid/graphics/Rect;->top:I

    .line 577
    iget p1, v2, Landroid/graphics/Rect;->bottom:I

    const v3, 0x3dae147b    # 0.085f

    mul-float/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    sub-int/2addr p1, p0

    iput p1, v2, Landroid/graphics/Rect;->bottom:I

    .line 578
    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p0

    const/16 p1, 0x23

    if-lt p0, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 572
    :cond_2
    :goto_0
    return v0
.end method

.method private static climateCards(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;I)V"
        }
    .end annotation

    .line 761
    if-eqz p0, :cond_3

    const/16 v0, 0x3c

    if-gt p2, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 762
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8f66\u5185\u6e29\u5ea6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 763
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 765
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lcom/drivedeck/rear/VwLiveCommand;->climateCards(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 766
    :cond_2
    return-void

    .line 761
    :cond_3
    :goto_1
    return-void
.end method

.method private static climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 4

    .line 866
    const-string v0, ""

    if-eqz p0, :cond_4

    const/16 v1, 0x8

    if-gt p1, v1, :cond_4

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 867
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getStateDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 868
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveBridge;->climateMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 869
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 870
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 871
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 872
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 870
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 874
    :cond_3
    return-object v0

    .line 866
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static climateModeButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .locals 2

    .line 616
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 617
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 618
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.widget.CheckBox"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    .line 619
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 616
    :goto_0
    return p0
.end method

.method private static collectTemperatures(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;I)V"
        }
    .end annotation

    .line 827
    if-eqz p0, :cond_3

    const/16 v0, 0x28

    if-gt p2, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 828
    :cond_0
    const-string v0, "^\\s*(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 829
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 830
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    add-int/lit8 v3, p2, 0x1

    invoke-static {v1, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->collectTemperatures(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 831
    :cond_2
    return-void

    .line 827
    :cond_3
    :goto_1
    return-void
.end method

.method private static detailMode(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;ILandroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 16

    .line 835
    const-string v1, ""

    const-string v2, "4"

    const-string v3, "keyevent"

    const-string v4, "-d"

    const-string v5, "input"

    .line 837
    const/4 v6, 0x0

    :try_start_0
    const-string v0, "(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-static/range {p3 .. p3}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 838
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v7, :cond_0

    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v8

    .line 839
    :goto_0
    const/16 v7, 0x10

    move-object/from16 v10, p3

    invoke-virtual {v10, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 840
    if-nez v7, :cond_2

    .line 857
    if-eqz v7, :cond_1

    .line 859
    :try_start_1
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v4, v6, v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 860
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 840
    :cond_1
    return-object v1

    .line 841
    :cond_2
    move v10, v6

    :goto_2
    const/4 v11, 0x6

    if-ge v10, v11, :cond_e

    .line 842
    const-wide/16 v11, 0xa0

    :try_start_2
    invoke-static {v11, v12}, Landroid/os/SystemClock;->sleep(J)V

    .line 843
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "com.dssomobile.oneApp"

    move-object/from16 v13, p0

    filled-new-array {v13, v11, v12}, [Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v12, p1

    invoke-virtual {v12, v8, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 844
    const-string v14, "_CarHvacModeState__quickWarm"

    invoke-static {v11, v14, v6}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v14

    const-string v15, "_CarHvacModeState__quickCool"

    invoke-static {v11, v15, v6}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v15

    .line 845
    if-eqz v14, :cond_d

    if-nez v15, :cond_3

    goto/16 :goto_8

    .line 846
    :cond_3
    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v10, "heat"

    if-eqz v8, :cond_5

    :try_start_3
    invoke-virtual {v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v8, :cond_5

    .line 857
    if-eqz v7, :cond_4

    .line 859
    :try_start_4
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v5, v4, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    .line 860
    :catch_1
    move-exception v0

    :goto_3
    nop

    .line 846
    :cond_4
    return-object v10

    .line 847
    :cond_5
    :try_start_5
    invoke-virtual {v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v12, "cool"

    if-eqz v8, :cond_7

    :try_start_6
    invoke-virtual {v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-nez v8, :cond_7

    .line 857
    if-eqz v7, :cond_6

    .line 859
    :try_start_7
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v5, v4, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_4

    .line 860
    :catch_2
    move-exception v0

    :goto_4
    nop

    .line 847
    :cond_6
    return-object v12

    .line 848
    :cond_7
    :try_start_8
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v11, v8, v6}, Lcom/drivedeck/rear/VwLiveCommand;->collectTemperatures(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    .line 849
    if-eqz v0, :cond_b

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-ne v11, v9, :cond_b

    .line 850
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    sub-float/2addr v6, v0

    .line 851
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v6, v0

    if-lez v0, :cond_9

    .line 857
    if-eqz v7, :cond_8

    .line 859
    :try_start_9
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v5, v4, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_5

    .line 860
    :catch_3
    move-exception v0

    :goto_5
    nop

    .line 851
    :cond_8
    return-object v10

    .line 852
    :cond_9
    const/high16 v0, -0x41000000    # -0.5f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_b

    .line 857
    if-eqz v7, :cond_a

    .line 859
    :try_start_a
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v5, v4, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    goto :goto_6

    .line 860
    :catch_4
    move-exception v0

    :goto_6
    nop

    .line 852
    :cond_a
    return-object v12

    .line 854
    :cond_b
    nop

    .line 857
    if-eqz v7, :cond_c

    .line 859
    :try_start_b
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v4, v6, v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5

    goto :goto_7

    .line 860
    :catch_5
    move-exception v0

    :goto_7
    nop

    .line 854
    :cond_c
    return-object v1

    .line 841
    :cond_d
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2

    .line 857
    :catchall_0
    move-exception v0

    move-object v1, v0

    move v6, v7

    goto :goto_9

    .line 856
    :catch_6
    move-exception v0

    move v6, v7

    goto :goto_b

    .line 857
    :cond_e
    if-eqz v7, :cond_10

    .line 859
    :try_start_c
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v4, v6, v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    goto :goto_c

    .line 857
    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_9
    if-eqz v6, :cond_f

    .line 859
    :try_start_d
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v4, v6, v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_7

    goto :goto_a

    .line 860
    :catch_7
    move-exception v0

    :goto_a
    nop

    .line 861
    :cond_f
    throw v1

    .line 856
    :catch_8
    move-exception v0

    .line 857
    :goto_b
    if-eqz v6, :cond_10

    .line 859
    :try_start_e
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v4, v6, v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_9

    goto :goto_c

    .line 860
    :catch_9
    move-exception v0

    :goto_c
    nop

    .line 862
    :cond_10
    return-object v1
.end method

.method private static exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 427
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 428
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static failure(Z)Ljava/lang/String;
    .locals 1

    .line 436
    if-eqz p0, :cond_0

    :try_start_0
    const-string p0, "submitted"

    const-string v0, "\u5df2\u63d0\u4ea4\u5b98\u65b9\u8f66\u63a7\uff0c\u7b49\u5f85\u8f66\u8f86\u53cd\u9988"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 437
    :cond_0
    const-string p0, "not_ready"

    const-string v0, "\u5b98\u65b9\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 436
    :goto_0
    return-object p0

    .line 438
    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;
    .locals 7

    .line 728
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 729
    :cond_0
    const-string v1, "lock"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 730
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u4e0a\u9501"

    goto :goto_0

    :cond_1
    const-string p1, "\u89e3\u9501"

    .line 731
    :goto_0
    const-string p2, "\u5931\u8d25"

    const-string v1, "\u8d85\u65f6"

    const-string v4, "\u6210\u529f"

    filled-new-array {v4, p2, v1}, [Ljava/lang/String;

    move-result-object p2

    move v1, v3

    :goto_1
    const/4 v4, 0x3

    if-ge v1, v4, :cond_3

    aget-object v4, p2, v1

    .line 732
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8f66\u8f86"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 733
    invoke-static {p0, v4, v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    if-eqz v5, :cond_2

    return-object v4

    .line 731
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 735
    :cond_3
    return-object v0

    .line 737
    :cond_4
    const-string p2, "find"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "\u5bfb\u8f66\u6210\u529f"

    invoke-static {p0, p2, v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    return-object p2

    .line 738
    :cond_5
    const-string p2, "closeWindows"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p1, "\u8f66\u7a97"

    goto :goto_2

    :cond_6
    sget-object p2, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_2
    invoke-static {p0, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->officialFeedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 419
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const/16 v1, 0x3c

    if-gt p3, v1, :cond_5

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 420
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    .line 421
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz p2, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :goto_0
    return-object p0

    .line 422
    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p3, 0x1

    invoke-static {v2, p1, p2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 423
    :cond_4
    return-object v0

    .line 419
    :cond_5
    :goto_2
    return-object v0
.end method

.method private static findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 818
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    const/16 v1, 0x3c

    if-gt p2, v1, :cond_4

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 819
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 820
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 821
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    .line 820
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 823
    :cond_3
    return-object v0

    .line 818
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    .line 355
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 356
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 357
    :cond_0
    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 358
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object v1, p0

    :cond_1
    return-object v1
.end method

.method private static isToggle(Ljava/lang/String;)Z
    .locals 3

    .line 623
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "flash"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "closeWindows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "find"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 625
    return v1

    .line 624
    :pswitch_0
    return v2

    :sswitch_data_0
    .sparse-switch
        0x2ff5b9 -> :sswitch_2
        0x43356b -> :sswitch_1
        0x5cfeff0 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 755
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 756
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 757
    :cond_0
    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$run$0([Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->worker([Ljava/lang/String;)V

    return-void
.end method

.method private static locate(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 496
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x4

    if-ge v1, v3, :cond_a

    invoke-static {p2}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 497
    invoke-static {p2, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 498
    invoke-static {p2, v4}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    .line 499
    :cond_0
    invoke-static {p2}, Lcom/drivedeck/rear/VwLiveCommand;->shortcutStrip(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 500
    if-eqz v5, :cond_6

    .line 502
    new-array p2, v3, [Z

    fill-array-data p2, :array_0

    :goto_1
    if-ge v0, v3, :cond_5

    aget-boolean v1, p2, v0

    .line 503
    invoke-virtual {p0, v5, v1}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scrollShortcuts(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    .line 504
    :cond_1
    const-wide/16 v4, 0x82

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 505
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 506
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-nez v4, :cond_2

    return-object v2

    .line 507
    :cond_2
    invoke-static {v1, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 508
    invoke-static {v1, v4}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-eqz v5, :cond_3

    return-object v4

    .line 509
    :cond_3
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveCommand;->shortcutStrip(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 510
    if-nez v5, :cond_4

    goto :goto_2

    .line 502
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 512
    :cond_5
    :goto_2
    return-object v2

    .line 514
    :cond_6
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 515
    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 516
    if-eqz v4, :cond_7

    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 517
    :cond_7
    if-eqz v4, :cond_8

    iget v4, v5, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, v3, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const v6, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v6

    add-float/2addr v5, v3

    cmpl-float v3, v4, v5

    if-ltz v3, :cond_8

    const/4 v3, 0x1

    goto :goto_3

    :cond_8
    move v3, v0

    .line 518
    :goto_3
    invoke-virtual {p0, p2, v3}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result p2

    if-nez p2, :cond_9

    goto :goto_4

    .line 519
    :cond_9
    const-wide/16 v2, 0xb4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    .line 520
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p2

    .line 496
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 522
    :cond_a
    :goto_4
    return-object v2

    nop

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x0t
        0x0t
    .end array-data
.end method

.method private static mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4

    .line 332
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 333
    :cond_0
    const-string v1, "_CarMileagePowerState_cruisingRange"

    invoke-static {p0, v1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 334
    :cond_1
    sget-object v1, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v3, "lock"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    return v2

    .line 335
    :cond_2
    const-string v1, "\u5269\u4f59\u7535\u91cf"

    invoke-static {p0, v1, v0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    if-eqz p0, :cond_3

    move v0, v2

    :cond_3
    return v0
.end method

.method private static officialFeedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    .line 742
    const-string v0, ""

    if-eqz p1, :cond_5

    if-eqz p0, :cond_5

    const/16 v1, 0x3c

    if-gt p2, v1, :cond_5

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 743
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 744
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2d

    if-gt v2, v3, :cond_2

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 745
    const-string v2, "\u6210\u529f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u5931\u8d25"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u5df2\u5f00\u542f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u5df2\u5173\u95ed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 746
    const-string v2, "\u5df2\u542f\u52a8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u5df2\u505c\u6b62"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u65e0\u6cd5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u8d85\u65f6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    return-object v1

    .line 747
    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 748
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->officialFeedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 749
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    return-object v2

    .line 747
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 751
    :cond_4
    return-object v0

    .line 742
    :cond_5
    :goto_1
    return-object v0
.end method

.method private static officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 642
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    const-string v2, "unavailable"

    if-gt v0, v1, :cond_0

    const-string p0, "\u5b98\u65b9\u8f66\u63a7\u8fde\u63a5\u5df2\u5931\u6548"

    invoke-static {v2, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 643
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 644
    invoke-static {v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 645
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string p0, "\u5b98\u65b9\u5b89\u5168\u63d0\u793a\u5df2\u5931\u6548"

    invoke-static {v2, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 646
    :cond_1
    const-string v3, "\u5173\u95ed"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 647
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v3

    .line 648
    if-eqz p2, :cond_2

    const-string v4, "\u786e\u8ba4"

    goto :goto_0

    :cond_2
    const-string v4, "\u53d6\u6d88"

    :goto_0
    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 649
    const-string v4, "\u5b98\u65b9\u5b89\u5168\u63d0\u793a\u5f53\u524d\u4e0d\u53ef\u64cd\u4f5c"

    if-nez v0, :cond_3

    invoke-static {v2, v4}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 650
    :cond_3
    if-eqz p2, :cond_6

    .line 651
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->submit(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 652
    iget-boolean p0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    if-eqz p0, :cond_4

    const-string p0, "submitted"

    const-string p1, "\u8f66\u63a7\u5df2\u53d1\u51fa\uff0c\u7b49\u5f85\u5b98\u65b9\u56de\u6267"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_1

    .line 653
    :cond_4
    invoke-static {v2, v4}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 652
    :goto_1
    return-object p0

    .line 654
    :cond_5
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v3, v0}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 656
    :cond_6
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p0

    if-nez p0, :cond_7

    invoke-static {v2, v4}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 657
    :cond_7
    const-string p0, "cancelled"

    const-string p1, "\u5df2\u53d6\u6d88"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static overlappingButtons(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;I)V"
        }
    .end annotation

    .line 471
    if-eqz p0, :cond_5

    const/16 v0, 0x3c

    if-gt p4, v0, :cond_5

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 472
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 473
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 474
    invoke-static {v0, p2}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 475
    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 476
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-nez v2, :cond_3

    .line 477
    const-string v2, "android.widget.ImageView"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "android.widget.Button"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 478
    :cond_2
    const/4 v1, -0x3

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Rect;->inset(II)V

    .line 479
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 481
    :cond_3
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 482
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    add-int/lit8 v2, p4, 0x1

    invoke-static {v1, p1, p2, p3, v2}, Lcom/drivedeck/rear/VwLiveCommand;->overlappingButtons(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Ljava/util/List;I)V

    .line 481
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 483
    :cond_4
    return-void

    .line 471
    :cond_5
    :goto_1
    return-void
.end method

.method private static powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7

    .line 405
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 406
    :cond_0
    nop

    .line 407
    const/4 v1, 0x0

    move-object v2, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 408
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 409
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "android.widget.ImageView"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.dssomobile.oneApp"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 410
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 411
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v5

    const/16 v6, 0x18

    if-lt v5, v6, :cond_3

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-ge v4, v6, :cond_1

    goto :goto_1

    .line 412
    :cond_1
    if-eqz v2, :cond_2

    return-object v0

    :cond_2
    move-object v2, v3

    .line 407
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 415
    :cond_4
    return-object v2
.end method

.method private static powerState(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 13

    .line 770
    const-string v0, "unknown"

    .line 772
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 773
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 774
    invoke-virtual {p0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 775
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "android.widget.ImageView"

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 776
    invoke-virtual {v5, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    goto :goto_1

    .line 773
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 779
    :cond_1
    :goto_1
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 813
    nop

    .line 779
    return-object v0

    .line 780
    :cond_2
    new-instance p0, Ljava/lang/ProcessBuilder;

    const-string v4, "dumpsys"

    const-string v5, "SurfaceFlinger"

    const-string v6, "--display-id"

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 781
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 782
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 783
    const/16 v7, 0x800

    :try_start_1
    new-array v7, v7, [B

    .line 784
    :cond_3
    invoke-virtual {v6, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_4

    invoke-virtual {v5, v7, v3, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/high16 v9, 0x10000

    if-le v8, v9, :cond_3

    .line 785
    :cond_4
    if-eqz v6, :cond_5

    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 786
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-eqz p0, :cond_6

    .line 813
    nop

    .line 786
    return-object v0

    .line 787
    :cond_6
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 788
    const-string v5, "(?m)^Display ([0-9]+) \\(Virtual display\\): displayName=\"DriveDeckWaker\"\\s*$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 789
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_7

    .line 813
    nop

    .line 789
    return-object v0

    .line 790
    :cond_7
    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 813
    nop

    .line 790
    return-object v0

    .line 791
    :cond_8
    new-instance p0, Ljava/lang/ProcessBuilder;

    const-string v5, "screencap"

    const-string v6, "-d"

    const-string v7, "-p"

    filled-new-array {v5, v6, v4, v7}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 792
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 793
    :try_start_3
    invoke-static {v4, v3}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 794
    if-nez v5, :cond_a

    .line 799
    if-eqz v4, :cond_9

    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 813
    :cond_9
    nop

    .line 794
    return-object v0

    .line 796
    :cond_a
    :try_start_5
    invoke-virtual {v5}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v7

    invoke-virtual {v2, v3, v3, v6, v7}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v6, :cond_c

    .line 798
    :try_start_6
    invoke-virtual {v5}, Landroid/graphics/BitmapRegionDecoder;->recycle()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 799
    if-eqz v4, :cond_b

    :try_start_7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 813
    :cond_b
    nop

    .line 796
    return-object v0

    .line 797
    :cond_c
    :try_start_8
    invoke-virtual {v5, v2, v1}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 798
    :try_start_9
    invoke-virtual {v5}, Landroid/graphics/BitmapRegionDecoder;->recycle()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 799
    if-eqz v4, :cond_d

    :try_start_a
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 800
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_17

    if-nez v1, :cond_e

    goto/16 :goto_4

    .line 801
    :cond_e
    nop

    .line 802
    move p0, v3

    move v4, p0

    move v5, v4

    :goto_2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    if-ge p0, v6, :cond_12

    .line 803
    move v6, v3

    :goto_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ge v6, v7, :cond_11

    .line 804
    invoke-virtual {v1, v6, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    .line 805
    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    and-int/lit16 v7, v7, 0xff

    .line 806
    const/16 v10, 0xaa

    const/16 v11, 0xaf

    if-le v8, v10, :cond_f

    const/16 v10, 0x82

    if-le v9, v10, :cond_f

    if-ge v7, v11, :cond_f

    sub-int v10, v8, v7

    const/16 v12, 0x2d

    if-le v10, v12, :cond_f

    sub-int v10, v9, v7

    const/16 v12, 0x19

    if-le v10, v12, :cond_f

    add-int/lit8 v4, v4, 0x1

    .line 807
    :cond_f
    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-le v10, v11, :cond_10

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int/2addr v10, v7

    const/16 v7, 0x23

    if-ge v10, v7, :cond_10

    add-int/lit8 v5, v5, 0x1

    .line 803
    :cond_10
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 802
    :cond_11
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 810
    :cond_12
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr p0, v2

    div-int/lit16 p0, p0, 0xb4

    const/16 v2, 0xc

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 811
    if-lt v4, p0, :cond_14

    mul-int/lit8 v2, v5, 0x2

    if-le v4, v2, :cond_14

    const-string p0, "on"
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 813
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 811
    :cond_13
    return-object p0

    .line 812
    :cond_14
    if-lt v5, p0, :cond_16

    mul-int/lit8 v4, v4, 0x2

    if-le v5, v4, :cond_16

    :try_start_b
    const-string p0, "off"
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 813
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 812
    :cond_15
    return-object p0

    .line 813
    :cond_16
    if-eqz v1, :cond_1c

    goto :goto_7

    :cond_17
    :goto_4
    if-eqz v1, :cond_18

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 800
    :cond_18
    return-object v0

    .line 798
    :catchall_0
    move-exception p0

    :try_start_c
    invoke-virtual {v5}, Landroid/graphics/BitmapRegionDecoder;->recycle()V

    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 792
    :catchall_1
    move-exception p0

    if-eqz v4, :cond_19

    :try_start_d
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v2

    :try_start_e
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_19
    :goto_5
    throw p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 782
    :catchall_3
    move-exception p0

    if-eqz v6, :cond_1a

    :try_start_f
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v2

    :try_start_10
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a
    :goto_6
    throw p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 813
    :catchall_5
    move-exception p0

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1b
    throw p0

    :catch_0
    move-exception p0

    if-eqz v1, :cond_1c

    :goto_7
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 814
    :cond_1c
    return-object v0
.end method

.method private static read(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 265
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 266
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->vehicleRoot(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 267
    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V

    .line 268
    iget v3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_3

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 269
    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 270
    if-eqz v2, :cond_3

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 271
    if-eqz p1, :cond_0

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->powerState(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "unknown"

    :goto_0
    const-string v4, "climatePower"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->temperature(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->targetTemperature(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Float;

    move-result-object v5

    .line 273
    if-eqz v5, :cond_1

    const-string v6, "targetTemp"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 274
    :cond_1
    if-eqz v4, :cond_2

    const-string v5, "cabinTemp"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    :cond_2
    const-string v4, "on"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "climate"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    if-eqz p1, :cond_3

    .line 276
    iget-object p1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iget-object v4, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iget p0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {p1, v4, p0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->detailMode(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;ILandroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    .line 277
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v0, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 281
    :cond_3
    const-string p0, "actions"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 661
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "lock"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 662
    :goto_0
    nop

    .line 663
    nop

    .line 664
    nop

    .line 665
    const-string v6, "find"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "flash"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v6, 0x1

    .line 666
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    if-eqz v6, :cond_3

    const/16 v6, 0x3b6

    goto :goto_3

    :cond_3
    const/16 v6, 0x15e0

    :goto_3
    int-to-long v9, v6

    add-long/2addr v7, v9

    const-string v6, ""

    move-wide v11, v7

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v7, p3

    move-object/from16 p3, v6

    move-object/from16 v8, p3

    .line 667
    :goto_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    cmp-long v18, v18, v11

    const-wide/16 v19, 0x0

    const-string v9, "doorUnlocked"

    const-wide/16 v21, 0x320

    const-string v10, "failed"

    const-string v4, "success"

    if-gez v18, :cond_22

    .line 668
    if-eqz v3, :cond_4

    if-nez v13, :cond_4

    const-wide/16 v24, 0x37

    goto :goto_5

    :cond_4
    const-wide/16 v24, 0x73

    :goto_5
    invoke-static/range {v24 .. v25}, Landroid/os/SystemClock;->sleep(J)V

    .line 669
    invoke-virtual/range {p0 .. p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 670
    move-object/from16 v24, v6

    const-string v6, "authorization"

    if-eqz v3, :cond_7

    if-nez v13, :cond_7

    move-wide/from16 v25, v11

    const-string v11, "\u8fdc\u7a0b\u89e3\u9501\uff0c\u662f\u5426\u540c\u65f6\u542f\u52a8\u8f66\u8f86\uff1f"

    move/from16 v27, v13

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static {v5, v11, v12, v13}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v11

    if-eqz v11, :cond_8

    .line 671
    const-string v4, "\u4ec5\u89e3\u9501"

    invoke-static {v5, v4}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 672
    if-eqz v4, :cond_6

    move-object/from16 v11, p0

    invoke-virtual {v11, v4}, Lcom/drivedeck/rear/VwLiveCommand$Session;->submit(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_6

    .line 674
    :cond_5
    nop

    .line 675
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v9, 0x15e0

    add-long/2addr v4, v9

    .line 676
    move-wide v11, v4

    move-object/from16 v6, v24

    const/4 v13, 0x1

    goto :goto_4

    .line 673
    :cond_6
    :goto_6
    const-string v0, "\u8bf7\u5728\u5b98\u65b9 App \u5b8c\u6210\u89e3\u9501\u64cd\u4f5c"

    invoke-static {v6, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 670
    :cond_7
    move-wide/from16 v25, v11

    move/from16 v27, v13

    :cond_8
    move-object/from16 v11, p0

    .line 678
    if-eqz p4, :cond_9

    .line 679
    invoke-static {v5, v0}, Lcom/drivedeck/rear/VwLiveCommand;->safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 680
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_9

    const-string v0, "confirm"

    invoke-static {v0, v12}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 682
    :cond_9
    const-string v12, "\u64cd\u4f5c\u5bc6\u7801"

    const/4 v13, 0x0

    invoke-static {v5, v12, v13, v13}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v12

    if-nez v12, :cond_21

    const-string v12, "\u8bf7\u8f93\u5165\u5bc6\u7801"

    invoke-static {v5, v12, v13, v13}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v12

    if-eqz v12, :cond_a

    goto/16 :goto_10

    .line 684
    :cond_a
    const-string v6, "cool"

    const-wide/16 v28, 0x28a

    const-string v12, "active"

    const-string v13, "warm"

    if-eqz v1, :cond_16

    .line 685
    invoke-static {v5, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v30

    .line 686
    const-string v11, "start"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-static/range {v30 .. v30}, Lcom/drivedeck/rear/VwLiveCommand;->startPending(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 687
    const-string v0, "\u8fdc\u7a0b\u542f\u52a8\u5df2\u8fdb\u5165\u5012\u8ba1\u65f6"

    invoke-static {v4, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 688
    :cond_b
    if-nez v30, :cond_f

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_d

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    goto :goto_7

    :cond_c
    move-wide/from16 v31, v14

    const/4 v14, 0x0

    goto :goto_9

    .line 689
    :cond_d
    :goto_7
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    const-string v11, "_CarHvacModeState__quickWarm"

    goto :goto_8

    :cond_e
    const-string v11, "_CarHvacModeState__quickCool"

    :goto_8
    move-wide/from16 v31, v14

    const/4 v14, 0x0

    invoke-static {v5, v11, v14}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v11

    .line 690
    invoke-static {v11, v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateModeButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_10

    move-object/from16 v30, v11

    goto :goto_9

    .line 688
    :cond_f
    move-wide/from16 v31, v14

    const/4 v14, 0x0

    .line 692
    :cond_10
    :goto_9
    if-eqz v30, :cond_15

    invoke-virtual/range {v30 .. v30}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v11

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eq v11, v15, :cond_15

    .line 693
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v33

    .line 694
    cmp-long v11, v31, v19

    if-nez v11, :cond_11

    move-wide/from16 v31, v33

    .line 695
    :cond_11
    const-string v11, "trunk"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_12

    const-wide/16 v35, 0x6a4

    goto :goto_a

    :cond_12
    move-wide/from16 v35, v28

    .line 696
    :goto_a
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_14

    sub-long v33, v33, v31

    cmp-long v11, v33, v35

    if-ltz v11, :cond_14

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_14

    .line 697
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_13

    const-string v2, "\u5df2\u5173\u95ed"

    goto :goto_b

    :cond_13
    const-string v2, "\u5df2\u5f00\u542f"

    :goto_b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v23, 0x1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 698
    :cond_14
    goto :goto_c

    :cond_15
    move-wide/from16 v31, v19

    goto :goto_c

    .line 684
    :cond_16
    move-wide/from16 v31, v14

    const/4 v14, 0x0

    .line 700
    :goto_c
    invoke-static {v5, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v5

    .line 701
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1e

    .line 702
    nop

    .line 703
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1d

    .line 704
    const-string v7, "\u5931\u8d25"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "\u65e0\u6cd5"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1b

    const-string v7, "\u8d85\u65f6"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_17

    const/16 v23, 0x1

    goto :goto_d

    .line 707
    :cond_17
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_18

    .line 708
    move-object/from16 v7, v24

    const/16 v23, 0x1

    goto :goto_f

    .line 710
    :cond_18
    invoke-static {v4, v5}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 711
    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_19
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/16 v23, 0x1

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 712
    :cond_1a
    return-object v2

    .line 704
    :cond_1b
    const/16 v23, 0x1

    .line 705
    :goto_d
    nop

    .line 706
    cmp-long v6, v16, v19

    if-nez v6, :cond_1c

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    move-object v8, v5

    move-wide/from16 v16, v6

    goto :goto_e

    :cond_1c
    move-object v8, v5

    :goto_e
    move-object/from16 v7, v24

    move-object/from16 v5, p3

    goto :goto_f

    .line 703
    :cond_1d
    const/16 v23, 0x1

    move-object/from16 v5, p3

    move-object/from16 v7, v24

    goto :goto_f

    .line 701
    :cond_1e
    const/16 v23, 0x1

    move-object/from16 v5, p3

    .line 716
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 717
    cmp-long v6, v31, v19

    if-lez v6, :cond_1f

    sub-long v33, v11, v31

    cmp-long v13, v33, v21

    if-ltz v13, :cond_1f

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_1f

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_1f

    .line 718
    invoke-static {v4, v5}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 719
    :cond_1f
    cmp-long v4, v16, v19

    if-lez v4, :cond_20

    if-nez v6, :cond_20

    sub-long v11, v11, v16

    cmp-long v4, v11, v28

    if-ltz v4, :cond_20

    invoke-static {v10, v8}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 720
    :cond_20
    move-object/from16 p3, v5

    move-object/from16 v6, v24

    move-wide/from16 v11, v25

    move/from16 v13, v27

    move-wide/from16 v14, v31

    goto/16 :goto_4

    .line 683
    :cond_21
    :goto_10
    const-string v0, "\u8bf7\u5728\u5b98\u65b9 App \u5b8c\u6210\u5b89\u5168\u9a8c\u8bc1"

    invoke-static {v6, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 721
    :cond_22
    move-wide/from16 v31, v14

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23

    invoke-static {v10, v8}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 722
    :cond_23
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    cmp-long v0, v31, v19

    if-lez v0, :cond_25

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long v0, v0, v31

    cmp-long v0, v0, v21

    if-ltz v0, :cond_25

    .line 723
    if-eqz v3, :cond_24

    const-string v0, "\u5df2\u540c\u6b65\u89e3\u9501\u72b6\u6001"

    goto :goto_11

    :cond_24
    const-string v0, "\u5df2\u540c\u6b65\u4e0a\u9501\u72b6\u6001"

    :goto_11
    invoke-static {v4, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 724
    :cond_25
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "\u5df2\u63d0\u4ea4\u5b98\u65b9\u8f66\u63a7\uff0c\u7b49\u5f85\u8f66\u8f86\u53cd\u9988"

    goto :goto_12

    :cond_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u7b49\u5f85\u8f66\u9501\u72b6\u6001\u66f4\u65b0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_12
    const-string v1, "submitted"

    invoke-static {v1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private static register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 67
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarControlSwitchComponent_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object p1, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    return-void
.end method

.method private static result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 431
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "status"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "message"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static run([Ljava/lang/String;)V
    .locals 2

    .line 33
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveCommand$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;)V

    const-string p0, "deck-shell-ui"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 35
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 36
    return-void
.end method

.method private static safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 631
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "trunk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v3

    goto :goto_1

    :sswitch_1
    const-string v0, "start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "parking"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v0, ""

    packed-switch p1, :pswitch_data_0

    .line 635
    return-object v0

    .line 634
    :pswitch_0
    new-array p1, v2, [Ljava/lang/String;

    const-string v1, "\u5f00\u542f\u540e\uff0c\u8f66\u8f86\u5c06\u9501\u8f66\u5e76\u4fdd\u6301\u8f66\u5185\u901a\u7535"

    aput-object v1, p1, v3

    goto :goto_2

    .line 633
    :pswitch_1
    new-array p1, v2, [Ljava/lang/String;

    const-string v1, "\u8bf7\u57282\u5206\u949f\u5185\u8e29\u4e0b\u5239\u8f66\u5e76\u6302\u6321"

    aput-object v1, p1, v3

    goto :goto_2

    .line 632
    :pswitch_2
    new-array p1, v1, [Ljava/lang/String;

    const-string v1, "\u8bf7\u786e\u8ba4\u5468\u8fb9\u5b89\u5168\uff0c\u662f\u5426\u5f00\u542f\uff1f"

    aput-object v1, p1, v3

    const-string v1, "\u8bf7\u786e\u8ba4\u5468\u8fb9\u5b89\u5168\uff0c\u662f\u5426\u5173\u95ed\uff1f"

    aput-object v1, p1, v2

    .line 637
    :goto_2
    array-length v1, p1

    move v4, v3

    :goto_3
    if-ge v4, v1, :cond_2

    aget-object v5, p1, v4

    invoke-static {p0, v5, v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    if-eqz v6, :cond_1

    return-object v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 638
    :cond_2
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x2f474c48 -> :sswitch_2
        0x68ac462 -> :sswitch_1
        0x6983db4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 362
    if-eqz p0, :cond_c

    const/16 v0, 0x3c

    if-gt p3, v0, :cond_c

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 363
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    .line 364
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v3

    .line 365
    const-string v4, "_CarMileagePowerState_cruisingRange"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "range"

    if-eqz v4, :cond_1

    const-string v4, "[0-9]{1,4}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 366
    :cond_1
    const-string v4, "_CarMileagePowerState_unit"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "unit"

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x6

    if-ge v4, v7, :cond_2

    invoke-virtual {p1, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 367
    :cond_2
    const-string v4, "_CarMileagePowerState_soc"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v7, "battery"

    if-eqz v4, :cond_3

    sget-object v4, Lcom/drivedeck/rear/VwLiveCommand;->BATTERY:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
    :cond_3
    const-string v4, "\u5269\u4f59\u7535\u91cf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 369
    sget-object v4, Lcom/drivedeck/rear/VwLiveCommand;->COMPACT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 370
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v4, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "km"

    invoke-virtual {p1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 372
    :cond_4
    const-string v4, "CarControlSwitchComponent_"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 373
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 374
    invoke-virtual {p2, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 375
    const-string v5, "lock"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "doorUnlocked"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v6

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 376
    :cond_5
    const-string v5, "window"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "windowOpen"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v6

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 377
    :cond_6
    const-string v5, "trunk"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "trunkOpen"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v6

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 378
    :cond_7
    const-string v5, "start"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v4, "remoteStartPending"

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->startPending(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 373
    :cond_8
    goto :goto_0

    .line 381
    :cond_9
    const-string v0, "\u8f66\u5185\u6e29\u5ea6"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 382
    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "climate"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 385
    :cond_a
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_b

    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v3, p3, 0x1

    invoke-static {v0, p1, p2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 386
    :cond_b
    return-void

    .line 362
    :cond_c
    :goto_2
    return-void
.end method

.method private static shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .locals 3

    .line 341
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 342
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.dssomobile.oneApp"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 343
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.widget.CheckBox"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 344
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    .line 345
    sget-object v2, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 346
    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 347
    const-string v1, "start"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/drivedeck/rear/VwLiveCommand;->START_COUNTDOWN:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 346
    :goto_0
    return v0

    .line 343
    :cond_3
    :goto_1
    return v0
.end method

.method private static shortcutStrip(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 486
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 487
    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findShortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 488
    if-nez v1, :cond_0

    goto :goto_0

    .line 489
    :cond_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 490
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 491
    :cond_1
    goto :goto_0

    .line 492
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static startPending(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 1

    .line 351
    const-string v0, "start"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->START_COUNTDOWN:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static supports(Ljava/lang/String;)Z
    .locals 1

    .line 71
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static targetTemperature(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Float;
    .locals 3

    .line 393
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 394
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 395
    :cond_0
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/drivedeck/rear/VwLiveCommand;->TEMP:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 396
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 393
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 398
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static temperature(Ljava/lang/String;)Ljava/lang/Float;
    .locals 1

    .line 389
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->TEMP:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static vehicleRoot(Lcom/drivedeck/rear/VwLiveCommand$Session;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 285
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 286
    if-eqz v0, :cond_f

    iget v1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_f

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 287
    :cond_0
    const-string v1, "\u9ed8\u8ba4\u8bed\u97f3\u52a9\u624b\u5f62\u8c61"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    const-wide/16 v4, 0x55

    const/4 v6, 0x6

    if-eqz v1, :cond_3

    .line 288
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    .line 289
    move v1, v3

    :goto_0
    if-ge v1, v6, :cond_2

    .line 290
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 291
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 292
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-eqz v7, :cond_1

    return-object v0

    .line 289
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 294
    :cond_2
    if-nez v0, :cond_3

    const/4 p0, 0x0

    return-object p0

    .line 298
    :cond_3
    const-string v1, "\u4e86\u89e3\u8be6\u60c5"

    invoke-static {v0, v1, v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 299
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v7

    if-nez v7, :cond_4

    goto/16 :goto_6

    .line 300
    :cond_4
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 301
    if-eqz v7, :cond_d

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_d

    invoke-virtual {v7, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    goto/16 :goto_5

    .line 302
    :cond_5
    invoke-virtual {v7, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 303
    if-eqz v2, :cond_c

    if-eqz v7, :cond_c

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "android.widget.ImageView"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 304
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "android.view.View"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 305
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-static {v7}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    goto/16 :goto_4

    .line 306
    :cond_6
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    .line 307
    invoke-virtual {v2, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v7, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 308
    invoke-virtual {v1, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v0, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 309
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const v12, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v12

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_b

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v12, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v12

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_b

    .line 310
    invoke-virtual {v8, v10}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget v1, v9, Landroid/graphics/Rect;->top:I

    iget v2, v8, Landroid/graphics/Rect;->bottom:I

    if-lt v1, v2, :cond_b

    .line 311
    invoke-virtual {v9}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-virtual {v8}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v8

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_b

    .line 312
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const v8, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v8

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_b

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v8

    cmpl-float v1, v1, v2

    if-lez v1, :cond_7

    goto :goto_3

    .line 313
    :cond_7
    invoke-virtual {p0, v7}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-nez v1, :cond_8

    return-object v0

    .line 314
    :cond_8
    nop

    :goto_1
    if-ge v3, v6, :cond_a

    .line 315
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 316
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 317
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_2

    .line 314
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 319
    :cond_a
    :goto_2
    return-object v0

    .line 312
    :cond_b
    :goto_3
    return-object v0

    .line 305
    :cond_c
    :goto_4
    return-object v0

    .line 301
    :cond_d
    :goto_5
    return-object v0

    .line 299
    :cond_e
    :goto_6
    return-object v0

    .line 286
    :cond_f
    :goto_7
    return-object v0
.end method

.method private static withinControls(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 5

    .line 442
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 443
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 444
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 445
    iget p0, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr p0, p1

    .line 446
    iget p1, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr p1, v3

    .line 447
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/16 v4, 0x23

    if-lt v3, v4, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lt v3, v4, :cond_1

    iget v3, v1, Landroid/graphics/Rect;->top:I

    if-lt v3, p0, :cond_1

    iget p0, v1, Landroid/graphics/Rect;->bottom:I

    if-gt p0, p1, :cond_1

    iget p0, v1, Landroid/graphics/Rect;->left:I

    iget p1, v2, Landroid/graphics/Rect;->left:I

    if-lt p0, p1, :cond_1

    iget p0, v1, Landroid/graphics/Rect;->right:I

    iget p1, v2, Landroid/graphics/Rect;->right:I

    if-gt p0, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static worker([Ljava/lang/String;)V
    .locals 13

    .line 74
    const-string v0, "OK:"

    const-string v1, "vw-action"

    const-string v2, "disconnect"

    new-instance v3, Landroid/os/HandlerThread;

    const-string v4, "deck-action"

    invoke-direct {v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 75
    nop

    .line 77
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    :try_start_0
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    const-string v7, "com.drivedeck.rear.UiDump"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 78
    const-string v8, "connect"

    const-class v9, Landroid/os/Looper;

    filled-new-array {v9}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 79
    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/UiAutomation;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 80
    :try_start_1
    invoke-virtual {v7}, Landroid/app/UiAutomation;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v8

    iget v9, v8, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v9, v9, 0x52

    iput v9, v8, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    invoke-virtual {v7, v8}, Landroid/app/UiAutomation;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 81
    const-string v8, "com.drivedeck.rear.DebugSnapshot"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 82
    const-string v9, "root"

    const-class v10, Landroid/app/UiAutomation;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    filled-new-array {v10, v11, v12}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 83
    aget-object v9, p0, v6

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 84
    new-instance v10, Lcom/drivedeck/rear/VwLiveCommand$Session;

    invoke-direct {v10, v7, v8, v9}, Lcom/drivedeck/rear/VwLiveCommand$Session;-><init>(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 86
    :try_start_2
    aget-object v8, p0, v4

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v11, 0x3

    const/4 v12, 0x2

    sparse-switch v9, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v9, "vw-read"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v4

    goto :goto_1

    :sswitch_1
    const-string v9, "vw-confirm"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v12

    goto :goto_1

    :sswitch_2
    const-string v9, "vw-cancel"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v11

    goto :goto_1

    :sswitch_3
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v6

    goto :goto_1

    :goto_0
    const/4 v8, -0x1

    :goto_1
    packed-switch v8, :pswitch_data_0

    .line 91
    new-instance v5, Ljava/lang/IllegalArgumentException;

    goto/16 :goto_5

    .line 90
    :pswitch_0
    aget-object v5, p0, v12

    invoke-static {v10, v5, v4}, Lcom/drivedeck/rear/VwLiveCommand;->officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_3

    .line 89
    :pswitch_1
    aget-object v5, p0, v12

    invoke-static {v10, v5, v6}, Lcom/drivedeck/rear/VwLiveCommand;->officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_3

    .line 88
    :pswitch_2
    aget-object v8, p0, v12

    array-length v9, p0

    if-le v9, v11, :cond_1

    aget-object v5, p0, v11

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v5

    :cond_1
    invoke-static {v10, v8, v5}, Lcom/drivedeck/rear/VwLiveCommand;->action(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_3

    .line 87
    :pswitch_3
    array-length v5, p0

    if-le v5, v12, :cond_2

    const-string v5, "climate"

    aget-object v8, p0, v12

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v6

    goto :goto_2

    :cond_2
    move v5, v4

    :goto_2
    invoke-static {v10, v5}, Lcom/drivedeck/rear/VwLiveCommand;->read(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;

    move-result-object v5

    .line 93
    :goto_3
    iget-wide v8, v10, Lcom/drivedeck/rear/VwLiveCommand$Session;->firstTouchAt:J

    const-wide/16 v11, 0x0

    cmp-long v8, v8, v11

    if-lez v8, :cond_3

    .line 94
    const-string v8, "firstTouchAt"

    iget-wide v11, v10, Lcom/drivedeck/rear/VwLiveCommand$Session;->firstTouchAt:J

    invoke-virtual {v5, v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 95
    const-string v8, "triggerAt"

    iget-wide v11, v10, Lcom/drivedeck/rear/VwLiveCommand$Session;->triggerAt:J

    invoke-virtual {v5, v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 97
    :cond_3
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 106
    if-eqz v7, :cond_4

    :try_start_3
    const-class p0, Landroid/app/UiAutomation;

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p0, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v7, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    .line 107
    :cond_4
    :goto_4
    invoke-virtual {v3}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    goto :goto_a

    .line 91
    :goto_5
    :try_start_4
    const-string v8, "unsupported"

    invoke-direct {v5, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 98
    :catch_0
    move-exception v5

    move-object v5, v10

    goto :goto_6

    :catch_1
    move-exception v8

    goto :goto_6

    .line 106
    :catchall_1
    move-exception p0

    goto :goto_b

    .line 98
    :catch_2
    move-exception v7

    move-object v7, v5

    .line 99
    :goto_6
    :try_start_5
    aget-object p0, p0, v4

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 100
    if-eqz v5, :cond_5

    iget-boolean p0, v5, Lcom/drivedeck/rear/VwLiveCommand$Session;->submitted:Z

    if-eqz p0, :cond_5

    move p0, v6

    goto :goto_7

    :cond_5
    move p0, v4

    .line 101
    :goto_7
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->failure(Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 102
    nop

    .line 103
    move v6, v4

    goto :goto_8

    :cond_6
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "FAIL:not_available"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 106
    :goto_8
    if-eqz v7, :cond_7

    :try_start_6
    const-class p0, Landroid/app/UiAutomation;

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p0, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v7, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception p0

    .line 107
    :cond_7
    :goto_9
    invoke-virtual {v3}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v6}, Ljava/lang/System;->exit(I)V

    .line 108
    :goto_a
    nop

    .line 109
    return-void

    .line 106
    :catchall_3
    move-exception p0

    move-object v5, v7

    :goto_b
    if-eqz v5, :cond_8

    :try_start_7
    const-class v0, Landroid/app/UiAutomation;

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_c

    :catchall_4
    move-exception v0

    .line 107
    :cond_8
    :goto_c
    invoke-virtual {v3}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v6}, Ljava/lang/System;->exit(I)V

    .line 108
    throw p0

    :sswitch_data_0
    .sparse-switch
        -0x6721113e -> :sswitch_3
        -0x63d660fa -> :sswitch_2
        0xef87b4 -> :sswitch_1
        0x2fdf7d22 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
