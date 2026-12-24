.class final Lcom/drivedeck/rear/VwLiveBridge;
.super Ljava/lang/Object;
.source "VwLiveBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final SUPPORTED:[Ljava/lang/String;

.field private static volatile actionInProgress:Z

.field private static volatile busy:Z

.field private static lastClimateRead:J

.field private static lastRead:J

.field private static lastWake:J

.field private static volatile snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    .line 23
    const-string v8, "air"

    const-string v9, "charge"

    const-string v2, "lock"

    const-string v3, "unlock"

    const-string v4, "window"

    const-string v5, "trunk"

    const-string v6, "find"

    const-string v7, "flash"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->SUPPORTED:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 2

    .line 108
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 109
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v1, "trunk"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v1, "lock"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_2
    const-string v1, "air"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_1

    :sswitch_3
    const-string v1, "window"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x3

    goto :goto_1

    :sswitch_4
    const-string v1, "unlock"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 114
    return v0

    .line 113
    :pswitch_0
    const-string p1, "trunkOpen"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 112
    :pswitch_1
    const-string p1, "windowOpen"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 111
    :pswitch_2
    const-string p1, "doorUnlocked"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 110
    :pswitch_3
    const-string p1, "climatePower"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "on"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x321820bc -> :sswitch_4
        -0x2ef42410 -> :sswitch_3
        0x1794a -> :sswitch_2
        0x32c52b -> :sswitch_1
        0x6983db4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 5

    .line 70
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->time:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2ee0

    cmp-long p0, v1, v3

    if-gez p0, :cond_0

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->available:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static climate(Landroid/widget/FrameLayout;)Ljava/lang/String;
    .locals 1

    .line 95
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string v0, "climate"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static climateMode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 100
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 101
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 102
    const-string v1, "\u5236\u51b7\u4e2d"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\u6b63\u5728\u5236\u51b7"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\u51b7\u98ce\u8fd0\u884c"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "cooling active"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "cooling on"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 103
    :cond_1
    const-string v1, "\u5236\u70ed\u4e2d"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u6b63\u5728\u5236\u70ed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u6696\u98ce\u8fd0\u884c"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\u9884\u70ed\u4e2d"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "heating active"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "heating on"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 104
    :cond_2
    return-object v0

    .line 103
    :cond_3
    :goto_0
    const-string p0, "heat"

    return-object p0

    .line 102
    :cond_4
    :goto_1
    const-string p0, "cool"

    return-object p0
.end method

