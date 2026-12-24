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

.field stateChanged:J

.field final synthetic this$0:Lcom/drivedeck/rear/ControlPager;

.field tint:I


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V
    .locals 0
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

    .line 202
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    .line 203
    invoke-virtual {p1}, Lcom/drivedeck/rear/ControlPager;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 200
    const-string p1, ""

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    const p1, -0xc0d11

    iput p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->tint:I

    .line 203
    iput-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    .line 204
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 205
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lcom/drivedeck/rear/ControlPager$ControlIcon$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/drivedeck/rear/ControlPager$ControlIcon$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/ControlPager$ControlIcon;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-drivedeck-rear-ControlPager$ControlIcon(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 206
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$500(Lcom/drivedeck/rear/ControlPager;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$600(Lcom/drivedeck/rear/ControlPager;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2}, Lcom/drivedeck/rear/ControlPager;->access$700(Lcom/drivedeck/rear/ControlPager;)Landroid/widget/LinearLayout;

    move-result-object p2

    if-nez p2, :cond_0

    .line 207
    const/4 p2, 0x6

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->performHapticFeedback(I)Z

    .line 208
    iget-object p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {p2, p1}, Lcom/drivedeck/rear/ControlPager;->access$800(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)V

    .line 210
    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 225
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 226
    iget-object v4, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {v4}, Lcom/drivedeck/rear/ControlPager;->access$400(Lcom/drivedeck/rear/ControlPager;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/drivedeck/rear/ControlPager$Feedback;

    .line 227
    if-nez v4, :cond_0

    const-wide v5, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    iget-wide v5, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->time:J

    sub-long v5, v2, v5

    .line 228
    :goto_0
    if-nez v4, :cond_1

    const-string v4, ""

    goto :goto_1

    :cond_1
    iget-object v4, v4, Lcom/drivedeck/rear/ControlPager$Feedback;->phase:Ljava/lang/String;

    .line 229
    :goto_1
    const-string v7, "pending"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 230
    const-string v8, "success"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-wide/16 v9, 0xe6

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-nez v8, :cond_2

    const-string v8, "already"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    :cond_2
    cmp-long v8, v5, v9

    if-gez v8, :cond_3

    move v8, v11

    goto :goto_2

    :cond_3
    move v8, v12

    .line 231
    :goto_2
    const-string v13, "failed"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    const-string v13, "unavailable"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    .line 232
    const-string v13, "authorization"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    const-string v13, "not_ready"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_4
    const-wide/16 v13, 0x122

    cmp-long v4, v5, v13

    if-gez v4, :cond_5

    move v4, v11

    goto :goto_3

    :cond_5
    move v4, v12

    .line 233
    :goto_3
    iget-wide v13, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    sub-long v13, v2, v13

    cmp-long v9, v13, v9

    if-gez v9, :cond_6

    goto :goto_4

    :cond_6
    move v11, v12

    .line 234
    :goto_4
    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v7, :cond_7

    const v7, 0x3f6b851f    # 0.92f

    goto :goto_5

    :cond_7
    move v7, v9

    .line 235
    :goto_5
    const-wide v12, 0x400921fb54442d18L    # Math.PI

    const v10, 0x3dcccccd    # 0.1f

    if-eqz v8, :cond_8

    long-to-double v14, v5

    mul-double/2addr v14, v12

    const-wide v16, 0x406cc00000000000L    # 230.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v14, v10

    add-float/2addr v7, v14

    .line 236
    :cond_8
    if-eqz v11, :cond_9

    iget-wide v14, v0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    sub-long/2addr v2, v14

    long-to-float v2, v2

    const/high16 v3, 0x43660000    # 230.0f

    div-float/2addr v2, v3

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v10

    const v3, 0x3f666666    # 0.9f

    add-float/2addr v2, v3

    mul-float/2addr v7, v2

    .line 237
    :cond_9
    const/4 v2, 0x0

    if-eqz v4, :cond_a

    long-to-double v14, v5

    mul-double/2addr v14, v12

    const-wide v12, 0x404b800000000000L    # 55.0

    div-double/2addr v14, v12

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v3, v12

    const/high16 v10, 0x40800000    # 4.0f

    mul-float/2addr v3, v10

    long-to-float v5, v5

    const/high16 v6, 0x43910000    # 290.0f

    div-float/2addr v5, v6

    sub-float/2addr v9, v5

    mul-float/2addr v3, v9

    goto :goto_6

    :cond_a
    move v3, v2

    .line 238
    :goto_6
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 239
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 240
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-virtual {v1, v7, v7, v2, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 241
    invoke-super/range {p0 .. p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 242
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 243
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->isShown()Z

    move-result v1

    if-eqz v1, :cond_c

    if-nez v8, :cond_b

    if-nez v4, :cond_b

    if-eqz v11, :cond_c

    :cond_b
    invoke-virtual {v0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->postInvalidateOnAnimation()V

    .line 244
    :cond_c
    return-void
.end method

.method updateIcon(Ljava/lang/String;IZZ)V
    .locals 2

    .line 213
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

    .line 214
    :goto_0
    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->iconKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-static {v1, p1}, Lcom/drivedeck/rear/ControlPager;->access$100(Lcom/drivedeck/rear/ControlPager;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 215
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

    .line 216
    :cond_4
    iput-boolean p3, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    iput-boolean p4, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->available:Z

    .line 217
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->this$0:Lcom/drivedeck/rear/ControlPager;

    invoke-virtual {p1}, Lcom/drivedeck/rear/ControlPager;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 218
    if-gtz p1, :cond_5

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 219
    :cond_5
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->getPaddingLeft()I

    move-result p2

    if-eq p2, p1, :cond_6

    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setPadding(IIII)V

    .line 220
    :cond_6
    if-eqz v0, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->stateChanged:J

    .line 221
    :cond_7
    iget-object p1, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_3

    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/drivedeck/rear/ControlPager;->access$200()[Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->key:Ljava/lang/String;

    invoke-static {p3}, Lcom/drivedeck/rear/ControlPager;->access$300(Ljava/lang/String;)I

    move-result p3

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->active:Z

    const-string p3, ""

    if-eqz p2, :cond_9

    const-string p2, "\uff0c\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_9
    move-object p2, p3

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p2, p0, Lcom/drivedeck/rear/ControlPager$ControlIcon;->available:Z

    if-eqz p2, :cond_a

    goto :goto_2

    :cond_a
    const-string p3, "\uff0c\u5f53\u524d\u72b6\u6001\u5f85\u540c\u6b65"

    :goto_2
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 222
    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager$ControlIcon;->invalidate()V

    .line 223
    return-void
.end method
