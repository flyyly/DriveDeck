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
.field private static final ACTIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static volatile actionInProgress:Z

.field private static volatile busy:Z

.field private static lastClimateRead:J

.field private static lastRead:J

.field private static lastWake:J

.field private static volatile snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    .line 26
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    const-string v1, "lock"

    const-string v2, "CarControlSwitchComponent_door"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    const-string v1, "window"

    const-string v2, "CarControlSwitchComponent_window"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    const-string v1, "trunk"

    const-string v2, "CarControlSwitchComponent_trunk"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    const-string v1, "find"

    const-string v2, "CarControlSwitchComponent_honk"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    const-string v1, "flash"

    const-string v2, "CarControlSwitchComponent_flash"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 5

    .line 62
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

    .line 79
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

    .line 84
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 85
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 86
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

    .line 87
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

    .line 88
    :cond_2
    return-object v0

    .line 87
    :cond_3
    :goto_0
    const-string p0, "heat"

    return-object p0

    .line 86
    :cond_4
    :goto_1
    const-string p0, "cool"

    return-object p0
.end method

.method static confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 92
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-boolean p2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p2, :cond_0

    goto :goto_2

    .line 94
    :cond_0
    :try_start_0
    const-string p2, "panel"

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 95
    const-string v0, "prefs"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 96
    const-string v1, "com.drivedeck.rear.PinPad"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 97
    const-string v2, "needed"

    const-class v3, Landroid/content/SharedPreferences;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 98
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    const-string v0, "pinPad"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 100
    if-eqz p2, :cond_2

    const-string v0, "ask"

    const-class v1, Ljava/lang/Runnable;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, v0, v1, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 101
    :cond_1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    nop

    .line 102
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeckVW"

    const-string p2, "control permission"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    :goto_1
    return-void

    .line 92
    :cond_3
    :goto_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u539f\u8f66\u63a7\u8f66\u6682\u4e0d\u53ef\u7528"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;
    .locals 5

    .line 61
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

    .line 41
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

    .line 106
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    const/4 v1, 0x1

    sput-boolean v1, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    .line 108
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    const-string p0, "deck-car-action"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 123
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 124
    return-void

    .line 106
    :cond_1
    :goto_0
    return-void
.end method

.method private static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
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

    .line 40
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

    .line 100
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$execute$5(Landroid/widget/FrameLayout;Z)V
    .locals 4

    .line 119
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    .line 120
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz p1, :cond_0

    const-string p1, "\u5df2\u63d0\u4ea4\u7ed9\u5b98\u65b9\u8f66\u63a7"

    goto :goto_0

    :cond_0
    const-string p1, "\u5b98\u65b9\u8f66\u63a7\u5f53\u524d\u4e0d\u53ef\u6267\u884c"

    :goto_0
    invoke-static {v3, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 121
    sput-wide v1, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    .line 122
    return-void
.end method

.method static synthetic lambda$execute$6(Landroid/widget/FrameLayout;Ljava/lang/String;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 4

    .line 109
    nop

    .line 112
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    :try_start_0
    sget-boolean v2, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-eqz v2, :cond_0

    const/16 v2, 0x28

    if-ge v1, v2, :cond_0

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 113
    :cond_0
    sget-boolean v1, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-nez v1, :cond_1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 114
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "vw-action"

    iget p2, p2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {v2, p2, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 115
    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OK:action"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    move v0, p1

    .line 117
    :cond_1
    goto :goto_1

    :catch_0
    move-exception p1

    const-string p2, "DriveDeckVW"

    const-string v1, "official vehicle control"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    :goto_1
    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Z)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 123
    return-void
.end method

.method static synthetic lambda$poll$0(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .locals 3

    .line 74
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$2(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 5

    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 73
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

    .line 74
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

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;-><init>(Landroid/widget/FrameLayout;)V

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

    .line 75
    :cond_2
    :goto_0
    return-void

    .line 72
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$poll$3(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 68
    nop

    .line 69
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

    .line 70
    :cond_0
    :goto_0
    nop

    .line 71
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 76
    return-void
.end method

.method private static output(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    const-string v0, "out"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static poll(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 65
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

    .line 66
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    .line 67
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;)V

    const-string p0, "deck-car-read"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 77
    return-void

    .line 65
    :cond_1
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return-object v2

    .line 44
    :cond_0
    const-wide/16 v3, 0x3a98

    const/4 v5, 0x1

    if-le v1, v5, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sget-wide v8, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sub-long/2addr v6, v8

    cmp-long v6, v6, v3

    if-ltz v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 45
    :goto_0
    const-string v6, "vw-read"

    const-string v7, "climate"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v5, :cond_2

    filled-new-array {v6, v8, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_2
    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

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

    .line 46
    :cond_3
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "OK:{"

    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_4

    return-object v2

    .line 47
    :cond_4
    new-instance v8, Lorg/json/JSONObject;

    add-int/lit8 v6, v6, 0x3

    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 48
    const-string v0, "range"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "km"

    const-string v10, "unit"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "battery"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 49
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    const-string v14, "actions"

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_5

    invoke-virtual {v14}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v2

    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v16

    move-wide/from16 v18, v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v13, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, v17

    move-wide/from16 v3, v18

    goto :goto_2

    :cond_5
    move-object/from16 v17, v2

    move-wide/from16 v18, v3

    .line 50
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v17

    .line 51
    :cond_6
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "name"

    const-string v14, "\u7535\u91cf"

    invoke-virtual {v3, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "text"

    invoke-virtual {v3, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "icon"

    invoke-virtual {v3, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 52
    :cond_7
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "climatePower"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 53
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    const-string v11, "on"

    if-eqz v8, :cond_8

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    if-nez v5, :cond_8

    sget-object v8, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    if-eqz v8, :cond_8

    sget-object v8, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    iget v8, v8, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-ne v8, v1, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    sget-wide v16, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sub-long v14, v14, v16

    cmp-long v8, v14, v18

    if-gez v8, :cond_8

    .line 54
    sget-object v3, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    iget-object v3, v3, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 56
    :cond_8
    if-eqz v5, :cond_9

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sput-wide v11, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    .line 57
    :cond_9
    const-string v5, "off"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, ""

    if-eqz v4, :cond_a

    const-wide/16 v3, 0x0

    sput-wide v3, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    move-object v3, v5

    .line 58
    :cond_a
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "readings"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "updated"

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-direct {v2, v1, v0, v13}, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;-><init>(ILorg/json/JSONObject;Ljava/util/Map;)V

    return-object v2
.end method

.method static refresh(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 63
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private static success(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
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
