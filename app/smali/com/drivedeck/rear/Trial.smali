.class final Lcom/drivedeck/rear/Trial;
.super Ljava/lang/Object;
.source "Trial.java"


# static fields
.field private static final ASK_MS:J = 0x36ee80L

.field private static final ENDS:Ljava/lang/String; = "trialEnds"

.field private static final RETRY_MS:J = 0xea60L

.field private static final SEEN:Ljava/lang/String; = "trialSeen"

.field private static volatile busy:Z

.field private static volatile next:J

.field private static volatile test:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ask(Ljava/lang/String;)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static ends(Landroid/content/Context;)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static synthetic lambda$maintain$0(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method static maintain(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method static open(Landroid/content/Context;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 28
    const-string v0, "frame"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static running(Landroid/content/Context;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static set(Landroid/content/Context;J)V
    .locals 0

    return-void
.end method
