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

.field private static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final SAFETY_PROMPTS:[Ljava/lang/String;

.field private static final TEMP:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 32
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    .line 33
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    .line 35
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v1, "CarControlSwitchComponent_door"

    const-string v2, "lock"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    const-string v1, "\u8f66\u9501"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v1, "CarControlSwitchComponent_window"

    const-string v2, "window"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    const-string v1, "\u8f66\u7a97"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v1, "CarControlSwitchComponent_trunk"

    const-string v2, "trunk"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    const-string v1, "\u540e\u5907\u7bb1"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v1, "CarControlSwitchComponent_honk"

    const-string v2, "find"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    const-string v1, "\u9e23\u7b1b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    const-string v1, "CarControlSwitchComponent_flash"

    const-string v2, "flash"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    const-string v1, "\u95ea\u706f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    const-string v0, "(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->TEMP:Ljava/util/regex/Pattern;

    .line 274
    const-string v0, "\u8bf7\u786e\u8ba4\u5468\u8fb9\u5b89\u5168\uff0c\u662f\u5426\u5f00\u542f\uff1f"

    const-string v1, "\u8bf7\u786e\u8ba4\u5468\u8fb9\u5b89\u5168\uff0c\u662f\u5426\u5173\u95ed\uff1f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveCommand;->SAFETY_PROMPTS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 0

    .line 24
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 0

    .line 24
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p0

    return p0
.end method

.method private static action(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 248
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const-string v1, "unavailable"

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    const-string p0, "\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 249
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "charge"

    const-string v4, "unlock"

    if-nez v0, :cond_1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "air"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "\u5b98\u65b9 App \u672a\u63d0\u4f9b\u6b64\u529f\u80fd"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 251
    :cond_1
    :try_start_0
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->locate(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    nop

    .line 253
    if-nez v0, :cond_2

    const-string p0, "\u8bf7\u5148\u6253\u5f00\u5b98\u65b9\u8f66\u8f86\u9875"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 254
    :cond_2
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v5

    .line 255
    const-string v6, "lock"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_3

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_3
    if-nez v5, :cond_4

    move v6, v2

    goto :goto_0

    :cond_4
    move v6, v7

    .line 256
    :goto_0
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8

    if-eqz v8, :cond_5

    const-string p0, "already"

    const-string p1, "\u8f66\u8f86\u5df2\u89e3\u9501"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 257
    :cond_5
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->charge(Lcom/drivedeck/rear/VwLiveCommand$Session;Landroid/view/accessibility/AccessibilityNodeInfo;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 258
    :cond_6
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string p0, "\u5b98\u65b9\u8f66\u63a7\u63a7\u4ef6\u5f53\u524d\u65e0\u6cd5\u64cd\u4f5c"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 259
    :cond_7
    if-eqz v6, :cond_c

    .line 260
    move v0, v7

    :goto_1
    const/16 v3, 0x8

    if-ge v0, v3, :cond_c

    .line 261
    const-wide/16 v8, 0x96

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 262
    const-string v6, "\u8fdc\u7a0b\u89e3\u9501\uff0c\u662f\u5426\u540c\u65f6\u542f\u52a8\u8f66\u8f86\uff1f"

    invoke-static {v3, v6, v2, v7}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 263
    const-string p1, "\u4ec5\u89e3\u9501"

    invoke-static {v3, p1}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 264
    if-eqz p1, :cond_8

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p0, v4, p1}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 265
    :cond_8
    const-string p0, "\u8bf7\u5728\u5b98\u65b9 App \u5b8c\u6210\u89e3\u9501\u64cd\u4f5c"

    invoke-static {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 267
    :cond_9
    invoke-static {v3, v4}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 268
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    const-string p0, "\u5931\u8d25"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-string p0, "failed"

    goto :goto_2

    :cond_a
    const-string p0, "success"

    :goto_2
    invoke-static {p0, v3}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 260
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 271
    :cond_c
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 252
    :catch_0
    move-exception p0

    const-string p0, "not_ready"

    const-string p1, "\u5b98\u65b9\u8f66\u8f86\u9875\u5c1a\u672a\u8fde\u63a5"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static charge(Lcom/drivedeck/rear/VwLiveCommand$Session;Landroid/view/accessibility/AccessibilityNodeInfo;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 339
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p1

    const-string v0, "unavailable"

    if-nez p1, :cond_0

    const-string p0, "\u65e0\u6cd5\u6253\u5f00\u5b98\u65b9\u5145\u7535\u4e2d\u5fc3"

    invoke-static {v0, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 340
    :cond_0
    nop

    .line 342
    const/4 p1, 0x0

    move v1, p1

    :goto_0
    const-string v2, "\u5145\u7535\u7ba1\u7406"

    const/4 v3, 0x2

    const/16 v4, 0xa

    const-wide/16 v5, 0xb4

    const/4 v7, 0x1

    if-ge v1, v4, :cond_4

    .line 343
    :try_start_0
    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 344
    invoke-static {v8, v2}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 345
    if-nez v8, :cond_1

    .line 342
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 346
    :cond_1
    invoke-virtual {p0, v8}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u5b98\u65b9\u5145\u7535\u7ba1\u7406"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 360
    nop

    :goto_1
    if-ge p1, v7, :cond_2

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 346
    :cond_2
    return-object v0

    .line 347
    :cond_3
    move v1, v3

    goto :goto_2

    .line 360
    :catchall_0
    move-exception v0

    goto/16 :goto_9

    .line 342
    :cond_4
    move v1, v7

    .line 349
    :goto_2
    if-eq v1, v3, :cond_6

    :try_start_1
    const-string v2, "\u5b98\u65b9\u5145\u7535\u7ba1\u7406\u5f53\u524d\u65e0\u6cd5\u6253\u5f00"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 360
    nop

    :goto_3
    if-ge p1, v1, :cond_5

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 349
    :cond_5
    return-object v0

    .line 360
    :catchall_1
    move-exception v0

    move v7, v1

    goto/16 :goto_9

    .line 350
    :cond_6
    move v3, p1

    :goto_4
    if-ge v3, v4, :cond_d

    .line 351
    :try_start_2
    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 352
    invoke-static {v8, v2, v7, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    if-nez v9, :cond_7

    goto :goto_7

    .line 353
    :cond_7
    const-string v9, "\u5f00\u59cb\u5145\u7535"

    invoke-static {v8, v9}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 354
    if-nez v9, :cond_8

    const-string v9, "\u505c\u6b62\u5145\u7535"

    invoke-static {v8, v9}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 355
    :cond_8
    if-eqz v9, :cond_a

    invoke-virtual {p0, v9}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v9

    if-eqz v9, :cond_a

    const-string v0, "charge"

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 360
    nop

    :goto_5
    if-ge p1, v1, :cond_9

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 355
    :cond_9
    return-object v0

    .line 356
    :cond_a
    :try_start_3
    const-string v9, "\u5145\u7535\u9650\u503c"

    invoke-static {v8, v9, p1, p1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    if-eqz v8, :cond_c

    const-string v2, "\u5b98\u65b9\u672a\u63d0\u4f9b\u5145\u7535\u542f\u505c\u6309\u94ae\uff0c\u8bf7\u68c0\u67e5\u8f66\u8f86\u662f\u5426\u63a5\u5165\u5145\u7535\u6869"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 360
    nop

    :goto_6
    if-ge p1, v1, :cond_b

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    .line 356
    :cond_b
    return-object v0

    .line 350
    :cond_c
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 358
    :cond_d
    :try_start_4
    const-string v2, "\u5b98\u65b9\u5145\u7535\u7ba1\u7406\u5f53\u524d\u672a\u63d0\u4f9b\u542f\u505c\u64cd\u4f5c"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 360
    nop

    :goto_8
    if-ge p1, v1, :cond_e

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 358
    :cond_e
    return-object v0

    .line 360
    :goto_9
    if-ge p1, v7, :cond_f

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->back()V

    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    .line 361
    :cond_f
    throw v0
.end method

.method private static climateBelow(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4

    .line 124
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 125
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 126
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

    .line 128
    :cond_1
    sget-object p1, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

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

    :goto_1
    return v0
.end method

.method private static climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    .line 187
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

    .line 371
    if-eqz p0, :cond_3

    const/16 v0, 0x3c

    if-gt p2, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 372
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

    .line 373
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 375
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

    .line 376
    :cond_2
    return-void

    .line 371
    :cond_3
    :goto_1
    return-void
.end method

.method private static climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 4

    .line 470
    const-string v0, ""

    if-eqz p0, :cond_4

    const/16 v1, 0x8

    if-gt p1, v1, :cond_4

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 471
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

    .line 472
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveBridge;->climateMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 473
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 474
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 475
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 476
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 474
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 478
    :cond_3
    return-object v0

    .line 470
    :cond_4
    :goto_1
    return-object v0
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

    .line 431
    if-eqz p0, :cond_3

    const/16 v0, 0x28

    if-gt p2, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 432
    :cond_0
    const-string v0, "^\\s*(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 433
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

    .line 434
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

    .line 435
    :cond_2
    return-void

    .line 431
    :cond_3
    :goto_1
    return-void
.end method

.method private static detailMode(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;ILandroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 16

    .line 439
    const-string v1, ""

    const-string v2, "4"

    const-string v3, "keyevent"

    const-string v4, "-d"

    const-string v5, "input"

    .line 441
    const/4 v6, 0x0

    :try_start_0
    const-string v0, "(-?[0-9]{1,2}(?:\\.[0-9]+)?)\\s*(?:\u2103|\u00b0C)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-static/range {p3 .. p3}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 442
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

    .line 443
    :goto_0
    const/16 v7, 0x10

    move-object/from16 v10, p3

    invoke-virtual {v10, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 444
    if-nez v7, :cond_2

    .line 461
    if-eqz v7, :cond_1

    .line 463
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

    .line 464
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 444
    :cond_1
    return-object v1

    .line 445
    :cond_2
    move v10, v6

    :goto_2
    const/4 v11, 0x6

    if-ge v10, v11, :cond_e

    .line 446
    const-wide/16 v11, 0xa0

    :try_start_2
    invoke-static {v11, v12}, Landroid/os/SystemClock;->sleep(J)V

    .line 447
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

    .line 448
    const-string v14, "_CarHvacModeState__quickWarm"

    invoke-static {v11, v14, v6}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v14

    const-string v15, "_CarHvacModeState__quickCool"

    invoke-static {v11, v15, v6}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v15

    .line 449
    if-eqz v14, :cond_d

    if-nez v15, :cond_3

    goto/16 :goto_8

    .line 450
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

    .line 461
    if-eqz v7, :cond_4

    .line 463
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

    .line 464
    :catch_1
    move-exception v0

    :goto_3
    nop

    .line 450
    :cond_4
    return-object v10

    .line 451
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

    .line 461
    if-eqz v7, :cond_6

    .line 463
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

    .line 464
    :catch_2
    move-exception v0

    :goto_4
    nop

    .line 451
    :cond_6
    return-object v12

    .line 452
    :cond_7
    :try_start_8
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v11, v8, v6}, Lcom/drivedeck/rear/VwLiveCommand;->collectTemperatures(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    .line 453
    if-eqz v0, :cond_b

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-ne v11, v9, :cond_b

    .line 454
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

    .line 455
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v6, v0

    if-lez v0, :cond_9

    .line 461
    if-eqz v7, :cond_8

    .line 463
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

    .line 464
    :catch_3
    move-exception v0

    :goto_5
    nop

    .line 455
    :cond_8
    return-object v10

    .line 456
    :cond_9
    const/high16 v0, -0x41000000    # -0.5f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_b

    .line 461
    if-eqz v7, :cond_a

    .line 463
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

    .line 464
    :catch_4
    move-exception v0

    :goto_6
    nop

    .line 456
    :cond_a
    return-object v12

    .line 458
    :cond_b
    nop

    .line 461
    if-eqz v7, :cond_c

    .line 463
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

    .line 464
    :catch_5
    move-exception v0

    :goto_7
    nop

    .line 458
    :cond_c
    return-object v1

    .line 445
    :cond_d
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2

    .line 461
    :catchall_0
    move-exception v0

    move-object v1, v0

    move v6, v7

    goto :goto_9

    .line 460
    :catch_6
    move-exception v0

    move v6, v7

    goto :goto_b

    .line 461
    :cond_e
    if-eqz v7, :cond_10

    .line 463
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

    .line 461
    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_9
    if-eqz v6, :cond_f

    .line 463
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

    .line 464
    :catch_7
    move-exception v0

    :goto_a
    nop

    .line 465
    :cond_f
    throw v1

    .line 460
    :catch_8
    move-exception v0

    .line 461
    :goto_b
    if-eqz v6, :cond_10

    .line 463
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

    .line 464
    :catch_9
    move-exception v0

    :goto_c
    nop

    .line 466
    :cond_10
    return-object v1
.end method

.method private static exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 212
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 213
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

.method private static feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 312
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 314
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x0

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v1, "trunk"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v7

    goto :goto_1

    :sswitch_1
    const-string v1, "flash"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :sswitch_2
    const-string v1, "lock"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v9

    goto :goto_1

    :sswitch_3
    const-string v1, "find"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v4

    goto :goto_1

    :sswitch_4
    const-string v1, "air"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v6

    goto :goto_1

    :sswitch_5
    const-string v1, "window"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v5

    goto :goto_1

    :sswitch_6
    const-string v1, "unlock"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v8

    goto :goto_1

    :sswitch_7
    const-string v1, "charge"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 322
    return-object v0

    .line 321
    :pswitch_0
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "\u5145\u7535\u5df2\u5f00\u542f"

    aput-object v1, v0, v9

    const-string v1, "\u5145\u7535\u5df2\u505c\u6b62"

    aput-object v1, v0, v8

    const-string v1, "\u5145\u7535\u5f00\u542f\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u5145\u7535\u505c\u6b62\u5931\u8d25"

    aput-object v1, v0, v5

    goto/16 :goto_2

    .line 320
    :pswitch_1
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\u95ea\u706f\u6210\u529f"

    aput-object v1, v0, v9

    const-string v1, "\u8f66\u8f86\u95ea\u706f\u6210\u529f"

    aput-object v1, v0, v8

    const-string v1, "\u95ea\u706f\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u8f66\u8f86\u95ea\u706f\u5931\u8d25"

    aput-object v1, v0, v5

    const-string v1, "\u8f66\u8f86\u5df2\u95ea\u706f"

    aput-object v1, v0, v7

    const-string v1, "\u95ea\u706f\u5df2\u5f00\u542f"

    aput-object v1, v0, v4

    goto/16 :goto_2

    .line 319
    :pswitch_2
    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "\u9e23\u7b1b\u6210\u529f"

    aput-object v1, v0, v9

    const-string v1, "\u8f66\u8f86\u9e23\u7b1b\u6210\u529f"

    aput-object v1, v0, v8

    const-string v1, "\u9e23\u7b1b\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u8f66\u8f86\u9e23\u7b1b\u5931\u8d25"

    aput-object v1, v0, v5

    const-string v1, "\u8f66\u8f86\u5df2\u9e23\u7b1b"

    aput-object v1, v0, v7

    const-string v1, "\u9e23\u7b1b\u5df2\u5f00\u542f"

    aput-object v1, v0, v4

    const-string v1, "\u5bfb\u8f66\u6210\u529f"

    aput-object v1, v0, v3

    goto :goto_2

    .line 318
    :pswitch_3
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u540e\u5907\u7bb1\u5df2\u5f00\u542f"

    aput-object v1, v0, v9

    const-string v1, "\u540e\u5907\u7bb1\u5df2\u5173\u95ed"

    aput-object v1, v0, v8

    const-string v1, "\u540e\u5907\u7bb1\u5f00\u542f\u6210\u529f"

    aput-object v1, v0, v6

    const-string v1, "\u540e\u5907\u7bb1\u5173\u95ed\u6210\u529f"

    aput-object v1, v0, v5

    const-string v1, "\u540e\u5907\u7bb1\u5f00\u542f\u5931\u8d25"

    aput-object v1, v0, v7

    const-string v1, "\u540e\u5907\u7bb1\u5173\u95ed\u5931\u8d25"

    aput-object v1, v0, v4

    const-string v1, "\u540e\u5907\u7bb1\u63a7\u5236\u5931\u8d25"

    aput-object v1, v0, v3

    const-string v1, "\u540e\u5907\u7bb1\u5df2\u89e3\u9501"

    aput-object v1, v0, v2

    const/16 v1, 0x8

    const-string v2, "\u540e\u5907\u7bb1\u89e3\u9501\u6210\u529f"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u540e\u5907\u7bb1\u89e3\u9501\u5931\u8d25"

    aput-object v2, v0, v1

    goto :goto_2

    .line 317
    :pswitch_4
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "\u8f66\u7a97\u5df2\u5f00\u542f\u901a\u98ce"

    aput-object v1, v0, v9

    const-string v1, "\u8f66\u7a97\u5df2\u5173\u95ed"

    aput-object v1, v0, v8

    const-string v1, "\u8f66\u7a97\u5f00\u542f\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u8f66\u7a97\u5173\u95ed\u5931\u8d25"

    aput-object v1, v0, v5

    const-string v1, "\u8f66\u7a97\u5173\u95ed\u6210\u529f"

    aput-object v1, v0, v7

    goto :goto_2

    .line 316
    :pswitch_5
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "\u7a7a\u8c03\u5df2\u5f00\u542f"

    aput-object v1, v0, v9

    const-string v1, "\u7a7a\u8c03\u5df2\u5173\u95ed"

    aput-object v1, v0, v8

    const-string v1, "\u7a7a\u8c03\u5f00\u542f\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u7a7a\u8c03\u5173\u95ed\u5931\u8d25"

    aput-object v1, v0, v5

    goto :goto_2

    .line 315
    :pswitch_6
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "\u8f66\u8f86\u89e3\u9501\u6210\u529f"

    aput-object v1, v0, v9

    const-string v1, "\u8f66\u8f86\u4e0a\u9501\u6210\u529f"

    aput-object v1, v0, v8

    const-string v1, "\u8f66\u8f86\u89e3\u9501\u5931\u8d25"

    aput-object v1, v0, v6

    const-string v1, "\u8f66\u8f86\u4e0a\u9501\u5931\u8d25"

    aput-object v1, v0, v5

    .line 324
    :goto_2
    array-length v1, v0

    move v2, v9

    :goto_3
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    invoke-static {p0, v3, v8, v9}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    if-eqz v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 325
    :cond_3
    invoke-static {p0, p1, v9}, Lcom/drivedeck/rear/VwLiveCommand;->officialFeedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5128dd4c -> :sswitch_7
        -0x321820bc -> :sswitch_6
        -0x2ef42410 -> :sswitch_5
        0x1794a -> :sswitch_4
        0x2ff5b9 -> :sswitch_3
        0x32c52b -> :sswitch_2
        0x5cfeff0 -> :sswitch_1
        0x6983db4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 204
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const/16 v1, 0x3c

    if-gt p3, v1, :cond_5

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 205
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    .line 206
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

    .line 207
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

    .line 208
    :cond_4
    return-object v0

    .line 204
    :cond_5
    :goto_2
    return-object v0
.end method

.method private static findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 422
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    const/16 v1, 0x3c

    if-gt p2, v1, :cond_4

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 423
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 424
    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 425
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    .line 424
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 427
    :cond_3
    return-object v0

    .line 422
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 365
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 366
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 367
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

    .line 27
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->worker([Ljava/lang/String;)V

    return-void
.end method

.method private static locate(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 220
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 222
    :cond_0
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    const/4 v4, 0x7

    if-ge v3, v4, :cond_e

    .line 224
    const-string v4, "air"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "charge"

    if-eqz v5, :cond_1

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/drivedeck/rear/VwLiveCommand;->powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    goto :goto_2

    .line 225
    :cond_1
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 226
    const-string v5, "\u5145\u7535\u4e2d\u5fc3"

    invoke-static {v0, v5, v1, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 227
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v7

    if-nez v7, :cond_6

    :cond_2
    move-object v5, v2

    goto :goto_2

    .line 229
    :cond_3
    const-string v5, "unlock"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "lock"

    goto :goto_1

    :cond_4
    move-object v5, p1

    .line 230
    :goto_1
    sget-object v7, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v0, v7, v1}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 231
    invoke-static {v7, v5}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    move-object v5, v2

    goto :goto_2

    :cond_5
    move-object v5, v7

    .line 233
    :cond_6
    :goto_2
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x1

    if-nez v4, :cond_7

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    :cond_7
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->climateBelow(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-eqz v4, :cond_8

    move v4, v7

    goto :goto_3

    :cond_8
    move v4, v1

    .line 234
    :goto_3
    if-eqz v5, :cond_b

    .line 235
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v5, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 236
    iget v8, v6, Landroid/graphics/Rect;->top:I

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3e19999a    # 0.15f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v8, v9

    iget v9, v6, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    const v10, 0x3dae147b    # 0.085f

    mul-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    sub-int/2addr v9, v6

    .line 237
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v6

    const/16 v10, 0x23

    if-lt v6, v10, :cond_9

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-lt v6, v10, :cond_9

    iget v6, v4, Landroid/graphics/Rect;->top:I

    if-lt v6, v8, :cond_9

    iget v6, v4, Landroid/graphics/Rect;->bottom:I

    if-gt v6, v9, :cond_9

    return-object v5

    .line 238
    :cond_9
    iget v4, v4, Landroid/graphics/Rect;->top:I

    if-lt v4, v8, :cond_a

    goto :goto_4

    :cond_a
    move v7, v1

    :goto_4
    move v4, v7

    .line 240
    :cond_b
    invoke-virtual {p0, v0, v4}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v0

    if-nez v0, :cond_c

    return-object v2

    .line 241
    :cond_c
    const-wide/16 v4, 0x28a

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 242
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-nez v4, :cond_d

    return-object v2

    .line 222
    :cond_d
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 244
    :cond_e
    return-object v2
.end method

.method private static mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4

    .line 132
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 133
    :cond_0
    const-string v1, "_CarMileagePowerState_cruisingRange"

    invoke-static {p0, v1, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    .line 134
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

    .line 135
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
    .locals 5

    .line 329
    const-string v0, ""

    if-eqz p0, :cond_9

    const/16 v1, 0x3c

    if-gt p2, v1, :cond_9

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 330
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 331
    const-string v2, "air"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u7a7a\u8c03"

    goto :goto_1

    :cond_1
    const-string v2, "charge"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "\u5145\u7535"

    goto :goto_1

    :cond_2
    const-string v2, "lock"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "unlock"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_1

    :cond_4
    :goto_0
    const-string v2, "\u8f66\u8f86"

    .line 332
    :goto_1
    if-eqz v2, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x2d

    if-gt v3, v4, :cond_6

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 333
    const-string v2, "\u6210\u529f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\u5931\u8d25"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\u5df2\u542f\u52a8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\u5df2\u505c\u6b62"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\u65e0\u6cd5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "\u8d85\u65f6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    :cond_5
    return-object v1

    .line 334
    :cond_6
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_8

    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->officialFeedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    return-object v2

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 335
    :cond_8
    return-object v0

    .line 329
    :cond_9
    :goto_3
    return-object v0
.end method

.method private static officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    iget v0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v1, 0x1

    const-string v2, "unavailable"

    if-gt v0, v1, :cond_0

    const-string p0, "\u5b98\u65b9\u8f66\u63a7\u8fde\u63a5\u5df2\u5931\u6548"

    invoke-static {v2, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 282
    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 283
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveCommand;->safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    .line 284
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string p0, "\u5b98\u65b9\u5b89\u5168\u63d0\u793a\u5df2\u5931\u6548"

    invoke-static {v2, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 285
    :cond_1
    if-eqz p1, :cond_2

    const-string v3, "\u786e\u8ba4"

    goto :goto_0

    :cond_2
    const-string v3, "\u53d6\u6d88"

    :goto_0
    invoke-static {v0, v3}, Lcom/drivedeck/rear/VwLiveCommand;->exactButton(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 286
    if-eqz v0, :cond_5

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->tap(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    .line 287
    :cond_3
    if-eqz p1, :cond_4

    const-wide/16 v2, 0x12c

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    const-string p1, "\u5173\u95ed"

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "trunk"

    invoke-static {p0, v0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 288
    :cond_4
    const-string p0, "cancelled"

    const-string p1, "\u5df2\u53d6\u6d88"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 286
    :cond_5
    :goto_1
    const-string p0, "\u5b98\u65b9\u5b89\u5168\u63d0\u793a\u5f53\u524d\u4e0d\u53ef\u64cd\u4f5c"

    invoke-static {v2, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7

    .line 190
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 191
    :cond_0
    nop

    .line 192
    const/4 v1, 0x0

    move-object v2, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_4

    .line 193
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 194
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

    .line 195
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 196
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v5

    const/16 v6, 0x18

    if-lt v5, v6, :cond_3

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-ge v4, v6, :cond_1

    goto :goto_1

    .line 197
    :cond_1
    if-eqz v2, :cond_2

    return-object v0

    :cond_2
    move-object v2, v3

    .line 192
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 200
    :cond_4
    return-object v2
.end method

.method private static powerState(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 12

    .line 380
    const-string v0, "unknown"

    .line 382
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 383
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 384
    invoke-virtual {p0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 385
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

    .line 386
    invoke-virtual {v5, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    goto :goto_1

    .line 383
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 389
    :cond_1
    :goto_1
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 417
    nop

    .line 389
    return-object v0

    .line 390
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

    .line 391
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 392
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 393
    const/16 v7, 0x800

    :try_start_1
    new-array v7, v7, [B

    .line 394
    :cond_3
    invoke-virtual {v6, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_4

    invoke-virtual {v5, v7, v3, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v9, 0x10000

    if-le v8, v9, :cond_3

    .line 395
    :cond_4
    if-eqz v6, :cond_5

    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 396
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-eqz p0, :cond_6

    .line 417
    nop

    .line 396
    return-object v0

    .line 397
    :cond_6
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 398
    const-string v5, "(?m)^Display ([0-9]+) \\(Virtual display\\): displayName=\"DriveDeckWaker\"\\s*$"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 399
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_7

    .line 417
    nop

    .line 399
    return-object v0

    .line 400
    :cond_7
    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 417
    nop

    .line 400
    return-object v0

    .line 401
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

    .line 402
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v4, :cond_9

    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 403
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_15

    if-nez v1, :cond_a

    goto/16 :goto_4

    .line 404
    :cond_a
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v3, p0, v4}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-nez p0, :cond_c

    .line 417
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 404
    :cond_b
    return-object v0

    .line 405
    :cond_c
    nop

    .line 406
    :try_start_5
    iget p0, v2, Landroid/graphics/Rect;->top:I

    move v4, v3

    :goto_2
    iget v5, v2, Landroid/graphics/Rect;->bottom:I

    if-ge p0, v5, :cond_10

    .line 407
    iget v5, v2, Landroid/graphics/Rect;->left:I

    :goto_3
    iget v6, v2, Landroid/graphics/Rect;->right:I

    if-ge v5, v6, :cond_f

    .line 408
    invoke-virtual {v1, v5, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 409
    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v6, v6, 0xff

    .line 410
    const/16 v9, 0xaa

    const/16 v10, 0xaf

    if-le v7, v9, :cond_d

    const/16 v9, 0x82

    if-le v8, v9, :cond_d

    if-ge v6, v10, :cond_d

    sub-int v9, v7, v6

    const/16 v11, 0x2d

    if-le v9, v11, :cond_d

    sub-int v9, v8, v6

    const/16 v11, 0x19

    if-le v9, v11, :cond_d

    add-int/lit8 v3, v3, 0x1

    .line 411
    :cond_d
    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-le v9, v10, :cond_e

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    sub-int/2addr v9, v6

    const/16 v6, 0x23

    if-ge v9, v6, :cond_e

    add-int/lit8 v4, v4, 0x1

    .line 407
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 406
    :cond_f
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 414
    :cond_10
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr p0, v2

    div-int/lit16 p0, p0, 0xb4

    const/16 v2, 0xc

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 415
    if-lt v3, p0, :cond_12

    mul-int/lit8 v2, v4, 0x2

    if-le v3, v2, :cond_12

    const-string p0, "on"
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 417
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 415
    :cond_11
    return-object p0

    .line 416
    :cond_12
    if-lt v4, p0, :cond_14

    mul-int/lit8 v3, v3, 0x2

    if-le v4, v3, :cond_14

    :try_start_6
    const-string p0, "off"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 417
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 416
    :cond_13
    return-object p0

    .line 417
    :cond_14
    if-eqz v1, :cond_1a

    goto :goto_7

    :cond_15
    :goto_4
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 403
    :cond_16
    return-object v0

    .line 402
    :catchall_0
    move-exception p0

    if-eqz v4, :cond_17

    :try_start_7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v2

    :try_start_8
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_17
    :goto_5
    throw p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 392
    :catchall_2
    move-exception p0

    if-eqz v6, :cond_18

    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v2

    :try_start_a
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_18
    :goto_6
    throw p0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 417
    :catchall_4
    move-exception p0

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_19
    throw p0

    :catch_0
    move-exception p0

    if-eqz v1, :cond_1a

    :goto_7
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 418
    :cond_1a
    return-object v0
.end method

.method private static read(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 98
    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V

    .line 99
    iget v4, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    const/4 v5, 0x1

    if-le v4, v5, :cond_6

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 100
    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 103
    move v5, v3

    :goto_0
    const/4 v6, 0x2

    if-ge v5, v6, :cond_3

    if-eqz v4, :cond_0

    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    if-nez v6, :cond_3

    .line 104
    :cond_0
    invoke-static {v2, v4}, Lcom/drivedeck/rear/VwLiveCommand;->climateBelow(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v6

    invoke-virtual {p0, v2, v6}, Lcom/drivedeck/rear/VwLiveCommand$Session;->scroll(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 105
    :cond_1
    const-wide/16 v6, 0x28a

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 106
    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->mainPage(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 107
    :cond_2
    invoke-static {v2, v0, v1, v3}, Lcom/drivedeck/rear/VwLiveCommand;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V

    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->climateCard(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 103
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 109
    :cond_3
    :goto_1
    if-eqz v4, :cond_6

    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 110
    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->powerState(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "climatePower"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/drivedeck/rear/VwLiveCommand;->temperature(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v4}, Lcom/drivedeck/rear/VwLiveCommand;->targetTemperature(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Float;

    move-result-object v5

    .line 112
    if-eqz v5, :cond_4

    const-string v6, "targetTemp"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    :cond_4
    if-eqz v3, :cond_5

    const-string v5, "cabinTemp"

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    :cond_5
    const-string v3, "on"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "climate"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    if-eqz p1, :cond_6

    .line 115
    iget-object p1, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->automation:Landroid/app/UiAutomation;

    iget-object v3, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->method:Ljava/lang/reflect/Method;

    iget p0, p0, Lcom/drivedeck/rear/VwLiveCommand$Session;->display:I

    invoke-static {p1, v3, p0, v4}, Lcom/drivedeck/rear/VwLiveCommand;->detailMode(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;ILandroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    .line 116
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 120
    :cond_6
    const-string p0, "actions"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static receipt(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 292
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x1e

    if-ge v1, v2, :cond_e

    .line 293
    const-wide/16 v2, 0xb4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/VwLiveCommand$Session;->root()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 294
    invoke-static {v2}, Lcom/drivedeck/rear/VwLiveCommand;->safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string p0, "confirm"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 295
    :cond_0
    invoke-static {v2, p1}, Lcom/drivedeck/rear/VwLiveCommand;->feedback(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 296
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const-string v5, "success"

    if-nez v4, :cond_3

    const-string p0, "\u5931\u8d25"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "\u65e0\u6cd5"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "\u8d85\u65f6"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const-string v5, "failed"

    :cond_2
    invoke-static {v5, v3}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 297
    :cond_3
    const-string v3, "\u64cd\u4f5c\u5bc6\u7801"

    invoke-static {v2, v3, v0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    if-nez v3, :cond_d

    const-string v3, "\u8bf7\u8f93\u5165\u5bc6\u7801"

    invoke-static {v2, v3, v0, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    if-eqz v3, :cond_4

    goto/16 :goto_5

    .line 298
    :cond_4
    if-eqz p2, :cond_c

    const-string v3, "lock"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "trunk"

    const-string v7, "window"

    const-string v8, "unlock"

    if-nez v4, :cond_5

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 299
    :cond_5
    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    :cond_6
    move-object v3, p1

    .line 300
    :goto_1
    sget-object v4, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4, v0}, Lcom/drivedeck/rear/VwLiveCommand;->findId(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 301
    invoke-static {v2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v3

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eq v3, v4, :cond_c

    .line 302
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "\u8f66\u7a97\u5df2\u5f00\u542f\u901a\u98ce"

    goto :goto_2

    :cond_7
    const-string p0, "\u8f66\u7a97\u5df2\u5173\u95ed"

    :goto_2
    invoke-static {v5, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 303
    :cond_8
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "\u540e\u5907\u7bb1\u5df2\u5f00\u542f"

    goto :goto_3

    :cond_9
    const-string p0, "\u540e\u5907\u7bb1\u5df2\u5173\u95ed"

    :goto_3
    invoke-static {v5, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 304
    :cond_a
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "\u8f66\u8f86\u89e3\u9501\u6210\u529f"

    goto :goto_4

    :cond_b
    const-string p0, "\u8f66\u8f86\u4e0a\u9501\u6210\u529f"

    :goto_4
    invoke-static {v5, p0}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 292
    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 297
    :cond_d
    :goto_5
    const-string p0, "authorization"

    const-string p1, "\u8bf7\u5728\u5b98\u65b9 App \u5b8c\u6210\u5b89\u5168\u9a8c\u8bc1"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 308
    :cond_e
    const-string p0, "submitted"

    const-string p1, "\u5df2\u63d0\u4ea4\u5b98\u65b9\u8f66\u63a7\uff0c\u7b49\u5f85\u8f66\u8f86\u53cd\u9988"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveCommand;->result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static result(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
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

    .line 26
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 27
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveCommand$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveCommand$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;)V

    const-string p0, "deck-shell-ui"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 28
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 29
    return-void
.end method

.method private static safetyPrompt(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 6

    .line 276
    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->SAFETY_PROMPTS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    const/4 v5, 0x1

    invoke-static {p0, v4, v5, v2}, Lcom/drivedeck/rear/VwLiveCommand;->findDescription(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;ZI)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 277
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    if-eqz p0, :cond_e

    const/16 v0, 0x3c

    if-gt p3, v0, :cond_e

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 150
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

    if-eqz v0, :cond_c

    .line 151
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v3

    .line 152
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

    .line 153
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

    .line 154
    :cond_2
    const-string v4, "_CarMileagePowerState_soc"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v7, "battery"

    if-eqz v4, :cond_3

    const-string v4, "(?:100|[0-9]{1,2})\\s*[%\uff05]"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 156
    :cond_3
    const-string v4, "^\\s*([0-9]{1,4})\\s*km\\s*\u5269\u4f59\u7535\u91cf\\s*((?:100|[0-9]{1,2})\\s*[%\uff05])"

    const/4 v8, 0x2

    invoke-static {v4, v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 157
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v4, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "km"

    invoke-virtual {p1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 158
    :cond_4
    sget-object v4, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    sget-object v6, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 159
    invoke-static {p0, v5}, Lcom/drivedeck/rear/VwLiveCommand;->shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {p2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 160
    const-string v7, "lock"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "unlock"

    invoke-virtual {p2, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    if-eqz v6, :cond_5

    const-string v7, "doorUnlocked"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8

    invoke-virtual {p1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 161
    :cond_5
    const-string v7, "window"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    if-eqz v6, :cond_6

    const-string v7, "windowOpen"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v8

    invoke-virtual {p1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 162
    :cond_6
    const-string v7, "trunk"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    if-eqz v6, :cond_7

    const-string v5, "trunkOpen"

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v6

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 158
    :cond_7
    goto :goto_0

    .line 164
    :cond_8
    const-string v0, "\u8f66\u5185\u6e29\u5ea6"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 165
    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwLiveCommand;->climateMode(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    const-string v4, "climate"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 166
    :cond_9
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveCommand;->powerButton(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-eqz v0, :cond_a

    move v0, v2

    goto :goto_1

    :cond_a
    move v0, v1

    :goto_1
    const-string v4, "air"

    invoke-virtual {p2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 168
    :cond_b
    const-string v0, "\u5145\u7535\u4e2d\u5fc3"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "charge"

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 170
    :cond_c
    nop

    :goto_2
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_d

    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v3, p3, 0x1

    invoke-static {v0, p1, p2, v3}, Lcom/drivedeck/rear/VwLiveCommand;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;Lorg/json/JSONObject;Lorg/json/JSONObject;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 171
    :cond_d
    return-void

    .line 149
    :cond_e
    :goto_3
    return-void
.end method

.method private static shortcut(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .locals 2

    .line 141
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.widget.CheckBox"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_IDS:Ljava/util/Map;

    .line 144
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/drivedeck/rear/VwLiveCommand;->CONTROL_LABELS:Ljava/util/Map;

    .line 145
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

    .line 141
    :goto_0
    return p0
.end method

.method private static targetTemperature(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Float;
    .locals 3

    .line 178
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 179
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 180
    :cond_0
    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveCommand;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/drivedeck/rear/VwLiveCommand;->TEMP:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 181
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

    .line 178
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 183
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static temperature(Ljava/lang/String;)Ljava/lang/Float;
    .locals 1

    .line 174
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

.method private static worker([Ljava/lang/String;)V
    .locals 10

    .line 43
    const-string v0, "disconnect"

    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "deck-action"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 45
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    const-string v5, "com.drivedeck.rear.UiDump"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 46
    const-string v6, "connect"

    const-class v7, Landroid/os/Looper;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 47
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/UiAutomation;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 48
    :try_start_1
    invoke-virtual {v5}, Landroid/app/UiAutomation;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v3

    iget v6, v3, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v6, v6, 0x52

    iput v6, v3, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    invoke-virtual {v5, v3}, Landroid/app/UiAutomation;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 49
    const-string v3, "com.drivedeck.rear.DebugSnapshot"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 50
    const-string v6, "root"

    const-class v7, Landroid/app/UiAutomation;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    filled-new-array {v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 51
    aget-object v6, p0, v4

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 52
    new-instance v7, Lcom/drivedeck/rear/VwLiveCommand$Session;

    invoke-direct {v7, v5, v3, v6}, Lcom/drivedeck/rear/VwLiveCommand$Session;-><init>(Landroid/app/UiAutomation;Ljava/lang/reflect/Method;I)V

    .line 54
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v8, 0x2

    sparse-switch v6, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v6, "vw-read"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_1

    :sswitch_1
    const-string v6, "vw-confirm"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v8

    goto :goto_1

    :sswitch_2
    const-string v6, "vw-cancel"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x3

    goto :goto_1

    :sswitch_3
    const-string v6, "vw-action"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_1

    :goto_0
    const/4 v3, -0x1

    :goto_1
    packed-switch v3, :pswitch_data_0

    .line 59
    new-instance p0, Ljava/lang/IllegalArgumentException;

    goto :goto_5

    .line 58
    :pswitch_0
    invoke-static {v7, v2}, Lcom/drivedeck/rear/VwLiveCommand;->officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_3

    .line 57
    :pswitch_1
    invoke-static {v7, v4}, Lcom/drivedeck/rear/VwLiveCommand;->officialSafety(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_3

    .line 56
    :pswitch_2
    aget-object p0, p0, v8

    invoke-static {v7, p0}, Lcom/drivedeck/rear/VwLiveCommand;->action(Lcom/drivedeck/rear/VwLiveCommand$Session;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_3

    .line 55
    :pswitch_3
    array-length v3, p0

    if-le v3, v8, :cond_1

    const-string v3, "climate"

    aget-object p0, p0, v8

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    move p0, v4

    goto :goto_2

    :cond_1
    move p0, v2

    :goto_2
    invoke-static {v7, p0}, Lcom/drivedeck/rear/VwLiveCommand;->read(Lcom/drivedeck/rear/VwLiveCommand$Session;Z)Lorg/json/JSONObject;

    move-result-object p0

    .line 61
    :goto_3
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "OK:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 64
    if-eqz v5, :cond_2

    :try_start_2
    const-class p0, Landroid/app/UiAutomation;

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    .line 65
    :cond_2
    :goto_4
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    goto :goto_8

    .line 59
    :goto_5
    :try_start_3
    const-string v3, "unsupported"

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 62
    :catchall_1
    move-exception p0

    move-object v3, v5

    goto :goto_6

    :catchall_2
    move-exception p0

    :goto_6
    :try_start_4
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "FAIL:not_available"

    invoke-virtual {p0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 64
    if-eqz v3, :cond_3

    :try_start_5
    const-class p0, Landroid/app/UiAutomation;

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p0

    .line 65
    :cond_3
    :goto_7
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 66
    :goto_8
    nop

    .line 67
    return-void

    .line 64
    :catchall_4
    move-exception p0

    if-eqz v3, :cond_4

    :try_start_6
    const-class v5, Landroid/app/UiAutomation;

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    .line 65
    :cond_4
    :goto_9
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    .line 66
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
