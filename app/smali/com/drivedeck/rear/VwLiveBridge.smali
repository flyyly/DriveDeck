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

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    .line 26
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

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static available(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 5

    .line 73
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

    .line 98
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

    .line 103
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 104
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 105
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

    .line 106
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

    .line 107
    :cond_2
    return-object v0

    .line 106
    :cond_3
    :goto_0
    const-string p0, "heat"

    return-object p0

    .line 105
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

    .line 165
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->helper(Landroid/content/Context;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 166
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OK:{"

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    .line 167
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

    .line 111
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-boolean p2, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p2, :cond_0

    goto :goto_2

    .line 115
    :cond_0
    :try_start_0
    const-string p2, "panel"

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 116
    const-string v0, "prefs"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 117
    const-string v1, "com.drivedeck.rear.PinPad"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 118
    const-string v2, "needed"

    const-class v3, Landroid/content/SharedPreferences;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 119
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    const-string v0, "pinPad"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 121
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

    .line 122
    :cond_1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    nop

    .line 123
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "DriveDeckVW"

    const-string p2, "control permission"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    :goto_1
    return-void

    .line 112
    :cond_3
    :goto_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    sget-boolean p1, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz p1, :cond_4

    const-string p1, "\u6b63\u5728\u6267\u884c\u8f66\u63a7\uff0c\u8bf7\u7a0d\u5019"

    goto :goto_3

    :cond_4
    const-string p1, "\u5b98\u65b9\u8f66\u63a7\u6682\u4e0d\u53ef\u7528"

    :goto_3
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;
    .locals 5

    .line 72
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
    .locals 2

    .line 127
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    .line 129
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 130
    if-eqz v1, :cond_1

    iget v1, v1, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-nez v1, :cond_1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void

    .line 131
    :cond_1
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    .line 132
    return-void

    .line 127
    :cond_2
    :goto_0
    return-void
.end method

.method private static executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    const-string p0, "deck-car-action"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 161
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 162
    return-void
.end method

.method private static finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 3

    .line 171
    if-nez p3, :cond_0

    const-string v0, "unavailable"

    goto :goto_0

    :cond_0
    const-string v0, "status"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    :goto_0
    if-nez p3, :cond_1

    const-string p3, "\u8f66\u63a7\u540e\u53f0\u5c1a\u672a\u8fde\u63a5"

    goto :goto_1

    :cond_1
    const-string v1, "message"

    const-string v2, "\u5b98\u65b9\u8f66\u63a7\u5f53\u524d\u4e0d\u53ef\u7528"

    invoke-virtual {p3, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 173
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

    .line 174
    const-string v1, "confirm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "trunk"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 176
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 177
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u540e\u5907\u7bb1"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda8;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    .line 178
    const-string v2, "\u786e\u8ba4"

    invoke-virtual {p3, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda9;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    .line 179
    const-string v2, "\u53d6\u6d88"

    invoke-virtual {p3, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p3

    .line 180
    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda10;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;I)V

    invoke-virtual {p3, v1}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 181
    invoke-virtual {p3}, Landroid/app/AlertDialog;->show()V

    .line 182
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 183
    const p1, -0xebdbd6

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x41a00000    # 20.0f

    invoke-static {v0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x1

    const p2, -0xcaaca8

    invoke-virtual {p0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 184
    invoke-virtual {p3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    :cond_2
    const/4 p0, -0x1

    invoke-virtual {p3, p0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    const p1, -0x971e3b

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 186
    const/4 p0, -0x2

    invoke-virtual {p3, p0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    const p1, -0x50383f

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 187
    return-void

    .line 189
    :cond_3
    const/4 p1, 0x0

    sput-boolean p1, Lcom/drivedeck/rear/VwLiveBridge;->actionInProgress:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    .line 190
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 191
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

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

    .line 121
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwLiveBridge;->execute(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$executeOnce$7(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 156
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

    .line 157
    :cond_0
    invoke-static {p1, p4}, Lcom/drivedeck/rear/VwLiveBridge;->prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    return-void

    .line 159
    :cond_1
    invoke-static {p1, p4, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 160
    return-void
.end method

.method static synthetic lambda$executeOnce$8(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V
    .locals 11

    .line 146
    nop

    .line 149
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

    .line 150
    :cond_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->display(Ljava/lang/Object;)I

    move-result v2

    .line 151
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

    .line 152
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

    .line 153
    nop

    .line 154
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v5, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;

    move-object v7, p0

    move-object v10, p1

    move v6, p2

    invoke-direct/range {v5 .. v10}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda3;-><init>(ZLandroid/widget/FrameLayout;ILorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 161
    return-void
.end method

.method static synthetic lambda$finishAction$10(Landroid/widget/FrameLayout;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 179
    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$finishAction$11(Landroid/widget/FrameLayout;Ljava/lang/String;ILandroid/content/DialogInterface;)V
    .locals 0

    .line 180
    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$finishAction$9(Landroid/widget/FrameLayout;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 178
    const/4 p3, 0x1

    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V

    return-void
.end method

.method static synthetic lambda$poll$0(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 93
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .locals 3

    .line 93
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sget-object p1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda13;-><init>(Landroid/widget/FrameLayout;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$2(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V
    .locals 5

    .line 91
    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 92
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

    .line 93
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

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda11;-><init>(Landroid/widget/FrameLayout;)V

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

    .line 94
    :cond_2
    :goto_0
    return-void

    .line 91
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$poll$3(Landroid/widget/FrameLayout;)V
    .locals 4

    .line 87
    nop

    .line 88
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

    .line 89
    :cond_0
    :goto_0
    nop

    .line 90
    sget-object v1, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;Lcom/drivedeck/rear/VwLiveBridge$Snapshot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 95
    return-void
.end method

.method static synthetic lambda$prepareAction$5(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 1

    .line 138
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwLiveBridge;->executeOnce(Landroid/widget/FrameLayout;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic lambda$prepareAction$6(Landroid/widget/FrameLayout;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    .line 138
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

    .line 139
    :cond_0
    const/4 p2, -0x1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 140
    :goto_0
    return-void
.end method

.method static synthetic lambda$resolveSafety$12(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    .line 201
    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$resolveSafety$13(Landroid/widget/FrameLayout;ZILjava/lang/String;)V
    .locals 2

    .line 198
    nop

    .line 199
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

    .line 200
    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "DriveDeckVW"

    const-string v1, "official safety reply"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 201
    :goto_1
    sget-object v0, Lcom/drivedeck/rear/VwLiveBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 202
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

    .line 84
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

    .line 85
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/VwLiveBridge;->busy:Z

    .line 86
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda12;-><init>(Landroid/widget/FrameLayout;)V

    const-string p0, "deck-car-read"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 95
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 96
    return-void

    .line 84
    :cond_1
    :goto_0
    return-void
.end method

.method private static prepareAction(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 5

    .line 136
    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "waker"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 137
    const-string v1, "wake"

    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/util/function/Consumer;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "com.dssomobile.oneApp"

    new-instance v4, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeckVW"

    const-string v2, "prepare car action"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/drivedeck/rear/VwLiveBridge;->finishAction(Landroid/widget/FrameLayout;Ljava/lang/String;ILorg/json/JSONObject;)V

    .line 142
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

    .line 43
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return-object v2

    .line 44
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

    .line 45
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

    .line 46
    :cond_3
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->output(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "OK:{"

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_4

    return-object v2

    .line 47
    :cond_4
    new-instance v10, Lorg/json/JSONObject;

    add-int/lit8 v8, v8, 0x3

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 48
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

    .line 49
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

    .line 50
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v16

    .line 51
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

    .line 52
    :cond_7
    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "climatePower"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 53
    sget-object v13, Lcom/drivedeck/rear/VwLiveBridge;->snapshot:Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    .line 54
    if-eqz v13, :cond_8

    iget v14, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    if-ne v14, v1, :cond_8

    move v14, v6

    goto :goto_3

    :cond_8
    const/4 v14, 0x0

    .line 55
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

    .line 56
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

    .line 57
    :goto_4
    const-string v7, "on"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-wide/16 v27, 0x0

    const-string v14, ""

    if-eqz v7, :cond_10

    .line 58
    if-eqz v26, :cond_b

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v26

    sput-wide v26, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    goto :goto_5

    .line 59
    :cond_b
    if-eqz v17, :cond_c

    sput-wide v27, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    .line 60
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

    .line 61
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

    .line 62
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

    .line 68
    :cond_f
    move-object v15, v6

    goto :goto_7

    .line 64
    :cond_10
    const-string v7, "off"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    sput-wide v27, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    move-object v15, v6

    move-object v7, v14

    goto :goto_8

    .line 65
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

    .line 66
    iget-object v5, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v13, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v7, v5

    move-object v5, v6

    goto :goto_8

    .line 65
    :cond_12
    move-object v7, v5

    move-object v15, v6

    .line 68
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

    .line 69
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

    .line 70
    :cond_15
    new-instance v2, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;

    move-object/from16 v3, p0

    invoke-direct {v2, v1, v0, v3}, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;-><init>(ILorg/json/JSONObject;Ljava/util/Map;)V

    return-object v2
.end method

.method static refresh(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 82
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastRead:J

    sput-wide v0, Lcom/drivedeck/rear/VwLiveBridge;->lastClimateRead:J

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private static resolveSafety(Landroid/widget/FrameLayout;Ljava/lang/String;IZ)V
    .locals 2

    .line 197
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/drivedeck/rear/VwLiveBridge$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;ZILjava/lang/String;)V

    const-string p0, "deck-car-confirm"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 203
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

.method static supports(Landroid/widget/FrameLayout;Ljava/lang/String;)Z
    .locals 4

    .line 75
    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->isTarget(Landroid/widget/FrameLayout;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 76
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

    .line 77
    :cond_2
    return v0
.end method

.method static unlocked(Landroid/widget/FrameLayout;)Z
    .locals 1

    .line 80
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
