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

.field private static volatile busy:Z

.field private static lastRead:J

.field private static lastWake:J

.field private static volatile snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->ACTIONS:Ljava/util/Map;

    .line 27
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

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 5

    .line 56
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

.method static confirm(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 73
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "\u539f\u8f66\u63a7\u8f66\u6682\u4e0d\u53ef\u7528"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 74
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u786e\u8ba4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u6267\u884c\u5b98\u65b9 App \u7684\u8f66\u8f86\u63a7\u5236\u64cd\u4f5c\uff1f"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda2;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 80
    return-void
.end method

.method static data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;
    .locals 5

    .line 55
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

    .line 42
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

    .line 82
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda4;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;Ljava/lang/String;)V

    const-string p0, "deck-car-action"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 86
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 87
    return-void
.end method

.method private static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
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

    .line 41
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

    .line 77
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$confirm$5(Landroid/widget/FrameLayout;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 76
    :try_start_0
    const-string p2, "panel"

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "prefs"

    invoke-static {p2, p3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/SharedPreferences;

    const-string v0, "com.drivedeck.rear.PinPad"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "needed"

    const-class v2, Landroid/content/SharedPreferences;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 77
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, "pinPad"

    invoke-static {p2, p3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p3, "ask"

    const-class v0, Ljava/lang/Runnable;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, p3, v0, p0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeckVW"

    const-string p2, "control permission"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    :goto_1
    return-void
.end method

.method static synthetic lambda$execute$6(Landroid/widget/FrameLayout;Z)V
    .locals 2

    .line 85
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string p1, "\u5df2\u63d0\u4ea4\u7ed9\u5b98\u65b9\u8f66\u63a7\uff0c\u8bf7\u7559\u610f\u539f\u8f66\u786e\u8ba4\u6216\u53cd\u9988"

    goto :goto_0

    :cond_0
    const-string p1, "\u5b98\u65b9\u8f66\u63a7\u5f53\u524d\u4e0d\u53ef\u6267\u884c"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static synthetic lambda$execute$7(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;Ljava/lang/String;)V
    .locals 3

    .line 84
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "vw-action"

    iget p1, p1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v2, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OK:action"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    move v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "DriveDeckVW"

    const-string v1, "official vehicle control"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    :cond_0
    :goto_0
    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance p2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Z)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 86
    return-void
.end method

.method static synthetic lambda$poll$0(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .locals 3

    .line 68
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$2(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 5

    .line 66
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 67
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

    .line 68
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

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;)V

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

    .line 69
    :cond_2
    :goto_0
    return-void

    .line 66
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$poll$3(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 62
    nop

    .line 63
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

    .line 64
    :cond_0
    :goto_0
    nop

    .line 65
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 70
    return-void
.end method

.method private static output(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    const-string v0, "out"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static poll(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 59
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    .line 61
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;)V

    const-string p0, "deck-car-read"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 71
    return-void

    .line 59
    :cond_1
    :goto_0
    return-void
.end method

.method private static read(Landroid/content/Context;I)Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    .line 45
    :cond_0
    const-string v1, "vw-read"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->success(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "read display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " unavailable: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "code"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DriveDeckVW"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 46
    :cond_1
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "OK:{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_2

    return-object v0

    .line 47
    :cond_2
    new-instance v2, Lorg/json/JSONObject;

    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 48
    const-string p0, "range"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "km"

    const-string v4, "unit"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "battery"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 49
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v8, "actions"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 50
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v0

    .line 51
    :cond_4
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "name"

    const-string v9, "\u7535\u91cf"

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v8, "text"

    invoke-virtual {v2, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v6, "icon"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 52
    :cond_5
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "readings"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "updated"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 53
    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    invoke-direct {v0, p1, p0, v7}, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;-><init>(ILorg/json/JSONObject;Ljava/util/Map;)V

    return-object v0
.end method

.method static refresh(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 57
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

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

    .line 40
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
