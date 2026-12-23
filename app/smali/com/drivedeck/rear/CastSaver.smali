.class final Lcom/drivedeck/rear/CastSaver;
.super Ljava/lang/Object;
.source "CastSaver.java"


# static fields
.field static final AUTO_STATIC:Ljava/lang/String; = "saverStatic"

.field private static final ENOUGH_PERCENT:I = 0x1e

.field static final HALF_RATE:Ljava/lang/String; = "saver30"

.field private static final IDLE_MS:J = 0x7530L

.field static final LOW:Ljava/lang/String; = "saverLow"

.field private static final LOW_PERCENT:I = 0x14

.field private static final REFRESH_EVERY_MS:J = 0x493e0L

.field private static final REFRESH_FOR_MS:J = 0x1f40L

.field static final REST:Ljava/lang/String; = "saverRest"


# instance fields
.field private final battery:Landroid/content/BroadcastReceiver;

.field private framesThen:J

.field lastWakeMs:J

.field private looks:I

.field private final main:Landroid/os/Handler;

.field private final panel:Lcom/drivedeck/rear/Panel;

.field private final refresh:Ljava/lang/Runnable;

.field private final rest:Ljava/lang/Runnable;

.field private resting:Z

.field private final watch:Ljava/lang/Runnable;

.field private wokenAt:J


# direct methods
.method public static synthetic $r8$lambda$s7flwzFNhoYbcOXi-XKn7o-I_Ic(Lcom/drivedeck/rear/CastSaver;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->rest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetframesThen(Lcom/drivedeck/rear/CastSaver;)J
    .locals 2

    iget-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->framesThen:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlooks(Lcom/drivedeck/rear/CastSaver;)I
    .locals 0

    iget p0, p0, Lcom/drivedeck/rear/CastSaver;->looks:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/drivedeck/rear/CastSaver;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/drivedeck/rear/CastSaver;)Lcom/drivedeck/rear/Panel;
    .locals 0

    iget-object p0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwokenAt(Lcom/drivedeck/rear/CastSaver;)J
    .locals 2

    iget-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fputlooks(Lcom/drivedeck/rear/CastSaver;I)V
    .locals 0

    iput p1, p0, Lcom/drivedeck/rear/CastSaver;->looks:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwokenAt(Lcom/drivedeck/rear/CastSaver;J)V
    .locals 0

    iput-wide p1, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mbattery(Lcom/drivedeck/rear/CastSaver;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/CastSaver;->battery(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    .line 29
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->lastWakeMs:J

    .line 31
    new-instance v0, Lcom/drivedeck/rear/CastSaver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastSaver$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/CastSaver;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    .line 32
    new-instance v0, Lcom/drivedeck/rear/CastSaver$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastSaver$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/CastSaver;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    .line 37
    new-instance v0, Lcom/drivedeck/rear/CastSaver$1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastSaver$1;-><init>(Lcom/drivedeck/rear/CastSaver;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CastSaver;->watch:Ljava/lang/Runnable;

    .line 58
    new-instance v0, Lcom/drivedeck/rear/CastSaver$2;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastSaver$2;-><init>(Lcom/drivedeck/rear/CastSaver;)V

    iput-object v0, p0, Lcom/drivedeck/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    .line 63
    iput-object p1, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    .line 64
    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 65
    return-void
.end method

.method private again()V
    .locals 4

    .line 121
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 122
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    const-wide/32 v2, 0x493e0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 123
    return-void
.end method

.method private await()V
    .locals 2

    .line 125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    .line 126
    iput v0, p0, Lcom/drivedeck/rear/CastSaver;->looks:I

    .line 127
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    .line 128
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->video:Lcom/drivedeck/rear/CastGpuView;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->video:Lcom/drivedeck/rear/CastGpuView;

    iget-wide v0, v0, Lcom/drivedeck/rear/CastGpuView;->frames:J

    :goto_0
    iput-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->framesThen:J

    .line 129
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->watch:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 130
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->watch:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 131
    return-void
.end method

.method private battery(Landroid/content/Intent;)V
    .locals 5

    .line 141
    const-string v0, "scale"

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "level"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 142
    if-ltz v2, :cond_5

    if-gtz v0, :cond_0

    goto :goto_2

    .line 143
    :cond_0
    mul-int/2addr v2, v1

    div-int/2addr v2, v0

    .line 144
    const-string v0, "plugged"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    .line 145
    :goto_0
    iget-object v3, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v3, v3, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "saverStatic"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "saverLow"

    if-eqz v3, :cond_3

    .line 146
    if-nez p1, :cond_2

    const/16 p1, 0x1e

    if-ge v2, p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_2
    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1, v1, v2}, Lcom/drivedeck/rear/Panel;->saveByMode(ZI)V

    goto :goto_1

    .line 147
    :cond_3
    if-nez p1, :cond_4

    const/16 p1, 0x14

    if-gt v2, p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1, v0, v2}, Lcom/drivedeck/rear/Panel;->saveByMode(ZI)V

    .line 148
    :cond_4
    :goto_1
    return-void

    .line 142
    :cond_5
    :goto_2
    return-void
.end method

.method private on()Z
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "saverRest"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private rearOff()Z
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->rearOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private rest()V
    .locals 2

    .line 112
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->castDraws()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->on()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->rearOn()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 114
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    .line 115
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    .line 116
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->drawCast(Z)V

    .line 117
    const-string v0, "DriveDeckSaver"

    const-string v1, "resting"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->again()V

    .line 119
    return-void

    .line 112
    :cond_2
    :goto_0
    return-void
.end method

.method private wake(J)V
    .locals 2

    .line 133
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->await()V

    .line 134
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->drawCast(Z)V

    .line 135
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 136
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->on()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 137
    :cond_0
    return-void
.end method


# virtual methods
.method active()V
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 80
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    const-wide/16 v1, 0x7530

    if-eqz v0, :cond_0

    invoke-direct {p0, v1, v2}, Lcom/drivedeck/rear/CastSaver;->wake(J)V

    goto :goto_0

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->on()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 83
    :cond_1
    :goto_0
    return-void
.end method

.method close()V
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastSaver;->ended()V

    .line 68
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->battery:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 69
    return-void
.end method

.method ended()V
    .locals 2

    .line 94
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    .line 95
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    .line 96
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 97
    return-void
.end method

.method fresh()Z
    .locals 4

    .line 74
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$new$0$com-drivedeck-rear-CastSaver()V
    .locals 2

    .line 33
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->rearOff()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->again()V

    return-void

    .line 35
    :cond_1
    const-wide/16 v0, 0x1f40

    invoke-direct {p0, v0, v1}, Lcom/drivedeck/rear/CastSaver;->wake(J)V

    .line 36
    return-void
.end method

.method rearChanged(Z)V
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->castDraws()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 107
    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->rest()V

    goto :goto_0

    .line 108
    :cond_1
    iget-boolean p1, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/drivedeck/rear/CastSaver;->active()V

    .line 109
    :cond_2
    :goto_0
    return-void
.end method

.method restNow()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/drivedeck/rear/CastSaver;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/CastSaver;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->rest()V

    return-void
.end method

.method resting()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    return v0
.end method

.method started()V
    .locals 0

    .line 89
    invoke-direct {p0}, Lcom/drivedeck/rear/CastSaver;->await()V

    .line 90
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastSaver;->active()V

    .line 91
    return-void
.end method

.method touched()Z
    .locals 4

    .line 100
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastSaver;->resting:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/drivedeck/rear/CastSaver;->wokenAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 101
    :goto_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastSaver;->active()V

    .line 102
    return v0
.end method
