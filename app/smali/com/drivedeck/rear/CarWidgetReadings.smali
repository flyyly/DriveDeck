.class final Lcom/drivedeck/rear/CarWidgetReadings;
.super Ljava/lang/Object;
.source "CarWidgetReadings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/CarWidgetReadings$Fields;
    }
.end annotation


# static fields
.field private static final FACTS:[[Ljava/lang/String;

.field private static final NUMBER:Ljava/util/regex/Pattern;

.field private static final PERCENT:Ljava/util/regex/Pattern;

.field private static final RANGE:Ljava/util/regex/Pattern;

.field private static final TOTAL:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 9
    const-string v0, "([0-9]{1,3}(?:[.,][0-9]+)?)\\s*[%\uff05]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->PERCENT:Ljava/util/regex/Pattern;

    .line 10
    const-string v0, "[0-9]+(?:[.,][0-9]+)?\\s*(?:km|\u516c\u91cc|\u5343\u7c73|mi|\u82f1\u91cc)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->RANGE:Ljava/util/regex/Pattern;

    .line 11
    const-string v0, "[0-9]+(?:[.,][0-9]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    .line 47
    const-string v0, "\u7eaf\u7535\u7eed\u822a"

    const-string v1, "battery"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u7eaf\u7535"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "\u7535\u91cf"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "\u71c3\u6cb9\u7eed\u822a"

    const-string v1, "fuel"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "\u71c3\u6cb9"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "\u6cb9\u91cf"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->FACTS:[[Ljava/lang/String;

    .line 70
    const-string v0, "([0-9]+(?:[.,][0-9]+)?)\\s*(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->TOTAL:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 72
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "[-\u2014\u2013]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-gt v0, v1, :cond_0

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    :cond_0
    return-void
.end method

.method static distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 14
    sget-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->RANGE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 15
    :cond_0
    sget-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "(?i)km|\u516c\u91cc|\u5343\u7c73|mi|\u82f1\u91cc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static format([Ljava/lang/String;Lcom/drivedeck/rear/CarWidgetReadings$Fields;)Ljava/lang/String;
    .locals 10

    .line 29
    const/4 v0, 0x5

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v1, p0, v1

    invoke-interface {p1, v1}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    aget-object v2, p0, v2

    invoke-interface {p1, v2}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x9

    aget-object v3, p0, v3

    invoke-interface {p1, v3}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 30
    const/16 v4, 0xf

    aget-object v4, p0, v4

    invoke-interface {p1, v4}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    aget-object v5, p0, v5

    invoke-interface {p1, v5}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x11

    aget-object v6, p0, v6

    invoke-interface {p1, v6}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 31
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 32
    const-string v8, "\u603b\u7eed\u822a"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v8, "\u7eaf\u7535\u7eed\u822a"

    invoke-static {v2, v4}, Lcom/drivedeck/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v8, "\u71c3\u6cb9\u7eed\u822a"

    invoke-static {v3, v6}, Lcom/drivedeck/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const/16 v8, 0xb

    aget-object v8, p0, v8

    invoke-interface {p1, v8}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    invoke-static {v8, v9}, Lcom/drivedeck/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u526f\u6cb9\u7bb1\u7eed\u822a"

    invoke-static {v7, v9, v8}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const/16 v8, 0x8

    aget-object v8, p0, v8

    invoke-interface {p1, v8}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 37
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v2, v4}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 38
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0, v1}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 39
    :cond_1
    const-string v0, "\u7535\u91cf"

    invoke-static {v7, v0, v5}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const/16 v0, 0xa

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v3, v6}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v1, "\u6cb9\u91cf"

    invoke-static {v7, v1, v0}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const/16 v0, 0xc

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5145\u7535"

    invoke-static {v7, v1, v0}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const/16 v0, 0xd

    aget-object v0, p0, v0

    invoke-interface {p1, v0}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u72b6\u6001"

    invoke-static {v7, v1, v0}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const/16 v0, 0xe

    aget-object p0, p0, v0

    invoke-interface {p1, p0}, Lcom/drivedeck/rear/CarWidgetReadings$Fields;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u5361\u7247\u65f6\u95f4"

    invoke-static {v7, p1, p0}, Lcom/drivedeck/rear/CarWidgetReadings;->add(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string p0, "\n"

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static geely(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .line 25
    const-string v0, "37%"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v0, "36%"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 26
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 v3, 0x2

    if-nez p0, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-array p0, v3, [Ljava/lang/String;

    aput-object p1, p0, v2

    aput-object p2, p0, v1

    goto :goto_2

    :cond_2
    :goto_1
    new-array p0, v3, [Ljava/lang/String;

    const-string p1, ""

    aput-object p1, p0, v2

    aput-object p1, p0, v1

    :goto_2
    return-object p0
.end method

.method static page(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 52
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 53
    const v5, 0xff1a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 54
    if-lez v5, :cond_0

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 56
    :cond_1
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 57
    sget-object v1, Lcom/drivedeck/rear/CarWidgetReadings;->FACTS:[[Ljava/lang/String;

    array-length v3, v1

    move v4, v2

    :goto_1
    const/4 v5, 0x1

    if-ge v4, v3, :cond_3

    aget-object v6, v1, v4

    aget-object v7, v6, v2

    invoke-interface {v0, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 58
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "name"

    aget-object v9, v6, v2

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    aget-object v8, v6, v2

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "text"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "icon"

    aget-object v5, v6, v5

    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 57
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 59
    :cond_3
    sget-object v1, Lcom/drivedeck/rear/CarWidgetReadings;->TOTAL:Ljava/util/regex/Pattern;

    const-string v2, "\u603b\u7eed\u822a"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 60
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    .line 61
    if-nez v2, :cond_4

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 62
    :cond_4
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 63
    if-eqz v2, :cond_5

    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_5
    move-object v5, v3

    :goto_2
    const-string v6, "range"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    if-eqz v2, :cond_6

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_6
    move-object v1, v3

    :goto_3
    const-string v2, "unit"

    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v1, "\u5361\u7247\u65f6\u95f4"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 66
    const-string v1, "readings"

    invoke-virtual {v4, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    const-string p0, "\u66f4\u65b0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_4

    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u66f4\u65b0\u4e8e "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_8
    :goto_4
    const-string p0, "updated"

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    return-object v4
.end method

.method static percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 18
    sget-object v0, Lcom/drivedeck/rear/CarWidgetReadings;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\uff05"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 19
    :cond_1
    sget-object p1, Lcom/drivedeck/rear/CarWidgetReadings;->PERCENT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_2

    return-object v1

    .line 21
    :cond_2
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2c

    const/16 v2, 0x2e

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    cmpg-double p1, v2, v4

    if-gtz p1, :cond_3

    goto :goto_0

    :cond_3
    move-object p0, v1

    :goto_0
    return-object p0
.end method