.method private static command(Landroid/widget/FrameLayout;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 174
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OK:{"

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    .line 175
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-ltz p2, :cond_0

    new-instance p0, Lorg/json/JSONObject;

    add-int/lit8 p2, p2, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 119
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-boolean p2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p2, :cond_0

    goto :goto_2

    .line 123
    :cond_0
    :try_start_0
    const-string p2, "panel"

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 124
    const-string v0, "prefs"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 125
    const-string v1, "com.drivedeck.rear.PinPad"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 126
    const-string v2, "needed"

    const-class v3, Landroid/content/SharedPreferences;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 127
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    const-string v0, "pinPad"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 129
    if-eqz p2, :cond_2

    const-string v0, "ask"

    const-class v1, Ljava/lang/Runnable;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v0, v1, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 130
    :cond_1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    nop

    .line 131
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeckVW"

    const-string p2, "control permission"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    :goto_1
    return-void

    .line 120
    :cond_3
    :goto_2
    sget-boolean p2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p2, :cond_4

    const-string p2, "busy"

    goto :goto_3

    :cond_4
    const-string p2, "unavailable"

    :goto_3
    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_5

    const-string v0, "\u6b63\u5728\u6267\u884c\u8f66\u63a7"

    goto :goto_4

    :cond_5
    const-string v0, "\u5b98\u65b9\u8f66\u63a7\u6682\u4e0d\u53ef\u7528"

    :goto_4
    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;
    .locals 5

    .line 69
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->time:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xea60

    cmp-long p0, v1, v3

    if-gez p0, :cond_0

    iget-object p0, v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static display(Ljava/lang/Object;)I
    .locals 2

    .line 38
    const/4 v0, -0x1

    :try_start_0
    const-string v1, "waker"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "display"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const-string v1, "id"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :goto_1
    return v0

    :catch_0
    move-exception p0

    return v0
.end method

.method private static execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 3

    .line 135
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-string v1, "pending"

    const-string v2, "\u6b63\u5728\u6267\u884c\u8f66\u63a7"

    invoke-static {p0, p1, v1, v2}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 138
    if-eqz v1, :cond_1

    iget v1, v1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-nez v1, :cond_1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void

    .line 139
    :cond_1
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    .line 140
    return-void

    .line 135
    :cond_2
    :goto_0
    return-void
.end method

.method private static executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 2

    .line 153
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    const-string p0, "deck-car-action"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 169
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 170
    return-void
.end method

.method private static finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 3

    .line 179
    if-nez p3, :cond_0

    const-string v0, "unavailable"

    goto :goto_0

    :cond_0
    const-string v0, "status"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 180
    :goto_0
    if-nez p3, :cond_1

    const-string p3, "\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    goto :goto_1

    :cond_1
    const-string v1, "message"

    const-string v2, "\u5b98\u65b9\u8f66\u63a7\u5f53\u524d\u4e0d\u53ef\u7528"

    invoke-virtual {p3, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 181
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vehicle action "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DriveDeckVW"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    const-string v1, "confirm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    const-string v1, "trunk"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 183
    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    invoke-static {p0, p1, p3, v0, v1}, Lcom/drivedeck/rear/ControlPager;->showSafety(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Z

    move-result p3

    .line 186
    if-nez p3, :cond_2

    invoke-static {p0, p1, p2, v2}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    .line 187
    :cond_2
    return-void

    .line 189
    :cond_3
    sput-boolean v2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sput-wide v1, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    .line 190
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 191
    invoke-static {p0, p1, v0, p3}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    .line 194
    :cond_4
    return-void
.end method

.method private static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    const-string v0, "com.drivedeck.rear.Shizuku"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/content/Context;

    const-class v2, [Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "helper"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static isTarget(Landroid/widget/FrameLayout;)Z
    .locals 5

    .line 37
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.dssomobile.oneApp"

    const-string v2, "panel"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v2, "castPackage"

    new-array v3, v0, [Ljava/lang/Class;

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return v0
.end method

.method static synthetic lambda$confirm$4(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 0

    .line 129
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$executeOnce$7(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 164
    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    if-le p2, p0, :cond_0

    if-eqz p3, :cond_1

    const-string p0, "status"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "not_ready"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 165
    :cond_0
    invoke-static {p1, p4}, Lcom/drivedeck/rear/VwLiveBridge;->prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void

    .line 167
    :cond_1
    invoke-static {p1, p4, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 168
    return-void
.end method

.method static synthetic lambda$executeOnce$8(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 11

    .line 154
    nop

    .line 157
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    const/4 v2, -0x1

    :try_start_0
    sget-boolean v3, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-eqz v3, :cond_0

    const/16 v3, 0x32

    if-ge v0, v3, :cond_0

    const-wide/16 v3, 0x64

    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 158
    :cond_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->display(Ljava/lang/Object;)I

    move-result v2

    .line 159
    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    if-le v2, v0, :cond_1

    const-string v0, "vw-action"

    invoke-static {p0, v0, v2, p1}, Lcom/drivedeck/rear/VwLiveBridge;->command(Landroid/widget/FrameLayout;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 160
    :cond_1
    goto :goto_1

    :catch_0
    move-exception v0

    const-string v3, "DriveDeckVW"

    const-string v4, "official vehicle control"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    move-object v9, v1

    move v8, v2

    .line 161
    nop

    .line 162
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v5, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;

    move-object v7, p0

    move-object v10, p1

    move v6, p2

    invoke-direct/range {v5 .. v10}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;-><init>(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 169
    return-void
.end method

.method static synthetic lambda$finishAction$10(Landroid/widget/FrameLayout;Ljava/lang/String;I)V
    .locals 1

    .line 185
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$finishAction$9(Landroid/widget/FrameLayout;Ljava/lang/String;I)V
    .locals 1

    .line 184
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$poll$0(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 90
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .locals 3

    .line 90
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;-><init>(Landroid/widget/FrameLayout;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$2(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 5

    .line 88
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 89
    :cond_0
    const-string v0, "DriveDeckVW"

    if-eqz p1, :cond_1

    sput-object p1, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "official UI readings available; actions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->available:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->afterUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 90
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/drivedeck/rear/VwLiveBridge;->lastWake:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x4e20

    cmp-long p1, v1, v3

    if-lez p1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/drivedeck/rear/VwLiveBridge;->lastWake:J

    :try_start_0
    const-string p1, "panel"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "waker"

    invoke-static {p1, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "wake"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/util/function/Consumer;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;-><init>(Landroid/widget/FrameLayout;)V

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, v1, v2, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "prepare official background page"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :cond_2
    :goto_0
    return-void

    .line 88
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$poll$3(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 84
    nop

    .line 85
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "panel"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/drivedeck/rear/VwLiveBridge;->display(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/drivedeck/rear/VwLiveBridge;->read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/drivedeck/rear/VwLiveBridge;->read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "DriveDeckVW"

    const-string v3, "read official vehicle screen"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    :cond_0
    :goto_0
    nop

    .line 87
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 92
    return-void
.end method

.method static synthetic lambda$prepareAction$5(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 1

    .line 146
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic lambda$prepareAction$6(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 146
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    const-wide/16 p0, 0x3e8

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 147
    :cond_0
    const/4 p2, -0x1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 148
    :goto_0
    return-void
.end method

.method static synthetic lambda$resolveSafety$11(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    .line 202
    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$resolveSafety$12(Landroid/widget/FrameLayout;ZILjava/lang/String;)V
    .locals 2

    .line 199
    nop

    .line 200
    if-eqz p1, :cond_0

    :try_start_0
    const-string p1, "vw-confirm"

    goto :goto_0

    :cond_0
    const-string p1, "vw-cancel"

    :goto_0
    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->command(Landroid/widget/FrameLayout;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "DriveDeckVW"

    const-string v1, "official safety reply"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 202
    :goto_1
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 203
    return-void
.end method

.method private static output(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    const-string v0, "out"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static poll(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 81
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    .line 83
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;-><init>(Landroid/widget/FrameLayout;)V

    const-string p0, "deck-car-read"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 93
    return-void

    .line 81
    :cond_1
    :goto_0
    return-void
.end method

.method private static prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 5

    .line 144
    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "waker"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 145
    const-string v1, "wake"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/util/function/Consumer;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeckVW"

    const-string v2, "prepare car action"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 150
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return-object v2

    .line 41
    :cond_0
    const-wide/16 v3, 0x3a98

    const/4 v6, 0x1

    if-le v1, v6, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sget-wide v9, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sub-long/2addr v7, v9

    cmp-long v7, v7, v3

    if-ltz v7, :cond_1

    move v7, v6

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 42
    :goto_0
    const-string v8, "vw-read"

    const-string v9, "climate"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v7, :cond_2

    filled-new-array {v8, v10, v9}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_2
    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "read display "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " unavailable: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "code"

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DriveDeckVW"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 43
    :cond_3
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "OK:{"

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_4

    return-object v2

    .line 44
    :cond_4
    new-instance v10, Lorg/json/JSONObject;

    add-int/lit8 v8, v8, 0x3

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    const-string v0, "range"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "km"

    const-string v12, "unit"

    invoke-virtual {v10, v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "battery"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 46
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v16, v2

    const-string v2, "actions"

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-wide/from16 v19, v3

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide/from16 v3, v19

    goto :goto_2

    :cond_5
    move-wide/from16 v19, v3

    .line 47
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v16

    .line 48
    :cond_6
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "name"

    const-string v5, "\u7535\u91cf"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "text"

    invoke-virtual {v3, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "icon"

    invoke-virtual {v3, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 49
    :cond_7
    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "climatePower"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 50
    sget-object v13, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 51
    if-eqz v13, :cond_8

    iget v14, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-ne v14, v1, :cond_8

    move v14, v6

    goto :goto_3

    :cond_8
    const/4 v14, 0x0

    .line 52
    :goto_3
    const-string v6, "targetTemp"

    move/from16 v18, v14

    move-object/from16 p0, v15

    const-wide/high16 v14, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v10, v6, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v21

    move-object/from16 v23, v3

    const-string v3, "cabinTemp"

    invoke-virtual {v10, v3, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v24

    .line 53
    if-eqz v18, :cond_9

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v26

    if-eqz v26, :cond_9

    move/from16 v26, v7

    iget-object v7, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v7, v6, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    cmpl-double v7, v21, v14

    if-eqz v7, :cond_a

    const/16 v17, 0x1

    goto :goto_4

    :cond_9
    move/from16 v26, v7

    :cond_a
    const/16 v17, 0x0

    .line 54
    :goto_4
    const-string v7, "on"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-wide/16 v27, 0x0

    const-string v14, ""

    if-eqz v7, :cond_10

    .line 55
    if-eqz v26, :cond_b

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v26

    sput-wide v26, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    goto :goto_5

    .line 56
    :cond_b
    if-eqz v17, :cond_c

    sput-wide v27, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    .line 57
    :cond_c
    :goto_5
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_d

    if-nez v17, :cond_d

    if-eqz v18, :cond_d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v17

    sget-wide v26, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sub-long v17, v17, v26

    cmp-long v7, v17, v19

    if-gez v7, :cond_d

    iget-object v7, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v23, v7

    .line 58
    :cond_d
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-eqz v7, :cond_f

    .line 59
    sub-double v17, v21, v24

    const-wide/high16 v19, 0x3fe0000000000000L    # 0.5

    cmpl-double v7, v17, v19

    if-lez v7, :cond_e

    const-string v7, "heat"

    :goto_6
    move-object v15, v6

    goto :goto_8

    :cond_e
    sub-double v24, v24, v21

    cmpl-double v7, v24, v19

    if-lez v7, :cond_f

    const-string v7, "cool"

    goto :goto_6

    .line 65
    :cond_f
    move-object v15, v6

    goto :goto_7

    .line 61
    :cond_10
    const-string v7, "off"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    sput-wide v27, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    move-object v15, v6

    move-object v7, v14

    goto :goto_8

    .line 62
    :cond_11
    if-eqz v18, :cond_12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v17

    move-object v7, v5

    move-object v15, v6

    iget-wide v5, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->time:J

    sub-long v17, v17, v5

    const-wide/16 v5, 0x2ee0

    cmp-long v5, v17, v5

    if-gez v5, :cond_13

    .line 63
    iget-object v5, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v7, v5

    move-object v5, v6

    goto :goto_8

    .line 62
    :cond_12
    move-object v7, v5

    move-object v15, v6

    .line 65
    :cond_13
    move-object v5, v7

    :goto_7
    move-object/from16 v7, v23

    :goto_8
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v6, "readings"

    invoke-virtual {v0, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "updated"

    invoke-virtual {v0, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 66
    const-string v2, "windowOpen"

    const-string v4, "trunkOpen"

    const-string v5, "doorUnlocked"

    filled-new-array {v5, v2, v4, v15, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    :goto_9
    const/4 v3, 0x5

    if-ge v5, v3, :cond_15

    aget-object v3, v2, v5

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_14
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 67
    :cond_15
    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    move-object/from16 v3, p0

    invoke-direct {v2, v1, v0, v3}, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;-><init>(ILorg/json/JSONObject;Ljava/util/Map;)V

    return-object v2
.end method

.method static refresh(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 79
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private static resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V
    .locals 2

    .line 197
    if-eqz p3, :cond_0

    const-string v0, "pending"

    goto :goto_0

    :cond_0
    const-string v0, "cancelled"

    :goto_0
    if-eqz p3, :cond_1

    const-string v1, "\u6b63\u5728\u6267\u884c"

    goto :goto_1

    :cond_1
    const-string v1, "\u5df2\u53d6\u6d88"

    :goto_1
    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;ZILjava/lang/String;)V

    const-string p0, "deck-car-confirm"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 203
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 204
    return-void
.end method

.method private static success(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    const-string v0, "code"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 4

    .line 72
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 73
    :cond_0
    sget-object p0, Lcom/drivedeck/rear/VwLiveBridge;->SUPPORTED:[Ljava/lang/String;

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 74
    :cond_2
    return v0
.end method

.method static unlocked(Landroid/widget/FrameLayout;)Z
    .locals 1

    .line 77
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "doorUnlocked"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
