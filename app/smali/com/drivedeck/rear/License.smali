.class final Lcom/drivedeck/rear/License;
.super Ljava/lang/Object;
.source "License.java"


# static fields
.field static final API:Ljava/lang/String; = "https://disabled.invalid/api/license/linx/"

.field private static final CLIENT:Lcom/drivedeck/license/LicenseClient; = null

.field private static final HOOKS:Lcom/drivedeck/license/PhoneHooks; = null

.field private static final REFRESH_MS:J = 0x1499700L

.field private static final REFUSED:Ljava/lang/String; = "\u6fc0\u6d3b\u7801\u65e0\u6548\u3001\u5df2\u505c\u7528\uff0c\u6216\u5df2\u7ed1\u5b9a\u5176\u4ed6\u624b\u673a"

.field private static final RETRY_MS:J = 0x493e0L

.field private static final SALT:Ljava/lang/String; = "linx-phone-v1"

.field static final TEST:Ljava/lang/String; = "licenseTest"

.field private static volatile busy:Z

.field private static volatile enforced:Z

.field static volatile locked:Z

.field private static volatile next:J

.field static volatile problem:Ljava/lang/String;

.field static volatile unlocked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/License;->unlocked:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/License;->enforced:Z

    sput-boolean v0, Lcom/drivedeck/rear/License;->locked:Z

    sput-boolean v0, Lcom/drivedeck/rear/License;->busy:Z

    const-string v0, ""

    sput-object v0, Lcom/drivedeck/rear/License;->problem:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static busy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private static check(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static identity()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method static synthetic lambda$check$2(Ljava/lang/String;)V
    .locals 0

    .line 97
    return-void
.end method

.method static synthetic lambda$identity$0(Ljava/lang/String;)V
    .locals 0

    .line 69
    return-void
.end method

.method static synthetic lambda$maintain$1(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 90
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/License;->check(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    return-void
.end method

.method static maintain(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method static ok()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static refused()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static resume(Landroid/content/Context;Z)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/drivedeck/rear/License;->unlocked:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/drivedeck/rear/License;->enforced:Z

    sput-boolean v0, Lcom/drivedeck/rear/License;->locked:Z

    sput-boolean v0, Lcom/drivedeck/rear/License;->busy:Z

    const-string v0, ""

    sput-object v0, Lcom/drivedeck/rear/License;->problem:Ljava/lang/String;

    return-void
.end method

.method static saved(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method
