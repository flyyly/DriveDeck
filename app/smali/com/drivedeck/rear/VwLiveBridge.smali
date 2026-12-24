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
.field private static final CLIMATE_INTERVAL:J = 0xafc8L

.field private static final MAIN:Landroid/os/Handler;

.field private static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field static final POLL_INTERVAL:J = 0x2ee0L

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static actionInProgress:Z

.field private static busy:Z

.field private static volatile lastClimateProbe:J

.field private static lastRead:J

.field private static lastWake:J

.field private static shellHelper:Ljava/lang/reflect/Method;

.field private static volatile snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 3

    .line 132
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 133
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "cool"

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
    const-string v1, "warm"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_1

    :sswitch_2
    const-string v1, "lock"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_4
    const-string v1, "window"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x3

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v1, "climate"

    packed-switch p1, :pswitch_data_0

    .line 139
    return v0

    .line 138
    :pswitch_0
    const-string p1, "trunkOpen"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 137
    :pswitch_1
    const-string p1, "windowOpen"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 136
    :pswitch_2
    const-string p1, "doorUnlocked"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 135
    :pswitch_3
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 134
    :pswitch_4
    const-string p1, "heat"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x2ef42410 -> :sswitch_4
        0x2eaf49 -> :sswitch_3
        0x32c52b -> :sswitch_2
        0x379285 -> :sswitch_1
        0x6983db4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 5

    .line 88
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->time:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x5dc0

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

    .line 119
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

    .line 124
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 125
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 126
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

    .line 127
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

    .line 128
    :cond_2
    return-object v0

    .line 127
    :cond_3
    :goto_0
    const-string p0, "heat"

    return-object p0

    .line 126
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

    .line 194
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 195
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "OK:{"

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    .line 196
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-ltz p3, :cond_0

    new-instance p0, Lorg/json/JSONObject;

    add-int/lit8 p3, p3, 0x3

    invoke-virtual {p2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 197
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "official vehicle helper did not return a result for "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DriveDeckVW"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    const/4 p0, 0x0

    return-object p0
.end method

.method static confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 144
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-boolean p2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p2, :cond_0

    goto :goto_2

    .line 148
    :cond_0
    :try_start_0
    const-string p2, "panel"

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 149
    const-string v0, "prefs"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 150
    const-string v1, "com.drivedeck.rear.PinPad"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 151
    const-string v2, "needed"

    const-class v3, Landroid/content/SharedPreferences;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 152
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 153
    const-string v0, "pinPad"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 154
    if-eqz p2, :cond_2

    const-string v0, "ask"

    const-class v1, Ljava/lang/Runnable;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v0, v1, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 155
    :cond_1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    nop

    .line 156
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeckVW"

    const-string p2, "control permission"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    :goto_1
    return-void

    .line 145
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

    .line 87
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

    .line 50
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

    .line 160
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-string v1, "pending"

    const-string v2, "\u6b63\u5728\u6267\u884c\u8f66\u63a7"

    invoke-static {p0, p1, v1, v2}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    .line 163
    return-void

    .line 160
    :cond_1
    :goto_0
    return-void
.end method

.method private static executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 2

    .line 176
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 191
    return-void
.end method

.method private static finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 10

    .line 202
    const-string v0, "warm"

    const-string v1, "doorUnlocked"

    const-string v2, "active"

    if-nez p3, :cond_0

    const-string v3, "unavailable"

    goto :goto_0

    :cond_0
    const-string v3, "status"

    invoke-virtual {p3, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 203
    :goto_0
    if-nez p3, :cond_1

    const-string v4, "\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    goto :goto_1

    :cond_1
    const-string v4, "message"

    const-string v5, "\u5b98\u65b9\u8f66\u63a7\u5f53\u524d\u4e0d\u53ef\u7528"

    invoke-virtual {p3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 204
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "vehicle action "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DriveDeckVW"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const-string v5, "confirm"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "trunk"

    const/4 v8, 0x0

    if-eqz v5, :cond_3

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 206
    new-instance p3, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    invoke-static {p0, p1, v4, p3, v0}, Lcom/drivedeck/rear/ControlPager;->showSafety(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)Z

    move-result p3

    .line 209
    if-nez p3, :cond_2

    invoke-static {p0, p1, p2, v8}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    .line 210
    :cond_2
    return-void

    .line 212
    :cond_3
    sput-boolean v8, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-wide/16 v8, 0x0

    sput-wide v8, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    .line 213
    sget-object p2, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 214
    if-eqz p2, :cond_c

    if-eqz p3, :cond_c

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v5

    if-eqz v5, :cond_c

    const-string v5, "success"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 216
    :try_start_0
    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v5, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 217
    :cond_4
    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "window"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    const-string v5, "windowOpen"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v1, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 218
    :cond_5
    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    const-string v5, "trunkOpen"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v1, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 219
    :cond_6
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "cool"

    if-nez v1, :cond_7

    :try_start_1
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_7
    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 220
    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    .line 221
    iget-object v1, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    const-string v2, "climate"

    if-eqz p3, :cond_8

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v5, "heat"

    goto :goto_2

    :cond_8
    const-string v5, ""

    :cond_9
    :goto_2
    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 222
    iget-object p2, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    const-string v0, "climatePower"

    if-eqz p3, :cond_a

    const-string p3, "on"

    goto :goto_3

    :cond_a
    const-string p3, "off"

    :goto_3
    invoke-virtual {p2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 224
    :cond_b
    goto :goto_4

    :catch_0
    move-exception p2

    const-string p3, "update confirmed state"

    invoke-static {v6, p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    :cond_c
    :goto_4
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_d

    .line 227
    invoke-static {p0, p1, v3, v4}, Lcom/drivedeck/rear/ControlPager;->feedback(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->afterUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V

    .line 230
    :cond_d
    return-void
.end method

.method private static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->shellHelper:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 41
    const-string v0, "com.drivedeck.rear.Shizuku"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 42
    const-class v1, Landroid/content/Context;

    const-class v2, [Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "helper"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->shellHelper:Ljava/lang/reflect/Method;

    .line 43
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->shellHelper:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 45
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->shellHelper:Ljava/lang/reflect/Method;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static isTarget(Landroid/widget/FrameLayout;)Z
    .locals 5

    .line 49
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

.method static synthetic lambda$confirm$5(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 0

    .line 154
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$executeOnce$7(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 185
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

    .line 186
    :cond_0
    invoke-static {p1, p4}, Lcom/drivedeck/rear/VwLiveBridge;->prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void

    .line 188
    :cond_1
    invoke-static {p1, p4, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 189
    return-void
.end method

.method static synthetic lambda$executeOnce$8(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 11

    .line 177
    nop

    .line 179
    const/4 v1, 0x0

    const/4 v2, -0x1

    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->display(Ljava/lang/Object;)I

    move-result v2

    .line 180
    const/4 v0, 0x1

    if-le v2, v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "vw-action"

    invoke-static {p0, v0, v2, p1}, Lcom/drivedeck/rear/VwLiveBridge;->command(Landroid/widget/FrameLayout;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 181
    :cond_0
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v3, "DriveDeckVW"

    const-string v4, "official vehicle control"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    move-object v9, v1

    move v8, v2

    .line 182
    nop

    .line 183
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v5, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;

    move-object v7, p0

    move-object v10, p1

    move v6, p2

    invoke-direct/range {v5 .. v10}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;-><init>(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 190
    return-void
.end method

.method static synthetic lambda$finishAction$10(Landroid/widget/FrameLayout;Ljava/lang/String;I)V
    .locals 1

    .line 208
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$finishAction$9(Landroid/widget/FrameLayout;Ljava/lang/String;I)V
    .locals 1

    .line 207
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$poll$1(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 114
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$2(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .locals 3

    .line 114
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;-><init>(Landroid/widget/FrameLayout;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$3(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 6

    .line 106
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 107
    :cond_0
    const-string v0, "panel"

    const-string v1, "DriveDeckVW"

    if-eqz p1, :cond_1

    .line 108
    sput-object p1, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "official UI readings available; actions="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->available:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->afterUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V

    .line 111
    :try_start_0
    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->homeData(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "update front vehicle status"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 114
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/drivedeck/rear/VwLiveBridge;->lastWake:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xafc8

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/drivedeck/rear/VwLiveBridge;->lastWake:J

    :try_start_1
    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "waker"

    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "wake"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/util/function/Consumer;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;)V

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, v0, v2, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    const-string p1, "prepare official background page"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 115
    :cond_2
    :goto_0
    return-void

    .line 106
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$poll$4(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 102
    nop

    .line 103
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

    .line 104
    :cond_0
    :goto_0
    nop

    .line 105
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 116
    return-void
.end method

.method static synthetic lambda$prepareAction$6(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 169
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    goto :goto_0

    .line 170
    :cond_0
    const/4 p2, -0x1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 171
    :goto_0
    return-void
.end method

.method static synthetic lambda$resolveSafety$11(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    .line 238
    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$resolveSafety$12(Landroid/widget/FrameLayout;ZILjava/lang/String;)V
    .locals 2

    .line 235
    nop

    .line 236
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

    .line 237
    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "DriveDeckVW"

    const-string v1, "official safety reply"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 238
    :goto_1
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 239
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "deck-car-io"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private static output(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    const-string v0, "out"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static poll(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 97
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 98
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Display;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 99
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

    const-wide/16 v2, 0x2ee0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    .line 101
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;-><init>(Landroid/widget/FrameLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 117
    return-void

    .line 99
    :cond_1
    :goto_0
    return-void
.end method

.method private static prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 5

    .line 167
    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "waker"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 168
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

    .line 172
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeckVW"

    const-string v2, "prepare car action"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 173
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return-object v2

    .line 53
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 54
    const/4 v6, 0x1

    if-le v1, v6, :cond_1

    sget-wide v7, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateProbe:J

    sub-long v7, v3, v7

    const-wide/32 v9, 0xafc8

    cmp-long v7, v7, v9

    if-ltz v7, :cond_1

    move v7, v6

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 55
    :goto_0
    if-eqz v7, :cond_2

    sput-wide v3, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateProbe:J

    .line 56
    :cond_2
    const-string v3, "vw-read"

    const-string v4, "climate"

    if-eqz v7, :cond_3

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v3, v7, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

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

    .line 57
    :cond_4
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "OK:{"

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_5

    return-object v2

    .line 58
    :cond_5
    new-instance v7, Lorg/json/JSONObject;

    add-int/lit8 v3, v3, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 59
    const-string v0, "range"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "km"

    const-string v9, "unit"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "battery"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 60
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    const-string v13, "actions"

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_6

    invoke-virtual {v13}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v14

    :goto_2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v16

    move-object/from16 v17, v2

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v12, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, v17

    goto :goto_2

    :cond_6
    move-object/from16 v17, v2

    .line 61
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    return-object v17

    .line 62
    :cond_7
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_8

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    const-string v14, "name"

    const-string v15, "\u7535\u91cf"

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v13

    const-string v14, "text"

    invoke-virtual {v13, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    const-string v13, "icon"

    invoke-virtual {v11, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 63
    :cond_8
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "climatePower"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 64
    sget-object v14, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 65
    if-eqz v14, :cond_9

    iget v15, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-ne v15, v1, :cond_9

    goto :goto_3

    :cond_9
    const/4 v6, 0x0

    .line 66
    :goto_3
    const-string v15, "targetTemp"

    move/from16 p0, v6

    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    move-object/from16 v17, v2

    invoke-virtual {v7, v15, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    move-object/from16 v18, v10

    const-string v10, "cabinTemp"

    invoke-virtual {v7, v10, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v19

    .line 67
    const-string v5, "on"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    move/from16 v23, v6

    const-string v6, "off"

    if-nez v23, :cond_b

    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_b

    if-eqz p0, :cond_b

    .line 68
    iget-object v13, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 69
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v23

    if-eqz v23, :cond_a

    move-object/from16 v23, v13

    iget-object v13, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v18, v13

    move-object/from16 v13, v23

    goto :goto_4

    :cond_a
    move-object/from16 v23, v13

    .line 71
    :cond_b
    :goto_4
    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_f

    .line 72
    if-eqz p0, :cond_c

    iget-object v5, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    move-object/from16 v24, v10

    move-object/from16 v23, v11

    const-wide/high16 v10, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v5, v15, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Double;->compare(DD)I

    move-result v5

    if-nez v5, :cond_d

    .line 73
    iget-object v5, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    goto :goto_5

    .line 72
    :cond_c
    move-object/from16 v24, v10

    move-object/from16 v23, v11

    .line 74
    :cond_d
    :goto_5
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->isFinite(D)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 75
    sub-double v10, v1, v19

    const-wide/high16 v21, 0x3fe0000000000000L    # 0.5

    cmpl-double v5, v10, v21

    if-lez v5, :cond_e

    const-string v18, "heat"

    goto :goto_6

    :cond_e
    sub-double v19, v19, v1

    cmpl-double v1, v19, v21

    if-lez v1, :cond_10

    const-string v18, "cool"

    goto :goto_6

    .line 71
    :cond_f
    move-object/from16 v24, v10

    move-object/from16 v23, v11

    .line 78
    :cond_10
    :goto_6
    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_11

    move-object v1, v2

    goto :goto_7

    :cond_11
    move-object/from16 v1, v18

    .line 79
    :goto_7
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "readings"

    move-object/from16 v5, v17

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 80
    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, v23

    invoke-virtual {v0, v1, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "updated"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 81
    const-string v1, "windowOpen"

    const-string v2, "trunkOpen"

    const-string v3, "doorUnlocked"

    move-object/from16 v4, v24

    filled-new-array {v3, v1, v2, v15, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    :goto_8
    const/4 v2, 0x5

    if-ge v5, v2, :cond_14

    aget-object v2, v1, v5

    .line 82
    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_9

    .line 83
    :cond_12
    if-eqz p0, :cond_13

    iget-object v3, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v3, v14, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 81
    :cond_13
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 85
    :cond_14
    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    move/from16 v2, p1

    invoke-direct {v1, v2, v0, v12}, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;-><init>(ILorg/json/JSONObject;Ljava/util/Map;)V

    return-object v1
.end method

.method static refresh(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 95
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateProbe:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private static resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V
    .locals 2

    .line 233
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

    .line 234
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 240
    return-void
.end method

.method private static success(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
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
    .locals 0

    .line 90
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveCommand;->supports(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static unlocked(Landroid/widget/FrameLayout;)Z
    .locals 1

    .line 93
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
