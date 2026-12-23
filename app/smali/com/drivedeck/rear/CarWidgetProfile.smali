.class final Lcom/drivedeck/rear/CarWidgetProfile;
.super Ljava/lang/Object;
.source "CarWidgetProfile.java"


# static fields
.field private static final EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

.field private static final KM:Ljava/util/regex/Pattern;

.field private static final NUMBER:Ljava/util/regex/Pattern;

.field private static final PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;


# instance fields
.field final external:[Ljava/lang/String;

.field final heightDp:I

.field final label:Ljava/lang/String;

.field final pkg:Ljava/lang/String;

.field final provider:Ljava/lang/String;

.field final widthDp:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 16
    const-string v0, "(?<![\\d.,])\\d+(?:[.,]\\d+)?\\s*(?:km|\u516c\u91cc|\u5343\u7c73)(?![a-z])"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->KM:Ljava/util/regex/Pattern;

    .line 17
    const-string v0, "\\d+(?:[.,]\\d+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->NUMBER:Ljava/util/regex/Pattern;

    .line 18
    new-instance v0, Lcom/drivedeck/rear/CarWidgetProfile;

    const/16 v6, 0x1ea

    const/16 v7, 0xb8

    const-string v3, "\u9886\u514b"

    const-string v4, "com.lynkco.customer"

    const-string v5, "com.lynkco.vehicle.widget.ListWidgetProvider"

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/drivedeck/rear/CarWidgetProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v2, Lcom/drivedeck/rear/CarWidgetProfile;

    const/16 v12, 0x14a

    const/16 v13, 0x6e

    const-string v9, "\u5409\u5229\u94f6\u6cb3"

    const-string v10, "com.geelygalaxy.customer"

    const-string v11, "com.geely.galaxy.car.weight.appwidget.WgProviderMiddle"

    move-object v8, v2

    invoke-direct/range {v8 .. v13}, Lcom/drivedeck/rear/CarWidgetProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v9, Lcom/drivedeck/rear/CarWidgetProfile;

    const/16 v7, 0x186

    const/16 v8, 0x6e

    const-string v4, "\u5409\u5229\u6c7d\u8f66"

    const-string v5, "com.geely.consumer"

    const-string v6, "com.geely.consumer.carcontrol.widget.appwidget.Wg_Middle"

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/drivedeck/rear/CarWidgetProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    filled-new-array {v0, v2, v9}, [Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;

    .line 23
    sget-object v0, Lcom/drivedeck/rear/CarWidgetData;->ROWS:[[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lcom/drivedeck/rear/CarWidgetProfile;

    sput-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    .line 25
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    sget-object v3, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 26
    sget-object v3, Lcom/drivedeck/rear/CarWidgetData;->ROWS:[[Ljava/lang/String;

    aget-object v10, v3, v2

    .line 27
    sget-object v3, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    new-instance v11, Lcom/drivedeck/rear/CarWidgetProfile;

    const/4 v4, 0x1

    aget-object v5, v10, v4

    aget-object v6, v10, v1

    const/4 v4, 0x3

    aget-object v7, v10, v4

    const-string v4, "zeekr"

    aget-object v8, v10, v0

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/16 v4, 0xaf

    goto :goto_1

    :cond_0
    const/16 v4, 0x91

    :goto_1
    move v9, v4

    invoke-static {v6, v7, v9}, Lcom/drivedeck/rear/DriveDeckUi;->widgetHeight(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    const/16 v8, 0x186

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, Lcom/drivedeck/rear/CarWidgetProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)V

    aput-object v11, v3, v2

    .line 25
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 29
    :cond_1
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    .line 41
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/drivedeck/rear/CarWidgetProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)V

    .line 42
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetProfile;->label:Ljava/lang/String;

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/CarWidgetProfile;->provider:Ljava/lang/String;

    iput p4, p0, Lcom/drivedeck/rear/CarWidgetProfile;->widthDp:I

    iput p5, p0, Lcom/drivedeck/rear/CarWidgetProfile;->heightDp:I

    .line 45
    iput-object p6, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    .line 46
    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 217
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "[-\u2014\u2013]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 218
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 219
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff1a"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    return-void

    .line 217
    :cond_2
    :goto_0
    return-void
.end method

.method private static collectNotes(Landroid/view/View;Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 115
    const/16 v0, 0xa

    if-le p2, v0, :cond_0

    return-void

    .line 116
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 118
    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 119
    instance-of p0, p0, Landroid/widget/ViewAnimator;

    .line 120
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 121
    if-nez p0, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->collectNotes(Landroid/view/View;Ljava/util/List;I)V

    .line 120
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 123
    :cond_4
    return-void
.end method

.method private static collectRanges(Landroid/view/View;Landroid/view/View;Ljava/util/Set;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 179
    const/16 v0, 0xa

    if-gt p3, v0, :cond_6

    invoke-static {p0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto/16 :goto_2

    .line 180
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 181
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->KM:Ljava/util/regex/Pattern;

    move-object v2, p0

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 182
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 184
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 185
    check-cast p0, Landroid/view/ViewGroup;

    .line 186
    nop

    .line 187
    nop

    .line 188
    const-string v0, ""

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    move-object v2, v0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_4

    .line 189
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 190
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_3

    invoke-static {v6, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 191
    move-object v7, v6

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 192
    sget-object v8, Lcom/drivedeck/rear/CarWidgetProfile;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_2

    add-int/lit8 v4, v4, 0x1

    move-object v0, v7

    .line 193
    :cond_2
    const-string v8, "(?i)km|\u516c\u91cc|\u5343\u7c73"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v5, v5, 0x1

    move-object v2, v7

    .line 195
    :cond_3
    add-int/lit8 v7, p3, 0x1

    invoke-static {v6, p1, p2, v7}, Lcom/drivedeck/rear/CarWidgetProfile;->collectRanges(Landroid/view/View;Landroid/view/View;Ljava/util/Set;I)V

    .line 188
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 197
    :cond_4
    if-ne v4, v1, :cond_5

    if-ne v5, v1, :cond_5

    invoke-static {v0, v2}, Lcom/drivedeck/rear/CarWidgetProfile;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 199
    :cond_5
    return-void

    .line 179
    :cond_6
    :goto_2
    return-void
.end method

.method private static collectText(Landroid/view/View;Landroid/view/View;ILjava/util/Set;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 151
    const/16 v0, 0x19

    if-gt p4, v0, :cond_3

    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_3

    invoke-static {p0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 152
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p2, :cond_1

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 153
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x30

    if-gt v2, v3, :cond_1

    const-string v2, "[-\u2014\u2013]+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 156
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 157
    check-cast p0, Landroid/view/ViewGroup;

    .line 158
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p4, 0x1

    invoke-static {v2, p1, p2, p3, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->collectText(Landroid/view/View;Landroid/view/View;ILjava/util/Set;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 160
    :cond_2
    return-void

    .line 151
    :cond_3
    :goto_1
    return-void
.end method

.method static count()I
    .locals 2

    .line 36
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v0, v0

    sget-object v1, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method static distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 125
    invoke-static {p0, p1}, Lcom/drivedeck/rear/CarWidgetReadings;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private externalText(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 141
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 142
    const-string v1, "\\|"

    invoke-virtual {p3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    array-length v1, p3

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const-string v4, ""

    const/4 v5, 0x1

    if-ge v3, v1, :cond_3

    aget-object v6, p3, v3

    .line 143
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    .line 144
    :cond_0
    const-string v7, "id"

    iget-object v8, p0, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {p2, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 145
    if-eqz v6, :cond_1

    invoke-static {p1, p1, v6, v0, v2}, Lcom/drivedeck/rear/CarWidgetProfile;->collectText(Landroid/view/View;Landroid/view/View;ILjava/util/Set;I)V

    .line 146
    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v6

    if-le v6, v5, :cond_2

    return-object v4

    .line 142
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 148
    :cond_3
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p1

    if-ne p1, v5, :cond_4

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    :cond_4
    return-object v4
.end method

.method private field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 201
    const-string v0, "id"

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 202
    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/drivedeck/rear/CarWidgetProfile;
    .locals 1

    .line 48
    if-eqz p0, :cond_1

    iget-object v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-nez v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/drivedeck/rear/CarWidgetProfile;->lookup(Ljava/lang/String;Ljava/lang/String;)Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object p0

    return-object p0

    .line 48
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static lookup(Ljava/lang/String;Ljava/lang/String;)Lcom/drivedeck/rear/CarWidgetProfile;
    .locals 6

    .line 58
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 59
    iget-object v5, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v4, Lcom/drivedeck/rear/CarWidgetProfile;->provider:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    .line 58
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 60
    :cond_1
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 61
    iget-object v4, v3, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, v3, Lcom/drivedeck/rear/CarWidgetProfile;->provider:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    .line 60
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 62
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method static nameOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 32
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    iget-object v5, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object p0, v4, Lcom/drivedeck/rear/CarWidgetProfile;->label:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 33
    :cond_1
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object p0, v3, Lcom/drivedeck/rear/CarWidgetProfile;->label:Ljava/lang/String;

    return-object p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 34
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private regionDistance(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 171
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 172
    invoke-static {p3, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2, p4}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 173
    :cond_0
    invoke-static {p3, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result p2

    const-string p4, ""

    if-nez p2, :cond_1

    return-object p4

    .line 174
    :cond_1
    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 175
    const/4 v0, 0x0

    invoke-static {p3, p1, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->collectRanges(Landroid/view/View;Landroid/view/View;Ljava/util/Set;I)V

    .line 176
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object p4, p1

    check-cast p4, Ljava/lang/String;

    :cond_2
    return-object p4
.end method

.method private regionPercent(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 163
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 164
    invoke-static {p3, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 165
    :cond_0
    const-string v0, "wg_tv_energy_percent"

    invoke-direct {p0, p3, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v2, "wg_tv_energy_percent_unit"

    invoke-direct {p0, p3, p2, v2}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 166
    instance-of p3, v0, Landroid/widget/TextView;

    if-eqz p3, :cond_3

    invoke-static {v0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 167
    :cond_1
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 168
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 167
    :cond_2
    invoke-static {p1, v1}, Lcom/drivedeck/rear/CarWidgetReadings;->percent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 166
    :cond_3
    :goto_0
    return-object v1
.end method

.method private static shown(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    .line 209
    nop

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 210
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 211
    :cond_0
    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    .line 212
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_0

    .line 214
    :cond_3
    return v0
.end method

.method static supports(Ljava/lang/String;)Z
    .locals 6

    .line 53
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->PROFILES:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    iget-object v5, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_1
    sget-object v0, Lcom/drivedeck/rear/CarWidgetProfile;->EXTRA:[Lcom/drivedeck/rear/CarWidgetProfile;

    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    iget-object v5, v5, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 55
    :cond_3
    return v2
.end method

.method private text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 205
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 206
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_0

    invoke-static {p2, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private visibleAny(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Z
    .locals 2

    .line 128
    const-string v0, "id"

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 129
    const/4 p3, 0x0

    if-eqz p2, :cond_0

    invoke-static {p1, p1, p2, p3}, Lcom/drivedeck/rear/CarWidgetProfile;->visibleAny(Landroid/view/View;Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    :cond_0
    return p3
.end method

.method private static visibleAny(Landroid/view/View;Landroid/view/View;II)Z
    .locals 5

    .line 132
    const/16 v0, 0x19

    const/4 v1, 0x0

    if-gt p3, v0, :cond_4

    invoke-static {p0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 133
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, p2, :cond_1

    return v2

    .line 134
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 135
    check-cast p0, Landroid/view/ViewGroup;

    .line 136
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v4, p3, 0x1

    invoke-static {v3, p1, p2, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->visibleAny(Landroid/view/View;Landroid/view/View;II)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 138
    :cond_3
    return v1

    .line 132
    :cond_4
    :goto_1
    return v1
.end method


# virtual methods
.method charge(Landroid/view/View;Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 7

    .line 106
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    const/16 v1, 0xc

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    const/16 v2, 0xd

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "condition_ll|condition_txt|wg_alarm_container|wg_tv_warn_text"

    .line 107
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 108
    const-string v2, "\\|"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 109
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    invoke-direct {p0, p1, p2, v5}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 110
    :goto_2
    if-eqz v5, :cond_2

    invoke-static {v5, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-static {v5, v1, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->collectNotes(Landroid/view/View;Ljava/util/List;I)V

    .line 108
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 112
    :cond_3
    invoke-static {v1}, Lcom/drivedeck/rear/CarWidgetCharge;->pick(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$summary$0$com-drivedeck-rear-CarWidgetProfile(Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Lcom/drivedeck/rear/CarWidgetProfile;->externalText(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method summary(Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 8

    invoke-static/range {p1 .. p1}, Lcom/drivedeck/rear/VwWidgetAdapter;->summary(Landroid/appwidget/AppWidgetHostView;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :original_summary
    return-object v0
    :original_summary

    .line 65
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_2

    .line 66
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    const/4 v3, 0x4

    aget-object v0, v0, v3

    const-string v3, "\\|"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v0, v1

    .line 67
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-direct {p0, p1, p2, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->visibleAny(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v2

    .line 66
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->external:[Ljava/lang/String;

    new-instance v1, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/CarWidgetProfile;Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;)V

    invoke-static {v0, v1}, Lcom/drivedeck/rear/CarWidgetReadings;->format([Ljava/lang/String;Lcom/drivedeck/rear/CarWidgetReadings$Fields;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 71
    :cond_2
    nop

    .line 72
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->provider:Ljava/lang/String;

    const-string v3, ".ListWidgetProvider"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 73
    const-string v0, "tv_mileage"

    invoke-direct {p0, p1, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "txt_km"

    invoke-direct {p0, p1, p2, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 74
    const-string v1, "tv_electricity"

    invoke-direct {p0, p1, p2, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    const-string v3, "txt_bar"

    invoke-direct {p0, p1, p2, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 76
    const-string v4, "time"

    invoke-direct {p0, p1, p2, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 77
    const-string v5, "condition_txt"

    invoke-direct {p0, p1, p2, v5}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto/16 :goto_1

    .line 78
    :cond_3
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile;->provider:Ljava/lang/String;

    const-string v3, ".WgProviderMiddle"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "wg_tv_warn_text"

    const-string v4, "wg_tv_update_time"

    const-string v5, "wg_energy_container_electric"

    const-string v6, "wg_energy_container_oil"

    if-eqz v0, :cond_5

    .line 79
    const-string v0, "wg_middle_init"

    invoke-direct {p0, p1, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->field(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->shown(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-object v2

    .line 80
    :cond_4
    const-string v0, "wg_tv_mileage"

    invoke-direct {p0, p1, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "wg_tv_mileage_unit"

    invoke-direct {p0, p1, p2, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    const-string v1, "wg_energy_bar_electric"

    invoke-direct {p0, p1, p2, v5, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->regionDistance(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 82
    const-string v5, "wg_energy_bar_oil"

    invoke-direct {p0, p1, p2, v6, v5}, Lcom/drivedeck/rear/CarWidgetProfile;->regionDistance(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 83
    invoke-direct {p0, p1, p2, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 84
    invoke-direct {p0, p1, p2, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v3, v5

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_1

    .line 86
    :cond_5
    const-string v0, "wg_middle_text_mileage"

    invoke-direct {p0, p1, p2, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "wg_middle_text_mileage_km"

    invoke-direct {p0, p1, p2, v7}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/drivedeck/rear/CarWidgetProfile;->distance(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-direct {p0, p1, p2, v6}, Lcom/drivedeck/rear/CarWidgetProfile;->regionPercent(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 88
    invoke-direct {p0, p1, p2, v5}, Lcom/drivedeck/rear/CarWidgetProfile;->regionPercent(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 87
    invoke-static {v0, v6, v5}, Lcom/drivedeck/rear/CarWidgetReadings;->geely(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 89
    aget-object v1, v5, v1

    .line 90
    const/4 v6, 0x1

    aget-object v5, v5, v6

    .line 91
    invoke-direct {p0, p1, p2, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 92
    invoke-direct {p0, p1, p2, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->text(Landroid/view/View;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v3, v2

    .line 94
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    const-string v6, "\u603b\u7eed\u822a"

    invoke-static {p2, v6, v0}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v0, "\u7eaf\u7535"

    invoke-static {p2, v0, v2}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v0, "\u71c3\u6cb9"

    invoke-static {p2, v0, v3}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v0, "\u7535\u91cf"

    invoke-static {p2, v0, v5}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v0, "\u6cb9\u91cf"

    invoke-static {p2, v0, v1}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string v0, "\u5361\u7247\u65f6\u95f4"

    invoke-static {p2, v0, v4}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string v0, "\u72b6\u6001"

    invoke-static {p2, v0, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->add(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

