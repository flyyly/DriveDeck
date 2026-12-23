.class final Lcom/drivedeck/rear/CarWidgetButtons;
.super Ljava/lang/Object;
.source "CarWidgetButtons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/CarWidgetButtons$Prompt;,
        Lcom/drivedeck/rear/CarWidgetButtons$Button;
    }
.end annotation


# static fields
.field private static final ICON:I = 0x80


# instance fields
.field private final seen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/CarWidgetButtons;->seen:Ljava/util/Map;

    return-void
.end method

.method private static actions(Landroid/appwidget/AppWidgetHostView;)[Ljava/lang/String;
    .locals 8

    .line 113
    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object p0

    .line 114
    :goto_0
    if-eqz p0, :cond_2

    sget-object v1, Lcom/drivedeck/rear/CarWidgetActionData;->ROWS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    iget-object v7, p0, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    return-object v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 115
    :cond_2
    return-object v0
.end method

.method static answer(Landroid/appwidget/AppWidgetHostView;Ljava/lang/String;Z)Z
    .locals 4

    .line 138
    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetButtons;->prompt(Landroid/appwidget/AppWidgetHostView;)Lcom/drivedeck/rear/CarWidgetButtons$Prompt;

    move-result-object v0

    .line 139
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, v0, Lcom/drivedeck/rear/CarWidgetButtons$Prompt;->title:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 140
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetButtons;->actions(Landroid/appwidget/AppWidgetHostView;)[Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    aget-object v2, p1, v1

    invoke-static {v0, v2}, Lcom/drivedeck/rear/CarWidgetButtons;->resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    .line 142
    aget-object v2, p1, v1

    const/4 v3, 0x2

    aget-object v3, p1, v3

    invoke-static {v0, v2, v3}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v2}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    aget-object v3, p1, v1

    if-eqz p2, :cond_1

    const/4 p2, 0x4

    goto :goto_0

    :cond_1
    const/4 p2, 0x5

    :goto_0
    aget-object p1, p1, p2

    invoke-static {v0, v3, p1}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {v2, p1}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    .line 143
    invoke-static {p1, p0}, Lcom/drivedeck/rear/CarWidgetButtons;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 139
    :cond_3
    :goto_1
    return v1
.end method

.method private static clickable(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    .line 154
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 155
    :cond_0
    :goto_0
    if-eqz p0, :cond_5

    .line 156
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 157
    :cond_1
    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 155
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

    .line 156
    :cond_4
    :goto_1
    return v0

    .line 159
    :cond_5
    return v0

    .line 154
    :cond_6
    :goto_2
    return v0
.end method

.method private static clickables(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 167
    invoke-static {p0, p1}, Lcom/drivedeck/rear/CarWidgetButtons;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/drivedeck/rear/CarWidgetButtons;->clickables(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 169
    :cond_1
    return-void
.end method

.method private static collect(Landroid/view/View;Landroid/view/View;IILjava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "II",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    if-eq p0, p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4

    :cond_0
    const/16 v0, 0x18

    if-gt p3, v0, :cond_4

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    goto :goto_1

    .line 218
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p2, :cond_2

    invoke-interface {p4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 220
    check-cast p0, Landroid/view/ViewGroup;

    .line 221
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p3, 0x1

    invoke-static {v2, p1, p2, v3, p4}, Lcom/drivedeck/rear/CarWidgetButtons;->collect(Landroid/view/View;Landroid/view/View;IILjava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 223
    :cond_3
    return-void

    .line 217
    :cond_4
    :goto_1
    return-void
.end method

.method private static draw(Landroid/graphics/drawable/Drawable;FFF)Landroid/graphics/Bitmap;
    .locals 3

    .line 184
    const/16 v0, 0x80

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 185
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 186
    const/high16 v2, 0x42800000    # 64.0f

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 187
    invoke-virtual {v1, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 188
    neg-float p1, p2

    neg-float p2, p3

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 189
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 190
    return-object v0

    .line 189
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static draw(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;
    .locals 4

    .line 176
    invoke-virtual {p0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    .line 177
    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 178
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43000000    # 128.0f

    div-float v1, v2, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 181
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    invoke-static {p0, v1, v2, v0}, Lcom/drivedeck/rear/CarWidgetButtons;->draw(Landroid/graphics/drawable/Drawable;FFF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 177
    :cond_2
    :goto_1
    return-object v1
.end method

.method static fill(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;"
        }
    .end annotation

    .line 92
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-object p0

    .line 93
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 94
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    .line 95
    nop

    .line 96
    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    iget-object v5, v5, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iget-object v6, v2, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v3, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 97
    :cond_2
    if-gez v3, :cond_3

    return-object p0

    .line 98
    :cond_3
    invoke-interface {v0, v3, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 99
    goto :goto_0

    .line 100
    :cond_4
    return-object v0
.end method

.method private static id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 207
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "id"

    invoke-virtual {p0, p2, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static name(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;
    .locals 1
    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->buttonLabel(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static one(Landroid/view/View;I)Landroid/view/View;
    .locals 3

    .line 210
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 212
    const/4 v2, 0x0

    invoke-static {p0, p0, p1, v2, v1}, Lcom/drivedeck/rear/CarWidgetButtons;->collect(Landroid/view/View;Landroid/view/View;IILjava/util/List;)V

    .line 213
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    :cond_1
    return-object v0

    .line 210
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static onlyClickable(Landroid/view/View;Landroid/view/View;)Landroid/view/View;
    .locals 2

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 163
    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/CarWidgetButtons;->clickables(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V

    .line 164
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static plain(Landroid/graphics/Bitmap;)Z
    .locals 10

    .line 195
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 196
    mul-int v8, v6, v7

    new-array v9, v8, [I

    .line 197
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v9

    move v3, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 198
    const/4 p0, 0x0

    move v0, p0

    move v1, v0

    :goto_0
    if-ge v0, v8, :cond_2

    aget v2, v9, v0

    .line 199
    ushr-int/lit8 v3, v2, 0x18

    const/16 v4, 0x80

    if-ge v3, v4, :cond_0

    goto :goto_1

    .line 200
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 201
    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    .line 202
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v5, v2

    const/16 v2, 0x28

    if-le v5, v2, :cond_1

    return p0

    .line 198
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 204
    :cond_2
    int-to-float v0, v1

    int-to-float v1, v8

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    const/4 p0, 0x1

    :cond_3
    return p0
.end method

.method private static press(Landroid/view/View;)Z
    .locals 5

    .line 147
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0

    .line 148
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/AdapterView;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 149
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView;

    .line 150
    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->getPositionForView(Landroid/view/View;)I

    move-result v2

    .line 151
    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v3

    invoke-virtual {v0, p0, v2, v3, v4}, Landroid/widget/AdapterView;->performItemClick(Landroid/view/View;IJ)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method static prompt(Landroid/appwidget/AppWidgetHostView;)Lcom/drivedeck/rear/CarWidgetButtons$Prompt;
    .locals 7

    .line 129
    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetButtons;->actions(Landroid/appwidget/AppWidgetHostView;)[Ljava/lang/String;

    move-result-object v0

    .line 130
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    aget-object v4, v0, v1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v4

    aget-object v5, v0, v2

    invoke-static {v4, v5}, Lcom/drivedeck/rear/CarWidgetButtons;->resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v4

    goto :goto_1

    :cond_1
    :goto_0
    move-object v4, v3

    .line 131
    :goto_1
    if-nez v4, :cond_2

    move-object v1, v3

    goto :goto_2

    :cond_2
    aget-object v5, v0, v2

    aget-object v1, v0, v1

    invoke-static {v4, v5, v1}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-static {p0, v1}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 132
    :goto_2
    if-eqz v1, :cond_5

    aget-object v5, v0, v2

    const/4 v6, 0x4

    aget-object v6, v0, v6

    invoke-static {v4, v5, v6}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v5}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, p0}, Lcom/drivedeck/rear/CarWidgetButtons;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_4

    .line 133
    :cond_3
    aget-object p0, v0, v2

    const/4 v2, 0x3

    aget-object v0, v0, v2

    invoke-static {v4, p0, v0}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {v1, p0}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    .line 134
    new-instance v0, Lcom/drivedeck/rear/CarWidgetButtons$Prompt;

    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_4
    const-string p0, ""

    :goto_3
    invoke-direct {v0, p0, v3}, Lcom/drivedeck/rear/CarWidgetButtons$Prompt;-><init>(Ljava/lang/String;Lcom/drivedeck/rear/CarWidgetButtons$Prompt-IA;)V

    return-object v0

    .line 132
    :cond_5
    :goto_4
    return-object v3
.end method

.method static refresh(Landroid/appwidget/AppWidgetHostView;)Z
    .locals 8

    .line 119
    invoke-static {p0}, Lcom/drivedeck/rear/CarWidgetButtons;->actions(Landroid/appwidget/AppWidgetHostView;)[Ljava/lang/String;

    move-result-object v0

    .line 120
    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v2

    aget-object v3, v0, v1

    invoke-static {v2, v3}, Lcom/drivedeck/rear/CarWidgetButtons;->resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    .line 121
    :goto_0
    if-nez v2, :cond_1

    return v1

    .line 122
    :cond_1
    const/4 v3, 0x1

    aget-object v3, v0, v3

    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    .line 123
    aget-object v7, v0, v1

    invoke-static {v2, v7, v6}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-static {p0, v6}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v6

    .line 124
    invoke-static {v6, p0}, Lcom/drivedeck/rear/CarWidgetButtons;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0

    .line 122
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 126
    :cond_3
    return v1
.end method

.method static resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;
    .locals 0

    .line 50
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 51
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method click(Landroid/appwidget/AppWidgetHostView;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    .locals 3

    .line 105
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CarWidgetButtons;->read(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    .line 106
    iget-object v2, v0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-boolean p1, v0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->enabled:Z

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    iget-object p1, v0, Lcom/drivedeck/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {p3, p1}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/drivedeck/rear/CarWidgetButtons$Button;->-$$Nest$fgettarget(Lcom/drivedeck/rear/CarWidgetButtons$Button;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/CarWidgetButtons;->press(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 109
    :cond_2
    return v1
.end method

.method read(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/appwidget/AppWidgetHostView;",
            ")",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarWidgetButtons$Button;",
            ">;"
        }
    .end annotation

    invoke-static/range {p1 .. p1}, Lcom/drivedeck/rear/VwWidgetAdapter;->buttons(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :original_buttons
    return-object v0
    :original_buttons

    .line 55
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 56
    if-nez v1, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    invoke-static {v4}, Lcom/drivedeck/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/drivedeck/rear/CarWidgetProfile;

    move-result-object v4

    .line 57
    :goto_0
    if-nez v4, :cond_1

    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/appwidget/AppWidgetHostView;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/drivedeck/rear/CarWidgetButtons;->resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v5

    .line 58
    :goto_1
    if-nez v5, :cond_2

    return-object v2

    .line 59
    :cond_2
    invoke-static/range {p1 .. p1}, Lcom/drivedeck/rear/CarWidgetButtons;->prompt(Landroid/appwidget/AppWidgetHostView;)Lcom/drivedeck/rear/CarWidgetButtons$Prompt;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    move v6, v8

    goto :goto_2

    :cond_3
    move v6, v7

    .line 60
    :goto_2
    sget-object v9, Lcom/drivedeck/rear/CarWidgetIconData;->SLOTS:[[Ljava/lang/String;

    array-length v10, v9

    move v11, v7

    :goto_3
    if-ge v11, v10, :cond_16

    aget-object v12, v9, v11

    .line 61
    iget-object v13, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v14, v12, v7

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    goto/16 :goto_e

    .line 62
    :cond_4
    nop

    .line 63
    nop

    .line 64
    const/4 v13, 0x5

    aget-object v14, v12, v13

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    const/4 v15, 0x6

    if-nez v14, :cond_7

    .line 65
    iget-object v14, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v13, v12, v13

    invoke-static {v5, v14, v13}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    invoke-static {v1, v13}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v13

    .line 66
    instance-of v14, v13, Landroid/widget/AdapterView;

    if-nez v14, :cond_5

    goto/16 :goto_e

    .line 67
    :cond_5
    check-cast v13, Landroid/widget/AdapterView;

    .line 68
    aget-object v14, v12, v15

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v16

    sub-int v14, v14, v16

    .line 69
    if-ltz v14, :cond_15

    invoke-virtual {v13}, Landroid/widget/AdapterView;->getChildCount()I

    move-result v3

    if-lt v14, v3, :cond_6

    goto/16 :goto_e

    .line 70
    :cond_6
    invoke-virtual {v13, v14}, Landroid/widget/AdapterView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    goto :goto_4

    .line 64
    :cond_7
    move-object v3, v1

    const/4 v13, 0x0

    .line 72
    :goto_4
    iget-object v14, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    aget-object v7, v12, v8

    invoke-static {v5, v14, v7}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-static {v3, v7}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v7

    .line 73
    if-nez v7, :cond_8

    goto/16 :goto_e

    .line 74
    :cond_8
    aget-object v14, v12, v8

    aget-object v15, v12, v15

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, "#"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 75
    iget-object v14, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/4 v15, 0x4

    aget-object v15, v12, v15

    invoke-static {v5, v14, v15}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-static {v7, v14}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v14

    if-eqz v14, :cond_9

    const/16 v22, 0x1

    goto :goto_5

    :cond_9
    const/16 v22, 0x0

    .line 76
    :goto_5
    iget-object v14, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/4 v15, 0x3

    aget-object v15, v12, v15

    invoke-static {v5, v14, v15}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    invoke-static {v7, v14}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v14

    iget-object v15, v4, Lcom/drivedeck/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    const/16 v17, 0x2

    aget-object v12, v12, v17

    invoke-static {v5, v15, v12}, Lcom/drivedeck/rear/CarWidgetButtons;->id(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    invoke-static {v7, v12}, Lcom/drivedeck/rear/CarWidgetButtons;->one(Landroid/view/View;I)Landroid/view/View;

    move-result-object v12

    .line 77
    instance-of v15, v14, Landroid/widget/ImageView;

    if-eqz v15, :cond_a

    move-object/from16 v17, v3

    instance-of v3, v12, Landroid/widget/ImageView;

    if-eqz v3, :cond_b

    if-eq v14, v12, :cond_b

    const/4 v3, 0x1

    goto :goto_6

    :cond_a
    move-object/from16 v17, v3

    :cond_b
    const/4 v3, 0x0

    .line 78
    :goto_6
    if-eqz v15, :cond_c

    goto :goto_7

    :cond_c
    move-object v14, v12

    .line 79
    :goto_7
    if-nez v3, :cond_e

    instance-of v3, v14, Landroid/widget/ImageView;

    if-nez v3, :cond_d

    goto :goto_8

    :cond_d
    move-object v3, v14

    check-cast v3, Landroid/widget/ImageView;

    invoke-static {v3}, Lcom/drivedeck/rear/CarWidgetButtons;->draw(Landroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_9

    :cond_e
    :goto_8
    const/4 v3, 0x0

    .line 80
    :goto_9
    if-eqz v3, :cond_f

    iget-object v12, v0, Lcom/drivedeck/rear/CarWidgetButtons;->seen:Ljava/util/Map;

    invoke-interface {v12, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    .line 81
    :cond_f
    if-eqz v22, :cond_10

    iget-object v3, v0, Lcom/drivedeck/rear/CarWidgetButtons;->seen:Ljava/util/Map;

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    move-object/from16 v20, v3

    goto :goto_b

    .line 82
    :cond_10
    :goto_a
    move-object/from16 v20, v3

    :goto_b
    if-nez v20, :cond_11

    goto :goto_e

    .line 83
    :cond_11
    invoke-static {v7, v1}, Lcom/drivedeck/rear/CarWidgetButtons;->clickable(Landroid/view/View;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_12

    move-object v3, v7

    goto :goto_c

    :cond_12
    invoke-static {v7, v1}, Lcom/drivedeck/rear/CarWidgetButtons;->onlyClickable(Landroid/view/View;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 84
    :goto_c
    if-nez v3, :cond_13

    if-eqz v13, :cond_13

    invoke-virtual {v13}, Landroid/widget/AdapterView;->isEnabled()Z

    move-result v12

    if-eqz v12, :cond_13

    invoke-virtual {v13}, Landroid/widget/AdapterView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v12

    if-eqz v12, :cond_13

    move-object/from16 v3, v17

    .line 85
    :cond_13
    new-instance v12, Lcom/drivedeck/rear/CarWidgetButtons$Button;

    invoke-static {v14, v7}, Lcom/drivedeck/rear/CarWidgetButtons;->name(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;

    move-result-object v19

    if-eqz v6, :cond_14

    const/16 v21, 0x0

    goto :goto_d

    :cond_14
    move-object/from16 v21, v3

    :goto_d
    const/16 v23, 0x0

    move-object/from16 v17, v12

    move-object/from16 v18, v8

    invoke-direct/range {v17 .. v23}, Lcom/drivedeck/rear/CarWidgetButtons$Button;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/view/View;ZLcom/drivedeck/rear/CarWidgetButtons$Button-IA;)V

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    :cond_15
    :goto_e
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    goto/16 :goto_3

    .line 87
    :cond_16
    return-object v2
.end method
