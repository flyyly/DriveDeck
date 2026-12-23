.class final Lcom/drivedeck/rear/CarWidgetCharge;
.super Ljava/lang/Object;
.source "CarWidgetCharge.java"


# static fields
.field private static final ACTIVE:Ljava/util/regex/Pattern;

.field static final CHARGING:I = 0x3

.field static final ENDED:I = 0x1

.field private static final FULL:Ljava/util/regex/Pattern;

.field private static final KEEP_MS:J = 0xea60L

.field static final NONE:I = 0x0

.field private static final OVER:Ljava/util/regex/Pattern;

.field static final PLUGGED:I = 0x2


# instance fields
.field private note:Ljava/lang/String;

.field private phase:I

.field private seen:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-string v0, "\u672a\u5145\u7535|\u672a\u5728\u5145\u7535|\u505c\u6b62\u5145\u7535|\u5145\u7535(\u5df2)?(\u505c\u6b62|\u4e2d\u65ad|\u7ed3\u675f|\u6682\u505c|\u5931\u8d25|\u5f02\u5e38|\u6545\u969c)|\u5df2?\u62d4\u67aa|\u672a\u63d2\u67aa|\u672a\u8fde\u63a5"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetCharge;->OVER:Ljava/util/regex/Pattern;

    .line 12
    const-string v0, "\u5145\u7535(\u5df2)?\u5b8c\u6210|\u5df2\u5145\u6ee1|\u5df2\u63d2\u67aa|\u5145\u7535\u67aa\u5df2(\u63d2\u5165|\u8fde\u63a5)|\u7b49\u5f85\u5145\u7535|\u9884\u7ea6\u5145\u7535\u4e2d"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetCharge;->FULL:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "\u5145\u7535\u4e2d|\u6b63\u5728\u5145\u7535|\u5feb\u5145\u4e2d|\u6162\u5145\u4e2d|\u5145\u7535\u5269\u4f59|\u540e\u5145\u6ee1|\u5145\u6ee1\u8fd8\u9700|\u9884\u8ba1.{0,16}\u5145\u6ee1"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetCharge;->ACTIVE:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/drivedeck/rear/CarWidgetCharge;->note:Ljava/lang/String;

    return-void
.end method

.method static phase(Ljava/lang/String;)I
    .locals 2

    .line 19
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    sget-object v1, Lcom/drivedeck/rear/CarWidgetCharge;->OVER:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 21
    :cond_1
    sget-object v1, Lcom/drivedeck/rear/CarWidgetCharge;->FULL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x2

    return p0

    .line 22
    :cond_2
    sget-object v1, Lcom/drivedeck/rear/CarWidgetCharge;->ACTIVE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x3

    :cond_3
    return v0

    .line 19
    :cond_4
    :goto_0
    return v0
.end method

.method static pick(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 26
    nop

    .line 27
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string v0, ""

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x28

    if-gt v2, v3, :cond_0

    invoke-static {v1}, Lcom/drivedeck/rear/CarWidgetCharge;->phase(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lcom/drivedeck/rear/CarWidgetCharge;->phase(Ljava/lang/String;)I

    move-result v3

    if-le v2, v3, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 28
    :cond_1
    return-object v0
.end method


# virtual methods
.method charging()Z
    .locals 2

    .line 39
    iget v0, p0, Lcom/drivedeck/rear/CarWidgetCharge;->phase:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method note()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCharge;->note:Ljava/lang/String;

    return-object v0
.end method

.method observe(Ljava/lang/String;J)V
    .locals 7

    .line 31
    invoke-static {p1}, Lcom/drivedeck/rear/CarWidgetCharge;->phase(Ljava/lang/String;)I

    move-result v0

    .line 33
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    iget v3, p0, Lcom/drivedeck/rear/CarWidgetCharge;->phase:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    const-string v3, "\u6ee1"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "\u5b8c\u6210"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v2

    .line 34
    :goto_1
    if-eqz v3, :cond_2

    iget v3, p0, Lcom/drivedeck/rear/CarWidgetCharge;->phase:I

    if-eqz v3, :cond_2

    iget-wide v3, p0, Lcom/drivedeck/rear/CarWidgetCharge;->seen:J

    sub-long v3, p2, v3

    const-wide/32 v5, 0xea60

    cmp-long v3, v3, v5

    if-gez v3, :cond_2

    return-void

    .line 35
    :cond_2
    if-ne v0, v2, :cond_3

    move v0, v1

    :cond_3
    iput v0, p0, Lcom/drivedeck/rear/CarWidgetCharge;->phase:I

    .line 36
    iget v0, p0, Lcom/drivedeck/rear/CarWidgetCharge;->phase:I

    if-nez v0, :cond_4

    const-string p1, ""

    :cond_4
    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetCharge;->note:Ljava/lang/String;

    .line 37
    iput-wide p2, p0, Lcom/drivedeck/rear/CarWidgetCharge;->seen:J

    .line 38
    return-void
.end method
