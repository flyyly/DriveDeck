.class final Lcom/drivedeck/rear/Dots$Text;
.super Landroid/view/View;
.source "Dots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Dots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Text"
.end annotation


# instance fields
.field private cell:F

.field private color:I

.field private ghost:Z

.field private final gp:Landroid/graphics/Paint;

.field private final p:Landroid/graphics/Paint;

.field private red:Ljava/lang/String;

.field private text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .locals 2

    .line 136
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 128
    const-string v0, ""

    iput-object v0, p0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    .line 129
    iput-object v0, p0, Lcom/drivedeck/rear/Dots$Text;->red:Ljava/lang/String;

    .line 130
    const v0, -0x121217

    iput v0, p0, Lcom/drivedeck/rear/Dots$Text;->color:I

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/Dots$Text;->ghost:Z

    .line 133
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/drivedeck/rear/Dots$Text;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/drivedeck/rear/Dots$Text;->gp:Landroid/graphics/Paint;

    .line 137
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    .line 138
    return-void
.end method

.method private width(Ljava/lang/String;)I
    .locals 6

    .line 150
    nop

    .line 151
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 152
    invoke-static {}, Lcom/drivedeck/rear/Dots;->-$$Nest$sfgetFONT()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 153
    if-nez v3, :cond_0

    const/4 v3, 0x3

    goto :goto_1

    :cond_0
    aget-object v3, v3, v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ge v1, v4, :cond_1

    goto :goto_2

    :cond_1
    move v5, v0

    :goto_2
    add-int/2addr v3, v5

    add-int/2addr v2, v3

    .line 151
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 155
    :cond_2
    return v2
.end method


# virtual methods
.method color(I)Lcom/drivedeck/rear/Dots$Text;
    .locals 0

    .line 145
    iput p1, p0, Lcom/drivedeck/rear/Dots$Text;->color:I

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Text;->invalidate()V

    return-object p0
.end method

.method ghost(Z)Lcom/drivedeck/rear/Dots$Text;
    .locals 0

    .line 147
    iput-boolean p1, p0, Lcom/drivedeck/rear/Dots$Text;->ghost:Z

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Text;->invalidate()V

    return-object p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 163
    move-object/from16 v0, p0

    iget v1, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    iget v2, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 164
    nop

    .line 165
    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v3, 0x2

    if-ge v10, v3, :cond_b

    .line 166
    nop

    .line 167
    move v12, v2

    move v11, v9

    :goto_1
    iget-object v3, v0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v11, v3, :cond_a

    .line 168
    iget-object v3, v0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 169
    invoke-static {}, Lcom/drivedeck/rear/Dots;->-$$Nest$sfgetFONT()Ljava/util/Map;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    check-cast v13, [Ljava/lang/String;

    .line 170
    if-nez v13, :cond_0

    const/high16 v3, 0x40800000    # 4.0f

    iget v4, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v4, v3

    add-float/2addr v12, v4

    goto/16 :goto_9

    .line 171
    :cond_0
    iget-object v4, v0, Lcom/drivedeck/rear/Dots$Text;->red:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v14, 0x1

    if-ltz v3, :cond_1

    move v15, v14

    goto :goto_2

    :cond_1
    move v15, v9

    .line 172
    :goto_2
    move v8, v9

    :goto_3
    const/4 v3, 0x7

    if-ge v8, v3, :cond_9

    .line 173
    move v7, v9

    :goto_4
    aget-object v3, v13, v8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v7, v3, :cond_8

    .line 174
    aget-object v3, v13, v8

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    if-ne v3, v4, :cond_2

    move v3, v14

    goto :goto_5

    :cond_2
    move v3, v9

    .line 175
    :goto_5
    int-to-float v4, v7

    iget v5, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v12

    int-to-float v5, v8

    iget v6, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v5, v6

    add-float/2addr v5, v2

    .line 176
    if-nez v10, :cond_4

    if-eqz v3, :cond_3

    if-eqz v15, :cond_3

    iget-object v3, v0, Lcom/drivedeck/rear/Dots$Text;->gp:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-static {v6, v4, v5, v1, v3}, Lcom/drivedeck/rear/Dots;->glow(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    :goto_6
    move/from16 v18, v7

    move/from16 v16, v8

    goto :goto_8

    :cond_3
    move-object/from16 v6, p1

    goto :goto_6

    .line 177
    :cond_4
    move-object/from16 v6, p1

    if-eqz v3, :cond_6

    if-eqz v15, :cond_5

    const v3, -0x1fcfd5

    goto :goto_7

    :cond_5
    iget v3, v0, Lcom/drivedeck/rear/Dots$Text;->color:I

    :goto_7
    move/from16 v16, v3

    iget-object v3, v0, Lcom/drivedeck/rear/Dots$Text;->p:Landroid/graphics/Paint;

    move-object/from16 v17, v3

    move-object/from16 v3, p1

    move v6, v1

    move/from16 v18, v7

    move/from16 v7, v16

    move/from16 v16, v8

    move-object/from16 v8, v17

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    goto :goto_8

    .line 178
    :cond_6
    move/from16 v18, v7

    move/from16 v16, v8

    iget-boolean v3, v0, Lcom/drivedeck/rear/Dots$Text;->ghost:Z

    if-eqz v3, :cond_7

    const v7, 0xdffffff

    iget-object v8, v0, Lcom/drivedeck/rear/Dots$Text;->p:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    move v6, v1

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    .line 173
    :cond_7
    :goto_8
    add-int/lit8 v7, v18, 0x1

    move/from16 v8, v16

    goto :goto_4

    .line 172
    :cond_8
    move/from16 v16, v8

    add-int/lit8 v8, v16, 0x1

    goto :goto_3

    .line 180
    :cond_9
    aget-object v3, v13, v9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v14

    int-to-float v3, v3

    iget v4, v0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v3, v4

    add-float/2addr v12, v3

    .line 167
    :goto_9
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 182
    :cond_a
    nop

    .line 165
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 184
    :cond_b
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/Dots$Text;->width(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0, p1}, Lcom/drivedeck/rear/Dots$Text;->resolveSize(II)I

    move-result p1

    const/high16 v0, 0x40e00000    # 7.0f

    iget v1, p0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    mul-float/2addr v1, v0

    iget v0, p0, Lcom/drivedeck/rear/Dots$Text;->cell:F

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0, p2}, Lcom/drivedeck/rear/Dots$Text;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/drivedeck/rear/Dots$Text;->setMeasuredDimension(II)V

    .line 160
    return-void
.end method

.method red(Ljava/lang/String;)Lcom/drivedeck/rear/Dots$Text;
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/drivedeck/rear/Dots$Text;->red:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Text;->invalidate()V

    return-object p0
.end method

.method text(Ljava/lang/String;)Lcom/drivedeck/rear/Dots$Text;
    .locals 1

    .line 141
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 142
    :goto_0
    iget-object v0, p0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/drivedeck/rear/Dots$Text;->text:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Dots$Text;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Text;->requestLayout()V

    invoke-virtual {p0}, Lcom/drivedeck/rear/Dots$Text;->invalidate()V

    .line 143
    :cond_1
    return-object p0
.end method
