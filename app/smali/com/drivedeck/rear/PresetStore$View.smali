.class final Lcom/drivedeck/rear/PresetStore$View;
.super Ljava/lang/Object;
.source "PresetStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/PresetStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "View"
.end annotation


# instance fields
.field final cropH:I

.field final cropW:I

.field final cutH:I

.field final cutY:I

.field final left:F

.field final mode:Ljava/lang/String;

.field final scale:F

.field final top:F


# direct methods
.method constructor <init>(FFFIIIILjava/lang/String;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x0

    if-lez p7, :cond_0

    goto :goto_0

    :cond_0
    move p6, v0

    :goto_0
    iput p6, p0, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    invoke-static {v0, p7}, Ljava/lang/Math;->max(II)I

    move-result p6

    iput p6, p0, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    .line 50
    iput p1, p0, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    iput p2, p0, Lcom/drivedeck/rear/PresetStore$View;->left:F

    iput p3, p0, Lcom/drivedeck/rear/PresetStore$View;->top:F

    .line 51
    iput p4, p0, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    iput p5, p0, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    .line 52
    const-string p1, "static"

    invoke-virtual {p1, p8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const-string p1, "3d"

    :goto_1
    iput-object p1, p0, Lcom/drivedeck/rear/PresetStore$View;->mode:Ljava/lang/String;

    .line 53
    return-void
.end method

.method constructor <init>(FFFIILjava/lang/String;)V
    .locals 9

    .line 46
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/drivedeck/rear/PresetStore$View;-><init>(FFFIIIILjava/lang/String;)V

    .line 47
    return-void
.end method

.method static parse(Lorg/json/JSONObject;)Lcom/drivedeck/rear/PresetStore$View;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 71
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_0
    new-instance v9, Lcom/drivedeck/rear/PresetStore$View;

    const-string v0, "scale"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v1, v0

    const-string v0, "left"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    const-string v0, "top"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    .line 73
    const-string v0, "cropW"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v0, "cropH"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v0, "cutY"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v0, "cutH"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v0, "mode"

    const-string v8, "static"

    invoke-virtual {p0, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/drivedeck/rear/PresetStore$View;-><init>(FFFIIIILjava/lang/String;)V

    .line 74
    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    const v0, 0x3e19999a    # 0.15f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    const/high16 v0, 0x40000000    # 2.0f

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->left:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v0, 0x469c4000    # 20000.0f

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->top:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    const/16 v0, 0xa0

    if-lt p0, v0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    const/16 v1, 0x388

    if-gt p0, v1, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    if-lt p0, v0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    const/16 v0, 0x23c

    if-gt p0, v0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    if-ltz p0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    const/16 v0, 0x296

    if-gt p0, v0, :cond_1

    iget p0, v9, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    iget v0, v9, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    add-int/2addr p0, v0

    const/16 v0, 0x52c

    if-gt p0, v0, :cond_1

    .line 78
    return-object v9

    .line 77
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "\u53d6\u666f\u53c2\u6570\u8d85\u51fa\u8303\u56f4"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method same(Lcom/drivedeck/rear/PresetStore$View;)Z
    .locals 3

    .line 56
    if-eqz p1, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ac49ba6    # 0.0015f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->left:F

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->left:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->top:F

    iget v2, p1, Lcom/drivedeck/rear/PresetStore$View;->top:F

    sub-float/2addr v0, v2

    .line 57
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    iget v1, p1, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/PresetStore$View;->mode:Ljava/lang/String;

    iget-object p1, p1, Lcom/drivedeck/rear/PresetStore$View;->mode:Ljava/lang/String;

    .line 59
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 56
    :goto_0
    return p1
.end method

.method toJson()Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 63
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget v1, p0, Lcom/drivedeck/rear/PresetStore$View;->scale:F

    const v2, 0x461c4000    # 10000.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x40c3880000000000L    # 10000.0

    div-double/2addr v1, v3

    const-string v3, "scale"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, p0, Lcom/drivedeck/rear/PresetStore$View;->left:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    .line 64
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-double v3, v1

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v5

    const-string v1, "left"

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, p0, Lcom/drivedeck/rear/PresetStore$View;->top:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-double v1, v1

    div-double/2addr v1, v5

    const-string v3, "top"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, p0, Lcom/drivedeck/rear/PresetStore$View;->cropW:I

    .line 65
    const-string v2, "cropW"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "cropH"

    iget v2, p0, Lcom/drivedeck/rear/PresetStore$View;->cropH:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "cutY"

    iget v2, p0, Lcom/drivedeck/rear/PresetStore$View;->cutY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "cutH"

    iget v2, p0, Lcom/drivedeck/rear/PresetStore$View;->cutH:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 66
    const-string v1, "vw"

    const/16 v2, 0x260

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "vh"

    const/16 v2, 0x52c

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "vdpi"

    const/16 v2, 0x103

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "mode"

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$View;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 63
    return-object v0
.end method
