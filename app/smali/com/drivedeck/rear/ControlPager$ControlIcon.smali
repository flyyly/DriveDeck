.class final Lcom/drivedeck/rear/ControlPager$ControlIcon;
.super Landroid/widget/ImageView;
.source "ControlPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/ControlPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ControlIcon"
.end annotation


# instance fields
.field active:Z

.field available:Z

.field iconKey:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field stateChanged:J

.field final synthetic this$0:Lcom/drivedeck/rear/ControlPager;

.field tint:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    .line 182
    invoke-virtual {p1}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 178
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    .line 179
    const-string p1, ""

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    const p1, -0x1f0e15

    iput p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    .line 182
    iput-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    .line 183
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 184
    new-instance p1, Lcom/drivedeck/rear/ControlPager$ControlIcon$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/drivedeck/rear/ControlPager$ControlIcon$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/ControlPager$ControlIcon;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    return-void
.end method

.method private ring(Landroid/graphics/Canvas;FFFFFIIF)V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 206
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p9, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p9, p7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p7, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p7, p8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 207
    move-object p7, p1

    new-instance p1, Landroid/graphics/RectF;

    sub-float p8, p2, p4

    sub-float p9, p3, p4

    add-float/2addr p2, p4

    add-float/2addr p3, p4

    invoke-direct {p1, p8, p9, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p4, 0x0

    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    move p0, p5

    move-object p5, p2

    move p2, p0

    move p3, p6

    move-object p0, p7

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 208
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-drivedeck-rear-ControlPager$ControlIcon(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 185
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$400(Lcom/drivedeck/rear/ControlPager;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$500(Lcom/drivedeck/rear/ControlPager;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$600(Lcom/drivedeck/rear/ControlPager;)Landroid/widget/LinearLayout;

    move-result-object p2

    if-nez p2, :cond_0

    .line 186
    const/4 p2, 0x6

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->performHapticFeedback(I)Z

    .line 187
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    const-string v0, "tap"

    const-string v1, ""

    invoke-static {p2, p1, v0, v1}, Lcom/drivedeck/rear/ControlPager;->access$700(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2, p1}, Lcom/drivedeck/rear/ControlPager;->access$800(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V

    .line 190
    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 30

    .line 210
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {v4}, Lcom/drivedeck/rear/ControlPager;->access$300(Lcom/drivedeck/rear/ControlPager;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/drivedeck/rear/ControlPager$Feedback;

    .line 211
    if-nez v4, :cond_0

    const-wide v5, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    iget-wide v5, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->time:J

    sub-long v5, v2, v5

    :goto_0
    move-wide v10, v5

    .line 212
    if-nez v4, :cond_1

    const-string v5, ""

    goto :goto_1

    :cond_1
    iget-object v5, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->phase:Ljava/lang/String;

    .line 213
    :goto_1
    const-string v6, "pending"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-wide/16 v12, 0x61a8

    cmp-long v6, v10, v12

    if-gez v6, :cond_2

    const/4 v12, 0x1

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    .line 214
    :goto_2
    const-string v6, "tap"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-wide/16 v13, 0x118

    cmp-long v6, v10, v13

    if-gez v6, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    .line 215
    :goto_3
    const-string v6, "success"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "already"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    :cond_4
    const-wide/16 v14, 0x47e

    cmp-long v6, v10, v14

    if-gez v6, :cond_5

    const/4 v14, 0x1

    goto :goto_4

    :cond_5
    const/4 v14, 0x0

    .line 216
    :goto_4
    const-string v6, "submitted"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "busy"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    :cond_6
    const-wide/16 v15, 0x41a

    cmp-long v6, v10, v15

    if-gez v6, :cond_7

    const/4 v15, 0x1

    goto :goto_5

    :cond_7
    const/4 v15, 0x0

    .line 217
    :goto_5
    const-string v6, "failed"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "unavailable"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "authorization"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "not_ready"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    :cond_8
    const-wide/16 v16, 0x44c

    cmp-long v6, v10, v16

    if-gez v6, :cond_9

    const/16 v16, 0x1

    goto :goto_6

    :cond_9
    const/16 v16, 0x0

    .line 218
    :goto_6
    const-string v6, "cancelled"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    const-wide/16 v5, 0x226

    cmp-long v5, v10, v5

    if-gez v5, :cond_a

    const/16 v17, 0x1

    goto :goto_7

    :cond_a
    const/16 v17, 0x0

    .line 219
    :goto_7
    iget-wide v5, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    sub-long v5, v2, v5

    const-wide/16 v18, 0x17c

    cmp-long v5, v5, v18

    if-gez v5, :cond_b

    const/16 v18, 0x1

    goto :goto_8

    :cond_b
    const/16 v18, 0x0

    .line 220
    :goto_8
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v6

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3ec28f5c    # 0.38f

    mul-float/2addr v6, v7

    .line 221
    nop

    .line 222
    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v13, :cond_c

    long-to-float v8, v10

    const/high16 v20, 0x43200000    # 160.0f

    div-float v8, v8, v20

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v20, 0x3df5c28f    # 0.12f

    mul-float v8, v8, v20

    const v20, 0x3f6147ae    # 0.88f

    add-float v8, v8, v20

    goto :goto_9

    :cond_c
    move v8, v7

    .line 223
    :goto_9
    const-wide v20, 0x400921fb54442d18L    # Math.PI

    if-eqz v12, :cond_d

    long-to-double v7, v10

    mul-double v7, v7, v20

    const-wide v23, 0x4081300000000000L    # 550.0

    div-double v7, v7, v23

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    const v8, 0x3d0f5c29    # 0.035f

    mul-float/2addr v7, v8

    const v8, 0x3f70a3d7    # 0.94f

    add-float/2addr v8, v7

    .line 224
    :cond_d
    const-string v7, "\u505c\u6b62"

    move-wide/from16 v23, v2

    const-string v2, "\u4e0a\u9501"

    const-string v3, "\u5173\u95ed"

    if-eqz v14, :cond_11

    .line 225
    long-to-float v8, v10

    const/high16 v25, 0x43d70000    # 430.0f

    div-float v8, v8, v25

    move/from16 v25, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 226
    iget-object v6, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_f

    iget-object v6, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_f

    iget-object v6, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_a

    :cond_e
    const/4 v6, 0x0

    goto :goto_b

    :cond_f
    :goto_a
    const/4 v6, 0x1

    .line 227
    :goto_b
    if-eqz v6, :cond_10

    const v6, -0x41dc28f6    # -0.16f

    goto :goto_c

    :cond_10
    const v6, 0x3e3851ec    # 0.18f

    :goto_c
    move/from16 v26, v12

    move/from16 v27, v13

    float-to-double v12, v8

    mul-double v12, v12, v20

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v8, v12

    mul-float/2addr v6, v8

    const/high16 v22, 0x3f800000    # 1.0f

    add-float v8, v6, v22

    goto :goto_d

    .line 224
    :cond_11
    move/from16 v25, v6

    move/from16 v26, v12

    move/from16 v27, v13

    .line 229
    :goto_d
    if-eqz v18, :cond_12

    iget-wide v12, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    sub-long v12, v23, v12

    long-to-float v6, v12

    const/high16 v12, 0x43960000    # 300.0f

    div-float/2addr v6, v12

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const v12, 0x3e0f5c29    # 0.14f

    mul-float/2addr v6, v12

    const v12, 0x3f5c28f6    # 0.86f

    add-float/2addr v6, v12

    mul-float/2addr v8, v6

    .line 230
    :cond_12
    const/4 v6, 0x0

    if-eqz v16, :cond_13

    const-wide/16 v28, 0x14a

    cmp-long v13, v10, v28

    if-gez v13, :cond_13

    const/high16 v28, 0x40800000    # 4.0f

    long-to-double v12, v10

    mul-double v12, v12, v20

    const-wide v20, 0x404b800000000000L    # 55.0

    div-double v12, v12, v20

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float v12, v12, v28

    long-to-float v13, v10

    const/high16 v20, 0x43a50000    # 330.0f

    div-float v13, v13, v20

    const/high16 v22, 0x3f800000    # 1.0f

    sub-float v13, v22, v13

    mul-float/2addr v12, v13

    goto :goto_e

    :cond_13
    const/high16 v28, 0x40800000    # 4.0f

    move v12, v6

    .line 231
    :goto_e
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v12, v6}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v1, v8, v8, v5, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 232
    iget-object v6, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    const-string v12, "air"

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14

    iget-boolean v6, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    if-eqz v6, :cond_14

    const-wide/16 v20, 0x708

    move/from16 v29, v14

    rem-long v13, v23, v20

    long-to-float v6, v13

    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v8

    invoke-virtual {v1, v6, v5, v9}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_f

    :cond_14
    move/from16 v29, v14

    .line 233
    :goto_f
    invoke-super/range {p0 .. p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 235
    const/high16 v13, 0x43b40000    # 360.0f

    if-eqz v26, :cond_15

    .line 236
    const/16 v8, 0x37

    move v3, v9

    const/high16 v9, 0x40000000    # 2.0f

    move v2, v5

    const/4 v5, 0x0

    const/high16 v6, 0x43b40000    # 360.0f

    const v7, -0x971e3b

    move/from16 v4, v25

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    .line 237
    const-wide/16 v0, 0x3b6

    rem-long/2addr v10, v0

    long-to-float v0, v10

    mul-float/2addr v0, v13

    const v1, 0x446d8000    # 950.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42b40000    # 90.0f

    sub-float v5, v0, v1

    const/16 v8, 0xe1

    const/high16 v9, 0x40400000    # 3.0f

    const/high16 v6, 0x42b80000    # 92.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    goto/16 :goto_16

    .line 238
    :cond_15
    const v14, -0x971e3b

    if-eqz v29, :cond_1a

    .line 239
    long-to-float v0, v10

    const/high16 v1, 0x44750000    # 980.0f

    div-float v1, v0, v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 240
    iget-object v6, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_17

    iget-object v3, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    iget-object v2, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_10

    :cond_16
    const/4 v7, 0x0

    goto :goto_11

    :cond_17
    :goto_10
    const/4 v7, 0x1

    .line 241
    :goto_11
    const v2, 0x3e99999a    # 0.3f

    if-eqz v7, :cond_18

    const v3, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v1

    sub-float/2addr v3, v2

    goto :goto_12

    :cond_18
    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v1

    add-float/2addr v3, v2

    :goto_12
    mul-float v4, v25, v3

    .line 242
    const/high16 v2, 0x435c0000    # 220.0f

    div-float v3, v0, v2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v13

    sub-float v7, v6, v1

    mul-float/2addr v7, v2

    float-to-int v8, v7

    move/from16 v22, v6

    move v6, v3

    move v3, v9

    const/high16 v9, 0x40400000    # 3.0f

    move v2, v5

    const/high16 v5, -0x3d4c0000    # -90.0f

    const v7, -0x971e3b

    move-object/from16 v1, p1

    move v13, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    .line 243
    move-object v6, v0

    const-wide/16 v0, 0x334

    cmp-long v0, v10, v0

    if-gez v0, :cond_19

    .line 244
    const v0, 0x3f3ae148    # 0.73f

    mul-float v0, v0, v25

    add-float v7, v2, v0

    sub-float v2, v3, v0

    .line 245
    iget-object v0, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x444d0000    # 820.0f

    div-float v1, v13, v1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v1, v4, v1

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 246
    iget-object v0, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 247
    const/high16 v0, 0x40a00000    # 5.0f

    sub-float v1, v7, v0

    sub-float v3, v7, v4

    add-float v4, v2, v28

    iget-object v5, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v3

    const/high16 v0, 0x40e00000    # 7.0f

    add-float v3, v7, v0

    const/high16 v0, 0x40c00000    # 6.0f

    sub-float/2addr v2, v0

    iget-object v5, v6, Lcom/drivedeck/rear/ControlPager$ControlIcon;->paint:Landroid/graphics/Paint;

    move v0, v4

    move v4, v2

    move v2, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 249
    :cond_19
    move-object v0, v6

    goto/16 :goto_16

    :cond_1a
    move-object/from16 v6, p0

    move v2, v5

    move v3, v9

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v0, 0x43610000    # 225.0f

    if-eqz v15, :cond_1b

    .line 250
    long-to-float v1, v10

    const v5, 0x44834000    # 1050.0f

    div-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v7, v4, v1

    .line 251
    mul-float/2addr v7, v0

    float-to-int v8, v7

    const v9, 0x40333333    # 2.8f

    const/high16 v5, -0x3d4c0000    # -90.0f

    const/high16 v6, 0x43750000    # 245.0f

    const/16 v7, -0x4495

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v25

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    .line 252
    goto :goto_16

    :cond_1b
    if-eqz v16, :cond_1c

    .line 253
    long-to-float v1, v10

    const v5, 0x44898000    # 1100.0f

    div-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v7, v4, v1

    .line 254
    mul-float/2addr v7, v0

    float-to-int v8, v7

    const/high16 v9, 0x40400000    # 3.0f

    const/high16 v5, -0x3d4c0000    # -90.0f

    const/high16 v6, 0x43b40000    # 360.0f

    const v7, -0x888b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v25

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    .line 255
    goto :goto_16

    :cond_1c
    if-nez v27, :cond_1e

    if-eqz v17, :cond_1d

    goto :goto_13

    :cond_1d
    move-object/from16 v0, p0

    goto :goto_16

    .line 256
    :cond_1e
    :goto_13
    long-to-float v0, v10

    if-eqz v27, :cond_1f

    const/high16 v1, 0x438c0000    # 280.0f

    goto :goto_14

    :cond_1f
    const v1, 0x44098000    # 550.0f

    :goto_14
    div-float/2addr v0, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 257
    const v1, 0x3e6b851f    # 0.23f

    mul-float/2addr v1, v0

    const v5, 0x3f47ae14    # 0.78f

    add-float/2addr v1, v5

    mul-float v6, v25, v1

    if-eqz v27, :cond_20

    goto :goto_15

    :cond_20
    const/16 v14, -0x4495

    :goto_15
    move v7, v14

    const/high16 v1, 0x43160000    # 150.0f

    sub-float v0, v4, v0

    mul-float/2addr v0, v1

    float-to-int v8, v0

    const/high16 v9, 0x40000000    # 2.0f

    const/4 v5, 0x0

    move v4, v6

    const/high16 v6, 0x43b40000    # 360.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->ring(Landroid/graphics/Canvas;FFFFFIIF)V

    .line 259
    :goto_16
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->isShown()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_22

    if-nez v26, :cond_21

    if-nez v27, :cond_21

    if-nez v29, :cond_21

    if-nez v15, :cond_21

    if-nez v16, :cond_21

    if-nez v17, :cond_21

    if-nez v18, :cond_21

    iget-object v1, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    iget-boolean v1, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    if-eqz v1, :cond_22

    :cond_21
    const-wide/16 v1, 0x20

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->postInvalidateDelayed(J)V

    .line 260
    :cond_22
    return-void
.end method

.method updateIcon(Ljava/lang/String;IZZ)V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    if-ne p2, v0, :cond_0

    iget-boolean v0, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    if-eq v0, p3, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 194
    :goto_0
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {v1, p1}, Lcom/drivedeck/rear/ControlPager;->access$000(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 195
    :cond_2
    iget p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    if-ne p1, p2, :cond_3

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getImageTintList()Landroid/content/res/ColorStateList;

    move-result-object p1

    if-nez p1, :cond_4

    :cond_3
    iput p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    iget p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 196
    :cond_4
    iput-boolean p3, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    iput-boolean p4, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->available:Z

    .line 197
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-virtual {p1}, Lcom/drivedeck/rear/ControlPager;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 198
    if-gtz p1, :cond_5

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 199
    :cond_5
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getPaddingLeft()I

    move-result p2

    if-eq p2, p1, :cond_6

    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setPadding(IIII)V

    .line 200
    :cond_6
    if-eqz v0, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    .line 201
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/drivedeck/rear/ControlPager;->access$100()[Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-static {p3}, Lcom/drivedeck/rear/ControlPager;->access$200(Ljava/lang/String;)I

    move-result p3

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    const-string p3, ""

    if-eqz p2, :cond_8

    const-string p2, "\uff0c\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_8
    move-object p2, p3

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->available:Z

    if-eqz p2, :cond_9

    goto :goto_2

    :cond_9
    const-string p3, "\uff0c\u5f53\u524d\u72b6\u6001\u5f85\u540c\u6b65"

    :goto_2
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 202
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->invalidate()V

    .line 203
    return-void
.end method
