.class final Lcom/drivedeck/rear/VwWidgetAdapter;
.super Ljava/lang/Object;
.source "VwWidgetAdapter.java"


# static fields
.field private static final CONFIGURED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;"
        }
    .end annotation
.end field

.field static final PACKAGE:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final PERCENT:Ljava/util/regex/Pattern;

.field private static final RANGE:Ljava/util/regex/Pattern;

.field private static final VARIANTS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    const-string v0, "_big"

    const-string v1, ""

    const-string v2, "_mid"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwWidgetAdapter;->VARIANTS:[Ljava/lang/String;

    .line 30
    const-string v0, "(?<!\\d)(\\d{1,4}(?:\\.\\d+)?)\\s*(?:km|\u516c\u91cc|\u5343\u7c73)(?![a-z])"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwWidgetAdapter;->RANGE:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "(?<!\\d)(100|[0-9]{1,2})(?:\\.\\d+)?\\s*[%\uff05]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwWidgetAdapter;->PERCENT:Ljava/util/regex/Pattern;

    .line 32
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/VwWidgetAdapter;->CONFIGURED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static buttons(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/appwidget/AppWidgetHostView;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 172
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 174
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/drivedeck/rear/VwWidgetAdapter;->resources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object v1

    .line 175
    invoke-static {v0, v1}, Lcom/drivedeck/rear/VwWidgetAdapter;->loginMissing(Landroid/view/View;Landroid/content/res/Resources;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 176
    :cond_1
    const-string v2, "com.drivedeck.rear.CarWidgetButtons$Button"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-class v5, Landroid/graphics/Bitmap;

    const-class v6, Landroid/view/View;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 177
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 178
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 179
    move v6, v3

    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x4

    if-gt v6, v8, :cond_b

    .line 180
    if-ne v6, v3, :cond_2

    const-string v8, ""

    goto :goto_1

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 181
    :goto_1
    sget-object v9, Lcom/drivedeck/rear/VwWidgetAdapter;->VARIANTS:[Ljava/lang/String;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v10, :cond_a

    aget-object v12, v9, v11

    .line 182
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "ll_function"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 183
    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v1, v14}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v14

    .line 184
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bt_update"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 185
    if-eqz v14, :cond_9

    instance-of v15, v3, Landroid/widget/ImageView;

    if-nez v15, :cond_3

    move/from16 v16, v6

    goto/16 :goto_6

    .line 186
    :cond_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tv_update"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v1, v5}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 187
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-static {v3, v14}, Lcom/drivedeck/rear/DriveDeckUi;->buttonLabel(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;

    move-result-object v5

    .line 188
    :cond_4
    move-object v15, v3

    check-cast v15, Landroid/widget/ImageView;

    invoke-virtual {v15}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v15

    move/from16 v16, v6

    const/16 v6, 0x80

    invoke-static {v15, v6, v6}, Lcom/drivedeck/rear/VwWidgetAdapter;->raster(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 189
    if-nez v6, :cond_5

    goto :goto_6

    .line 190
    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "tv_update_loading_spinner"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v1, v8}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_6

    const/4 v8, 0x1

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    .line 191
    :goto_3
    invoke-static {v14, v3, v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->target(Landroid/view/View;Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 192
    if-nez v3, :cond_8

    if-eqz v8, :cond_7

    goto :goto_4

    :cond_7
    const/4 v9, 0x0

    goto :goto_5

    :cond_8
    :goto_4
    const/4 v9, 0x1

    :goto_5
    or-int/2addr v7, v9

    .line 193
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    filled-new-array {v13, v5, v6, v3, v8}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    goto :goto_7

    .line 185
    :cond_9
    move/from16 v16, v6

    .line 181
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move/from16 v6, v16

    const/4 v3, 0x1

    goto/16 :goto_2

    :cond_a
    move/from16 v16, v6

    .line 179
    :goto_7
    add-int/lit8 v6, v16, 0x1

    const/4 v3, 0x1

    goto/16 :goto_0

    .line 197
    :cond_b
    if-eqz v7, :cond_c

    goto :goto_8

    :cond_c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_8
    return-object v4

    .line 198
    :catch_0
    move-exception v0

    const-string v1, "DriveDeckVW"

    const-string v2, "read controls"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static clickable(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    .line 138
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwWidgetAdapter;->visible(Landroid/view/View;Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 139
    :cond_0
    nop

    .line 140
    :goto_0
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    goto :goto_0

    .line 141
    :cond_4
    return v0

    .line 138
    :cond_5
    :goto_1
    return v0
.end method

.method private static collectTexts(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 89
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwWidgetAdapter;->visible(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 90
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 91
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x30

    if-gt v1, v2, :cond_1

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 95
    check-cast p0, Landroid/view/ViewGroup;

    .line 96
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->collectTexts(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 98
    :cond_2
    return-void
.end method

.method static configureHost(Landroid/appwidget/AppWidgetHostView;)V
    .locals 6

    .line 227
    const-string v0, "DriveDeckVW"

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/drivedeck/rear/VwWidgetAdapter;->CONFIGURED:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 229
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 230
    iget-object v2, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".big."

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x16f

    goto :goto_0

    :cond_1
    const/16 v2, 0xa7

    .line 231
    :goto_0
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 232
    const-string v4, "appWidgetCategory"

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 233
    new-instance v4, Landroid/util/SizeF;

    const/high16 v5, 0x43af0000    # 350.0f

    int-to-float v2, v2

    invoke-direct {v4, v5, v2}, Landroid/util/SizeF;-><init>(FF)V

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;Ljava/util/List;)V

    .line 234
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "widget host options configured: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    new-instance v1, Lcom/drivedeck/rear/VwWidgetAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/VwWidgetAdapter$$ExternalSyntheticLambda0;-><init>(Landroid/appwidget/AppWidgetHostView;)V

    const-wide/16 v2, 0x898

    invoke-virtual {p0, v1, v2, v3}, Landroid/appwidget/AppWidgetHostView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 239
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v1, "widget host options"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    :goto_1
    return-void

    .line 227
    :cond_2
    :goto_2
    return-void
.end method

.method static fallbackImage(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 5

    .line 220
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->resources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object v1

    .line 221
    const-string v2, "vehicle_default_big"

    const-string v3, "drawable"

    const-string v4, "com.dssomobile.oneApp"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 222
    if-nez v2, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :goto_1
    return-object v0

    .line 223
    :catch_0
    move-exception p0

    return-object v0
.end method

.method private static varargs find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 55
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 56
    const-string v3, "id"

    const-string v4, "com.dssomobile.oneApp"

    invoke-virtual {p1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 57
    if-eqz v2, :cond_0

    .line 58
    invoke-static {p0, p0, v2}, Lcom/drivedeck/rear/VwWidgetAdapter;->findVisible(Landroid/view/View;Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 59
    if-eqz v2, :cond_0

    return-object v2

    .line 55
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 62
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findVisible(Landroid/view/View;Landroid/view/View;I)Landroid/view/View;
    .locals 3

    .line 66
    invoke-static {p0, p1}, Lcom/drivedeck/rear/VwWidgetAdapter;->visible(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 67
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p2, :cond_1

    return-object p0

    .line 68
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 69
    check-cast p0, Landroid/view/ViewGroup;

    .line 70
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 71
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->findVisible(Landroid/view/View;Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 72
    if-eqz v2, :cond_2

    return-object v2

    .line 70
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 75
    :cond_3
    return-object v1
.end method

.method static isVw(Landroid/appwidget/AppWidgetHostView;)Z
    .locals 1

    .line 37
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.dssomobile.oneApp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 37
    :goto_0
    return p0
.end method

.method static synthetic lambda$configureHost$0(Landroid/appwidget/AppWidgetHostView;)V
    .locals 2

    .line 236
    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "widget initialized: children="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getChildCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasReadings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->summary(Landroid/appwidget/AppWidgetHostView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", controlSlots="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->buttons(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DriveDeckVW"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    return-void
.end method

.method static livePhoto(Landroid/appwidget/AppWidgetHostView;)Landroid/graphics/Bitmap;
    .locals 6

    .line 202
    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 204
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->resources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object v0

    .line 205
    invoke-static {p0, v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->loginMissing(Landroid/view/View;Landroid/content/res/Resources;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 206
    :cond_1
    const-string v2, "tv_app_model_name_mid"

    const-string v3, "tv_app_model_name_big"

    const-string v4, "tv_app_model_name"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 207
    const-string v3, "07"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    return-object v1

    .line 208
    :cond_2
    const-string v2, "iv_app_vehicle_picture_mid"

    const-string v3, "iv_app_vehicle_picture_big"

    const-string v4, "iv_app_vehicle_picture"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 209
    instance-of v0, p0, Landroid/widget/ImageView;

    if-nez v0, :cond_3

    return-object v1

    .line 210
    :cond_3
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 211
    if-nez p0, :cond_4

    return-object v1

    .line 212
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 213
    const/16 v3, 0x14

    if-lt v0, v3, :cond_6

    const/16 v3, 0xc

    if-ge v2, v3, :cond_5

    goto :goto_0

    .line 214
    :cond_5
    const/16 v4, 0x400

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    int-to-float v2, v2

    mul-float/2addr v4, v2

    int-to-float v0, v0

    div-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p0, v5, v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->raster(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 213
    :cond_6
    :goto_0
    return-object v1

    .line 215
    :catch_0
    move-exception p0

    const-string v0, "DriveDeckVW"

    const-string v2, "live photo"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method private static loginMissing(Landroid/view/View;Landroid/content/res/Resources;)Z
    .locals 5

    .line 79
    const-string v0, "ll_status_no_net"

    const-string v1, "tv_status_no_login"

    const-string v2, "mid_layout_root"

    const-string v3, "big_layout_root"

    const-string v4, "ll_status_no_login"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "ll_status_login_big"

    const-string v1, "ll_status_login"

    const-string v2, "ll_status_login_mid"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 79
    :goto_0
    return p0
.end method

.method private static raster(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 8

    .line 159
    if-eqz p0, :cond_1

    if-lez p1, :cond_1

    if-gtz p2, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 161
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 162
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 163
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 164
    int-to-float v6, p1

    int-to-float v3, v3

    div-float/2addr v6, v3

    int-to-float v7, p2

    int-to-float v5, v5

    div-float/2addr v7, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 165
    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 166
    sub-int v5, p1, v3

    div-int/lit8 v5, v5, 0x2

    sub-int v6, p2, v4

    div-int/lit8 v6, v6, 0x2

    add-int/2addr p1, v3

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p2, v4

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0, v5, v6, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 167
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 168
    return-object v0

    .line 167
    :catchall_0
    move-exception p1

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    throw p1

    .line 159
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z
    .locals 5

    .line 243
    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 245
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 246
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v2

    .line 247
    const-string v3, "appWidgetCategory"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 248
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result p0

    invoke-virtual {v0, p0, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidgetOptions(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 249
    return v4

    .line 250
    :catch_0
    move-exception p0

    const-string v0, "DriveDeckVW"

    const-string v2, "request widget refresh"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private static resources(Landroid/content/Context;)Landroid/content/res/Resources;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.dssomobile.oneApp"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method static summary(Landroid/appwidget/AppWidgetHostView;)Ljava/lang/String;
    .locals 11

    .line 101
    const-string v0, ""

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->isVw(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 103
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/drivedeck/rear/VwWidgetAdapter;->resources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object v1

    .line 104
    invoke-static {p0, v1}, Lcom/drivedeck/rear/VwWidgetAdapter;->loginMissing(Landroid/view/View;Landroid/content/res/Resources;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    .line 105
    :cond_1
    const-string v2, "tv_veh_last_miles_mid"

    const-string v3, "tv_veh_last_miles_big"

    const-string v4, "tv_veh_last_miles"

    const-string v5, "tvMileage"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 106
    const-string v3, "tv_veh_last_miles_unit_mid"

    const-string v4, "tv_veh_last_miles_unit_big"

    const-string v5, "tv_veh_last_miles_unit"

    const-string v6, "tvMileUnit"

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v1, v3}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 107
    const-string v4, "tv_veh_last_charge_mid"

    const-string v5, "tv_veh_last_charge_big"

    const-string v6, "tv_veh_last_charge"

    const-string v7, "tvProgress"

    const-string v8, "tvProgressValue"

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v1, v4}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 108
    const-string v5, "tv_update_time_mid"

    const-string v6, "tv_update_time_big"

    const-string v7, "tv_update_time"

    const-string v8, "tvConditionUpdateTime"

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v1, v5}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 109
    const-string v6, "tv_error_mid"

    const-string v7, "tv_error_big"

    const-string v8, "tv_tips_mid"

    const-string v9, "tv_tips_big"

    const-string v10, "tvVehicleStatus"

    filled-new-array {v6, v7, v8, v9, v10}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v1, v6}, Lcom/drivedeck/rear/VwWidgetAdapter;->text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 110
    sget-object v6, Lcom/drivedeck/rear/VwWidgetAdapter;->RANGE:Ljava/util/regex/Pattern;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 111
    sget-object v3, Lcom/drivedeck/rear/VwWidgetAdapter;->PERCENT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 112
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, " km"

    const/4 v7, 0x1

    if-eqz v4, :cond_2

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v0

    .line 113
    :goto_0
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v8, "%"

    if-eqz v4, :cond_3

    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v0

    .line 114
    :goto_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, p0, v4}, Lcom/drivedeck/rear/VwWidgetAdapter;->collectTexts(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V

    .line 115
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 116
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 117
    sget-object v9, Lcom/drivedeck/rear/VwWidgetAdapter;->RANGE:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 118
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 120
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    .line 121
    sget-object v9, Lcom/drivedeck/rear/VwWidgetAdapter;->PERCENT:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 122
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 124
    :cond_5
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, "\u66f4\u65b0"

    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "\\d{1,2}:\\d{2}"

    invoke-virtual {v4, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    move-object v5, v4

    .line 125
    :cond_7
    goto :goto_2

    .line 127
    :cond_8
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    return-object v0

    .line 128
    :cond_9
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 129
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u603b\u7eed\u822a\uff1a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_a
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7535\u91cf\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    :cond_b
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u72b6\u6001\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    :cond_c
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5361\u7247\u65f6\u95f4\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_d
    const-string v1, "\n"

    invoke-static {v1, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    .line 134
    :catch_0
    move-exception p0

    const-string v1, "DriveDeckVW"

    const-string v2, "read official widget"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static target(Landroid/view/View;Landroid/view/View;Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 145
    invoke-static {p0, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 146
    :cond_0
    invoke-static {p1, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    .line 147
    :cond_1
    instance-of p1, p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 148
    check-cast p0, Landroid/view/ViewGroup;

    .line 149
    const/4 p1, 0x0

    move-object v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_4

    .line 150
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 151
    invoke-static {v2, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    move-object v1, v2

    .line 149
    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 153
    :cond_4
    return-object v1

    .line 155
    :cond_5
    return-object v0
.end method

.method private static varargs text(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 84
    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/VwWidgetAdapter;->find(Landroid/view/View;Landroid/content/res/Resources;[Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 85
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static visible(Landroid/view/View;Landroid/view/View;)Z
    .locals 3

    .line 42
    nop

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    .line 43
    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 44
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    return v0

    .line 45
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

    .line 47
    :cond_3
    return v0
.end method
