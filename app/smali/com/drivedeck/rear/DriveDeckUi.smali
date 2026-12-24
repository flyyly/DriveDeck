.class public final Lcom/drivedeck/rear/DriveDeckUi;
.super Ljava/lang/Object;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;,
        Lcom/drivedeck/rear/DriveDeckUi$PickerPage;,
        Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;,
        Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;,
        Lcom/drivedeck/rear/DriveDeckUi$StageGlow;,
        Lcom/drivedeck/rear/DriveDeckUi$SideScene;
    }
.end annotation


# static fields
.field private static final BG:I = -0xeeeeef

.field private static final BRAND_IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CARD:I = -0xe3e3e4

.field private static final GOLD:I = -0x102e7c

.field private static final LINE:I = -0xcbcbcc

.field private static final MAIN:Landroid/os/Handler;

.field private static final MUTED:I = -0x55565a

.field private static final VW:Ljava/lang/String; = "com.dssomobile.oneApp"

.field private static final VW_PROVIDER:Ljava/lang/String; = "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider."

.field private static final WHITE:I = -0xa0c11

.field private static lastRearRecovery:J

.field private static unyx07Side:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 32

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/DriveDeckUi;->MAIN:Landroid/os/Handler;

    .line 467
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/DriveDeckUi;->BRAND_IDS:Ljava/util/Map;

    .line 469
    const-string v0, "com.lynkco.customer"

    const-string v1, "lynk"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "com.geelygalaxy.customer"

    const-string v1, "galaxy"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "com.geely.consumer"

    const-string v1, "geely"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "com.zeekrlife.mobile"

    const-string v1, "zeekr"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "com.chehejia.oc.m01"

    const-string v1, "lixiang"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "deepal.com.cn.app"

    const-string v1, "deepal"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "com.changan.uni"

    const-string v1, "changan"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "com.gwm.fusion"

    const-string v1, "gwm"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "cn.com.weilaihui3"

    const-string v1, "nio"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "com.nio.alps"

    const-string v1, "onvo"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "com.dahua.leapmotor"

    const-string v1, "leapmotor"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "com.voyah.fassistant"

    const-string v1, "voyah"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "com.byd.aeri.caranywhere"

    const-string v1, "byd"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "com.digitalmall.chery"

    const-string v1, "chery"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "com.avatar.buyer.client"

    const-string v1, "avatr"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "com.xiaopeng.mycarinfo"

    const-string v1, "xpeng"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "com.saicmotor.mg"

    const-string v1, "mg"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "com.mi.car.mobile"

    const-string v1, "xiaomi"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "com.changan.oushangCos1"

    const-string v1, "qiyuan"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "cn.volvo.vcc"

    const-string v1, "volvo"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "com.saicmotor.tocapp"

    const-string v1, "roewe"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "com.nio.fy"

    const-string v1, "firefly"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "com.immotors.lapp"

    const-string v1, "zhiji"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v24

    const-string v0, "com.sunao.qm.qm_android"

    const-string v1, "hongqi"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v25

    const-string v0, "com.chery.icar"

    const-string v1, "icar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v26

    const-string v0, "com.dfmc.dfpv.sapp"

    const-string v1, "yipai"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v27

    const-string v0, "com.bjev.arcfox"

    const-string v1, "arcfox"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v28

    const-string v0, "com.gacne.www"

    const-string v1, "aion"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v29

    const-string v0, "com.jiduauto.app"

    const-string v1, "jiyue"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v30

    const-string v0, "com.dssomobile.oneApp"

    const-string v1, "vwanhui"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v31

    filled-new-array/range {v2 .. v31}, [[Ljava/lang/String;

    move-result-object v0

    .line 475
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x1e

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    sget-object v4, Lcom/drivedeck/rear/DriveDeckUi;->BRAND_IDS:Ljava/util/Map;

    aget-object v5, v3, v1

    const/4 v6, 0x1

    aget-object v3, v3, v6

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 476
    :cond_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 0

    .line 43
    invoke-static {p0, p1, p2, p3, p4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Z)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->alphabetical(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()Ljava/lang/String;
    .locals 1

    .line 43
    invoke-static {}, Lcom/drivedeck/rear/DriveDeckUi;->englishDay()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 183
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 185
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    return-void
.end method

.method public static afterUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V
    .locals 17

    .line 930
    move-object/from16 v0, p0

    const-string v1, "unit"

    const-string v2, "range"

    :try_start_0
    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const-string v5, "charging"

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const-string v6, "updated"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const-string v7, "hint"

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 931
    const/4 v8, 0x0

    if-nez p1, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    move v9, v8

    .line 932
    :goto_0
    const-string v10, "km"

    if-nez p1, :cond_1

    :try_start_1
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V

    if-eqz v11, :cond_2

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_2

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v11, v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    move-object/from16 v11, p1

    .line 933
    :cond_2
    :goto_1
    const-string v1, "energy"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 934
    const-string v12, ""

    if-eqz v11, :cond_5

    :try_start_2
    const-string v13, "readings"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    if-eqz v13, :cond_5

    move v14, v8

    :goto_2
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_5

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-eqz v15, :cond_3

    const-string v8, "battery"

    move/from16 v16, v9

    const-string v9, "icon"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v8, "text"

    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "[0-9]{1,3}(?:\\.[0-9]+)?\\s*[%\uff05]"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_3

    :cond_3
    move/from16 v16, v9

    :cond_4
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v16

    const/4 v8, 0x0

    goto :goto_2

    :cond_5
    move/from16 v16, v9

    .line 935
    move-object v8, v12

    :goto_3
    if-eqz v11, :cond_6

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    const-string v2, "\u2014"

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 936
    :cond_7
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/16 v3, 0x8

    if-nez v2, :cond_9

    const-string v2, "[^0-9.]"

    invoke-virtual {v8, v2, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v4, 0x2710

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageLevel(I)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez v16, :cond_8

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v5}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_a

    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7535\u91cf "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 937
    :cond_9
    if-nez v11, :cond_a

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 938
    :cond_a
    :goto_4
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 939
    const-string v1, "facts"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 941
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 942
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 943
    goto :goto_5

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "rear data"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 944
    :goto_5
    return-void
.end method

.method private static alphabetical(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 434
    const-string v0, "\u957f\u5b89"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changan"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->alphabetical(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 435
    :cond_0
    const-string v0, "\u957f\u57ce"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changcheng"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->alphabetical(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 436
    :cond_1
    const-string v0, "\u4e50\u9053"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "ledao"

    return-object p0

    .line 438
    :cond_2
    :try_start_0
    const-string v0, "Han-Latin; NFD; [:Nonspacing Mark:] Remove; NFC; Lower()"

    invoke-static {v0}, Landroid/icu/text/Transliterator;->getInstance(Ljava/lang/String;)Landroid/icu/text/Transliterator;

    move-result-object v0

    .line 439
    invoke-virtual {v0, p0}, Landroid/icu/text/Transliterator;->transliterate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[^a-z0-9]"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 438
    return-object p0

    .line 440
    :catch_0
    move-exception v0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 3

    .line 1002
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    .line 1003
    array-length p0, p0

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1004
    return-object v0
.end method

.method public static back(Landroid/app/Activity;)Z
    .locals 4

    .line 362
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "homeBody"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 363
    const-string v2, "deck-button-editor"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    return v3

    .line 364
    :cond_0
    const-string v2, "deck-picker"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    .line 365
    if-eqz v2, :cond_1

    iget-boolean v1, v2, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->returnToSettings:Z

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    return v3

    .line 366
    :cond_1
    const-string v2, "deck-settings-page"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 367
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    .line 368
    :catch_0
    move-exception p0

    :cond_2
    nop

    .line 369
    return v0
.end method

.method public static beforeUpdate(Landroid/widget/FrameLayout;Lorg/json/JSONObject;)V
    .locals 1

    .line 925
    :try_start_0
    const-string p1, "panel"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "chargePreview"

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "charging preview"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 926
    :goto_0
    return-void
.end method

.method private static boundWidget(Landroid/app/Activity;Ljava/lang/String;)Landroid/appwidget/AppWidgetProviderInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 534
    const-string v0, "prefs"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 535
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "carWidgetKey"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 536
    const/4 v2, 0x0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 537
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p0

    return-object p0
.end method

.method private static brandBadge(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 6

    .line 479
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 480
    sget-object v1, Lcom/drivedeck/rear/DriveDeckUi;->BRAND_IDS:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 481
    const-string v2, "yipai"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, -0xd8ccc2

    goto :goto_0

    :cond_0
    const v2, -0x110d0e

    :goto_0
    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 482
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 483
    nop

    .line 484
    if-eqz v1, :cond_3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "brand-logos/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 485
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x1

    move v4, v2

    .line 486
    :cond_1
    if-eqz v1, :cond_3

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 484
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 486
    :catch_0
    move-exception v1

    .line 487
    :cond_3
    :goto_2
    if-nez v4, :cond_4

    :try_start_5
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 488
    :cond_4
    :goto_3
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p2

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {p1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    return-object v0
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    .line 144
    const v0, -0xa0c11

    const/4 v1, 0x1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 145
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const v0, -0xe3e3e4

    const v1, -0xcbcbcc

    invoke-static {v0, v1, p0}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    new-instance p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda1;

    invoke-direct {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    return-object p1
.end method

.method public static buttonLabel(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;
    .locals 2

    .line 978
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 979
    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 980
    :cond_2
    const-string v0, ""

    if-nez p0, :cond_3

    move-object p0, v0

    goto :goto_1

    :cond_3
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 981
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 982
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0xc

    if-gt p1, v1, :cond_5

    move-object v0, p0

    :cond_5
    return-object v0
.end method

.method static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 117
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 118
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 177
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    return-object v0
.end method

.method private static detach(Landroid/view/View;)V
    .locals 1

    .line 189
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 190
    :cond_0
    return-void
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 122
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static englishDay()Ljava/lang/String;
    .locals 3

    .line 852
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "EEE"

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static f(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 777
    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 105
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 106
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static forwardControls(Landroid/widget/FrameLayout;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 856
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "deck-controls"

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/ControlPager;

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->isShown()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 857
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 858
    const/4 v3, 0x1

    if-nez v2, :cond_5

    .line 859
    const-string v4, "popup"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "confirmation"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 860
    :cond_1
    const-string v4, "panel"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v4, "pinPad"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v4, "asking"

    new-array v5, v0, [Ljava/lang/Class;

    new-array v6, v0, [Ljava/lang/Object;

    invoke-static {p0, v4, v5, v6}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    .line 861
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float p0, p0, v4

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float p0, p0, v4

    if-gez p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float p0, p0, v4

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getBottom()I

    move-result v4

    int-to-float v4, v4

    cmpg-float p0, p0, v4

    if-gez p0, :cond_3

    move p0, v3

    goto :goto_0

    :cond_3
    move p0, v0

    :goto_0
    iput-boolean p0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    goto :goto_2

    .line 859
    :cond_4
    :goto_1
    return v0

    .line 863
    :cond_5
    :goto_2
    iget-boolean p0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    if-nez p0, :cond_6

    return v0

    .line 864
    :cond_6
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getLeft()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v1}, Lcom/drivedeck/rear/ControlPager;->getTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {p0, p1, v4}, Landroid/view/MotionEvent;->offsetLocation(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1, p0}, Lcom/drivedeck/rear/ControlPager;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 865
    if-eq v2, v3, :cond_7

    const/4 p0, 0x3

    if-ne v2, p0, :cond_8

    :cond_7
    iput-boolean v0, v1, Lcom/drivedeck/rear/ControlPager;->forwarded:Z

    .line 866
    :cond_8
    return v3

    .line 864
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 856
    :cond_9
    :goto_3
    return v0

    .line 867
    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v1, "control touch"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static home(Landroid/app/Activity;)V
    .locals 16

    .line 194
    move-object/from16 v0, p0

    const-string v1, "\u8bbe\u7f6e"

    const-string v2, "deck-vehicle"

    :try_start_0
    const-string v3, "homeBody"

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 195
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_0

    return-void

    .line 196
    :cond_0
    const v4, -0xeeeeef

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v3, v6, v7, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 197
    const-string v6, "homePresetName"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 198
    move-object v7, v6

    .line 199
    :goto_0
    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    if-eq v8, v3, :cond_1

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    instance-of v8, v8, Landroid/view/View;

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    goto :goto_0

    .line 200
    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    if-eq v8, v3, :cond_2

    return-void

    .line 201
    :cond_2
    const-string v8, "backgroundBox"

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout;

    .line 202
    invoke-static {v7}, Lcom/drivedeck/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    invoke-static {v8}, Lcom/drivedeck/rear/DriveDeckUi;->detach(Landroid/view/View;)V

    .line 203
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 204
    invoke-virtual {v7, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v10, -0xcbcbcc

    const v11, -0xe3e3e4

    invoke-static {v11, v10, v2}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v13, -0x1

    invoke-direct {v2, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    check-cast v6, Landroid/widget/TextView;

    const v2, -0xa0c11

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41c80000    # 25.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 207
    const-string v6, "homeState"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, -0x102e7c

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 208
    const-string v6, "homeDetail"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    const/16 v12, 0x8

    invoke-virtual {v6, v12}, Landroid/view/View;->setVisibility(I)V

    .line 209
    const-string v6, "mode3d"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 210
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v14

    instance-of v14, v14, Landroid/view/View;

    if-eqz v14, :cond_3

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6, v12}, Landroid/view/View;->setVisibility(I)V

    .line 211
    :cond_3
    const-string v6, "actionButton"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 212
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41600000    # 14.0f

    invoke-static {v0, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    const/4 v13, 0x0

    invoke-static {v7, v13, v15}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 213
    new-instance v7, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda6;

    invoke-direct {v7, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    const-string v7, "deck-settings-page"

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 223
    invoke-static {v3, v6, v13}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 224
    const/high16 v3, 0x41e00000    # 28.0f

    const/4 v7, 0x1

    invoke-static {v0, v1, v3, v2, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v6, v3, v13}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 226
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->section(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 227
    const-string v12, "Shizuku"

    const/high16 v15, 0x41880000    # 17.0f

    invoke-static {v0, v12, v15, v2, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v3, v2, v13}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 228
    const-string v2, ""

    const v12, -0x55565a

    invoke-static {v0, v2, v14, v12, v13}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const-string v15, "deck-auth-state"

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 229
    const-string v2, "\u6388\u6743 Shizuku"

    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda7;

    invoke-direct {v4, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v2, v4}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 230
    const-string v4, "deck-auth-button"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v3, v2, v10}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 231
    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v6, v3, v2}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 233
    const-string v2, "\u8f66\u8f86\u8fde\u63a5"

    invoke-static {v0, v2, v14, v12, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v6, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 234
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->section(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 235
    const-string v3, "\u5207\u6362\u8f66\u8f86\u5e94\u7528"

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda8;

    invoke-direct {v5, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v3, v5}, Lcom/drivedeck/rear/DriveDeckUi;->settingLink(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v2, v3, v13}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 236
    const-string v3, "\u8fde\u63a5\u8f66\u63a7\u5361\u7247"

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda9;

    invoke-direct {v5, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v3, v5}, Lcom/drivedeck/rear/DriveDeckUi;->settingLink(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    .line 239
    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 236
    invoke-static {v2, v3, v5}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 240
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v6, v2, v5}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 242
    const-string v2, "\u80cc\u5c4f\u8bbe\u7f6e"

    invoke-static {v0, v2, v14, v12, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v6, v2, v5}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 243
    const-string v2, "\u80cc\u5c4f\u6309\u94ae\u8bbe\u7f6e"

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda10;

    invoke-direct {v5, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v2, v5}, Lcom/drivedeck/rear/DriveDeckUi;->settingLink(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v6, v2, v5}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 244
    if-eqz v8, :cond_4

    .line 245
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v5, -0xcbcbcc

    invoke-static {v11, v5, v2}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v6, v8, v2}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 248
    :cond_4
    const-string v2, "homeScroll"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 249
    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 250
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    .line 251
    const v5, -0xeeeeef

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 252
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v6, "deck-navigation"

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 253
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v6, 0x41980000    # 19.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    const v8, -0xcbcbcc

    invoke-static {v11, v8, v6}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 254
    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v5, v6, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 255
    const-string v6, "\u8f66\u51b5"

    invoke-static {v0, v6, v13}, Lcom/drivedeck/rear/DriveDeckUi;->navItem(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x1

    invoke-direct {v8, v13, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    invoke-static {v0, v1, v7}, Lcom/drivedeck/rear/DriveDeckUi;->navItem(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v6, v13, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42840000    # 66.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/16 v7, 0x50

    const/4 v10, -0x1

    invoke-direct {v1, v10, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 258
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v7, v13, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 260
    const/high16 v3, 0x42ac0000    # 86.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshAuthorization(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 262
    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "home layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    :goto_1
    return-void
.end method

.method public static homeData(Landroid/app/Activity;)V
    .locals 8

    .line 966
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->updateHomeStyle(Landroid/app/Activity;)V

    .line 968
    :try_start_0
    const-string v0, "staticView"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 969
    :cond_0
    invoke-static {v0}, Lcom/drivedeck/rear/VwLiveBridge;->data(Landroid/widget/FrameLayout;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 970
    :cond_1
    const-string v1, "carRange"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "carFacts"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "carNote"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 971
    const-string v3, "range"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, " "

    const/4 v6, 0x0

    if-nez v4, :cond_2

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "unit"

    const-string v7, "km"

    invoke-virtual {v0, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 972
    :cond_2
    const-string v1, "readings"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "name"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "text"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 973
    :cond_3
    const-string v0, "\u8f66\u51b5\u5df2\u540c\u6b65"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 974
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "main readings"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 975
    :goto_0
    return-void
.end method

.method static synthetic lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 148
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$home$2(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 214
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuGranted(Landroid/app/Activity;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    return-void

    .line 216
    :cond_0
    :try_start_0
    const-string p1, "prefs"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/SharedPreferences;

    .line 217
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "setupDone"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 218
    const-string p1, "onPrimaryAction"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 219
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "start panel"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    :goto_0
    return-void
.end method

.method static synthetic lambda$home$3(Landroid/app/Activity;)V
    .locals 1

    .line 229
    const-string v0, "setupShizuku"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshAuthorization(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$home$4(Landroid/app/Activity;)V
    .locals 1

    .line 235
    const-string v0, "showPresetPicker"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$home$5(Landroid/app/Activity;)V
    .locals 2

    .line 237
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuGranted(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u8bf7\u5148\u6388\u6743 Shizuku"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 238
    :cond_0
    const-string v0, "pickCarWidget"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method static synthetic lambda$home$6(Landroid/app/Activity;)V
    .locals 0

    .line 243
    invoke-static {p0}, Lcom/drivedeck/rear/ControlPager;->configure(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$navItem$7(Landroid/app/Activity;ZLandroid/view/View;)V
    .locals 0

    .line 282
    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    return-void
.end method

.method static synthetic lambda$rear$12(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 1

    .line 831
    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshPanel(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static synthetic lambda$rear$13(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 843
    const-string p1, "clockHome"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$recoverRear$0(Landroid/app/Activity;)V
    .locals 10

    .line 81
    const-string v0, "DriveDeck"

    const-string v1, "running"

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 83
    :cond_0
    :try_start_0
    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "staging"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "rearHomeRequested"

    .line 84
    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "rear"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 85
    :cond_1
    const-class v2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 86
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    .line 87
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 88
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/Display;->getState()I

    move-result v2

    const/4 v6, 0x2

    if-ne v2, v6, :cond_4

    sget-wide v6, Lcom/drivedeck/rear/DriveDeckUi;->lastRearRecovery:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x3a98

    cmp-long v2, v6, v8

    if-gez v2, :cond_2

    goto :goto_0

    .line 89
    :cond_2
    const-string v2, "com.drivedeck.rear.Shizuku"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 90
    const-string v6, "granted"

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 91
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 92
    new-array v3, v7, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_3

    return-void

    .line 93
    :cond_3
    sput-wide v4, Lcom/drivedeck/rear/DriveDeckUi;->lastRearRecovery:J

    .line 94
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 95
    const-string v1, "start"

    new-array v2, v7, [Ljava/lang/Class;

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {p0, v1, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    const-string p0, "restarting lost rear surface"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    goto :goto_2

    .line 88
    :cond_4
    :goto_0
    return-void

    .line 84
    :cond_5
    :goto_1
    return-void

    .line 97
    :catch_0
    move-exception p0

    const-string v1, "recover rear surface"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :goto_2
    return-void

    .line 81
    :cond_6
    :goto_3
    return-void
.end method

.method static synthetic lambda$showVehiclePicker$10(Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/app/Activity;Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;Landroid/view/View;)V
    .locals 0

    .line 516
    :try_start_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->close()V

    const-string p0, "switchPreset"

    iget-object p3, p2, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Class;

    move-result-object p3

    iget-object p2, p2, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p0, p3, p2}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 517
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string p2, "switch vehicle"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    :goto_0
    return-void
.end method

.method static synthetic lambda$showWidgetPicker$11(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/view/View;)V
    .locals 2

    .line 601
    :try_start_0
    const-string p3, "dropPendingBind"

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p3, v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "bindingCarWidget"

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, p3, v0}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 602
    const-string p3, "bindRearWidget"

    const-class v0, Landroid/appwidget/AppWidgetProviderInfo;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p3, v0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    invoke-virtual {p2}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 604
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string p2, "connect vehicle widget"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 605
    :goto_0
    return-void
.end method

.method static synthetic lambda$vehicleApps$8(Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;)Ljava/lang/String;
    .locals 0

    .line 463
    iget-object p0, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->sort:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$vehicleApps$9(Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;)Ljava/lang/String;
    .locals 0

    .line 463
    iget-object p0, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    return-object p0
.end method

.method private static navItem(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;
    .locals 6

    .line 279
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p2, :cond_0

    const-string v2, "deck-nav-settings"

    goto :goto_0

    :cond_0
    const-string v2, "deck-nav-car"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 280
    new-instance v2, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;

    invoke-direct {v2, p0, p2}, Lcom/drivedeck/rear/DriveDeckUi$NavGlyph;-><init>(Landroid/content/Context;Z)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    const v2, -0x55565a

    const/4 v3, 0x1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, p1, v4, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p1, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0, p2}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static officialSide(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 906
    sget-object v0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "unyx07-side.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "side artwork"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 907
    :cond_1
    :goto_1
    sget-object p0, Lcom/drivedeck/rear/DriveDeckUi;->unyx07Side:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private static openOfficial(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 4

    .line 162
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "castPackage"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 163
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 164
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.drivedeck.rear.OpenLynk"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "app"

    .line 166
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 167
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 168
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    .line 169
    invoke-virtual {v1, v0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 170
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 173
    goto :goto_0

    .line 163
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u8f66\u8f86\u5e94\u7528\u672a\u5b89\u88c5"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    :catch_0
    move-exception p1

    .line 172
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u539f\u8f66 App\uff0c\u8bf7\u5728\u4e3b\u5c4f\u68c0\u67e5\u5b89\u88c5\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 174
    :goto_0
    return-void
.end method

.method private static openPicker(Landroid/app/Activity;Ljava/lang/String;)Lcom/drivedeck/rear/DriveDeckUi$PickerPage;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 400
    const-string v0, "homeBody"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 401
    const-string v1, "deck-vehicle"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    const-string v2, "deck-settings-page"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 402
    const-string v3, "deck-picker"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    .line 403
    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-boolean v5, v3, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->returnToSettings:Z

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    move v5, v4

    .line 404
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 405
    :cond_2
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 406
    const-string v1, "homeScroll"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 407
    invoke-virtual {v1}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 408
    const-string v6, "deck-navigation"

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    .line 409
    const-string v3, "deck-picker-header"

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 410
    :cond_3
    invoke-virtual {v1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42800000    # 64.0f

    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-instance v3, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    invoke-direct {v3, p0, p1, v5}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;-><init>(Landroid/app/Activity;Ljava/lang/String;Z)V

    invoke-static {v0, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 412
    iget-object p1, v3, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->header:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    const/16 v5, 0x30

    const/4 v6, -0x1

    invoke-direct {v0, v6, p0, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    invoke-virtual {v1, v4, v4}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-object v3
.end method

.method public static ownTouch(Landroid/widget/FrameLayout;FF)Z
    .locals 0

    .line 853
    const/4 p0, 0x1

    return p0
.end method

.method public static panelFeedback(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 2

    .line 953
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "staticView"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 954
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, p1}, Lcom/drivedeck/rear/ControlPager;->legacyFeedback(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 955
    :catch_0
    move-exception p0

    return v0
.end method

.method private static position(Landroid/view/View;IIII)V
    .locals 3

    .line 780
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 781
    const/16 v1, 0x33

    if-eqz v0, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v2, p1, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, p2, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v2, p3, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v2, p4, :cond_0

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v0, v1, :cond_0

    return-void

    .line 782
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 783
    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 784
    iput p4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 785
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    return-void
.end method

.method private static profile(Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 529
    const-string v0, "com.drivedeck.rear.CarWidgetProfile"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 530
    const-class v1, Landroid/appwidget/AppWidgetProviderInfo;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "forProvider"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v1, 0x0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static rear(Landroid/widget/FrameLayout;)V
    .locals 19

    .line 815
    move-object/from16 v0, p0

    const-string v1, "deck-weekday"

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    if-lez v2, :cond_7

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    if-gtz v2, :cond_0

    goto/16 :goto_1

    .line 817
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    const-string v3, "panel"

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 818
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    .line 819
    const-string v6, "safeLeft"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    int-to-float v7, v4

    const v8, 0x3e9eb852    # 0.31f

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 820
    const-string v8, "safeRight"

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    const v9, 0x3d0f5c29    # 0.035f

    mul-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 821
    const-string v8, "safeTop"

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    int-to-float v9, v5

    const v10, 0x3d99999a    # 0.075f

    mul-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    sub-int v10, v4, v6

    sub-int/2addr v10, v7

    .line 822
    div-int/lit8 v11, v4, 0x3

    if-ge v10, v11, :cond_1

    return-void

    .line 823
    :cond_1
    const-string v11, "hero"

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    .line 824
    const-string v12, "dock"

    invoke-static {v0, v12}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 825
    const-string v13, "range"

    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    const-string v14, "unit"

    invoke-static {v0, v14}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    const-string v15, "updated"

    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    move/from16 v16, v4

    const-string v4, "charging"

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 826
    move/from16 v17, v5

    const-string v5, "sans-serif-medium"

    move/from16 v18, v7

    const/4 v7, 0x0

    invoke-static {v5, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v5, 0x3dd70a3d    # 0.105f

    mul-float/2addr v5, v9

    invoke-virtual {v13, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v5, -0xa0c11

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 827
    const v13, 0x3d48b439    # 0.049f

    mul-float/2addr v13, v9

    invoke-virtual {v14, v7, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 828
    const v13, 0x3d1ba5e3    # 0.038f

    mul-float/2addr v13, v9

    invoke-virtual {v4, v7, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const v13, -0x57193a

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 829
    const v4, 0x3d1374bc    # 0.036f

    mul-float/2addr v4, v9

    invoke-virtual {v15, v7, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const v4, -0x55565a

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 830
    const-string v4, "facts"

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    const/16 v13, 0x8

    invoke-virtual {v4, v13}, Landroid/view/View;->setVisibility(I)V

    .line 831
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setScaleX(F)V

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setScaleY(F)V

    int-to-float v4, v10

    const/high16 v14, 0x3f400000    # 0.75f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/4 v5, -0x2

    invoke-static {v11, v14, v5, v6, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    new-instance v14, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda3;

    invoke-direct {v14, v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v14, "\u7eed\u822a\u4e0e\u7535\u91cf\uff0c\u70b9\u51fb\u5237\u65b0\u8f66\u51b5"

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 832
    const-string v11, "energy"

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    invoke-virtual {v11}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout$LayoutParams;

    const v14, 0x3ec7ae14    # 0.39f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const v15, 0x3c449ba6    # 0.012f

    mul-float/2addr v15, v9

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    const/4 v5, 0x3

    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v15, v13, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-ne v15, v14, :cond_2

    iget v15, v13, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v15, v5, :cond_3

    :cond_2
    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v5, v13, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const v5, 0x3c03126f    # 0.008f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 833
    :cond_3
    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int v11, v17, v5

    const-string v13, "safeBottom"

    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v13

    const v14, 0x3d3851ec    # 0.045f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    sub-int/2addr v11, v13

    .line 834
    invoke-static {v12, v10, v5, v6, v11}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    const/4 v5, 0x0

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v12, v7, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 835
    const-string v11, "deck-controls"

    invoke-virtual {v0, v11}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/drivedeck/rear/ControlPager;

    .line 836
    if-nez v11, :cond_4

    new-instance v11, Lcom/drivedeck/rear/ControlPager;

    invoke-direct {v11, v0}, Lcom/drivedeck/rear/ControlPager;-><init>(Landroid/widget/FrameLayout;)V

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 837
    :cond_4
    const v13, 0x3e1eb852    # 0.155f

    mul-float/2addr v13, v9

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const v14, 0x3f48f5c3    # 0.785f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 838
    invoke-static {v11, v10, v13, v6, v14}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    invoke-virtual {v11}, Lcom/drivedeck/rear/ControlPager;->update()V

    .line 839
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v6, 0x0

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 840
    const-string v6, "clock"

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const v10, -0xa0c11

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v10, 0x3dac0831    # 0.084f

    mul-float/2addr v10, v9

    invoke-virtual {v6, v7, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v10, 0x35

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v7, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 841
    const v11, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sub-int v11, v16, v18

    sub-int/2addr v11, v4

    const v12, 0x3dd2f1aa    # 0.103f

    mul-float/2addr v12, v9

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v6, v4, v13, v11, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 842
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 843
    const v14, -0x50383f

    if-nez v13, :cond_5

    const-string v13, ""

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v2, v13, v15, v14, v7}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda4;

    invoke-direct {v1, v3}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$1;

    invoke-direct {v1, v13}, Lcom/drivedeck/rear/DriveDeckUi$1;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 844
    :cond_5
    invoke-static {}, Lcom/drivedeck/rear/DriveDeckUi;->englishDay()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v9

    invoke-virtual {v13, v7, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, 0x3d75c28f    # 0.06f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v8, v2

    invoke-static {v13, v4, v1, v11, v8}, Lcom/drivedeck/rear/DriveDeckUi;->position(Landroid/view/View;IIII)V

    .line 845
    const-string v1, "backdrop"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    if-nez v2, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-nez v2, :cond_6

    new-instance v2, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    invoke-direct {v2, v5}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;-><init>(Lcom/drivedeck/rear/DriveDeckUi$1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 846
    :cond_6
    const v1, -0xf8efea

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 847
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V

    .line 848
    const-string v1, "popup"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    const-string v1, "confirmation"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    const-string v1, "receipt"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 849
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "rear layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 850
    :goto_0
    return-void

    .line 815
    :cond_7
    :goto_1
    return-void
.end method

.method public static rearControls(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 960
    :try_start_0
    const-string v0, "dock"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 961
    const-string v0, "deck-controls"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/drivedeck/rear/ControlPager;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/ControlPager;->update()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 962
    :cond_0
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "pages"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 963
    :goto_0
    return-void
.end method

.method public static rearDestroyed(Landroid/app/Activity;Landroid/app/Activity;)V
    .locals 2

    .line 58
    const-string v0, "rear"

    if-nez p1, :cond_0

    return-void

    .line 60
    :cond_0
    :try_start_0
    invoke-static {p1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_1

    return-void

    .line 61
    :cond_1
    const/4 p0, 0x0

    invoke-static {p1, v0, p0}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 62
    const-wide/16 v0, 0x708

    invoke-static {p1, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->recoverRear(Landroid/app/Activity;J)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "disconnect rear surface"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    :goto_0
    return-void
.end method

.method public static rearFeedback(Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .locals 0

    .line 949
    invoke-static {p0, p1}, Lcom/drivedeck/rear/ControlPager;->legacyFeedback(Landroid/widget/FrameLayout;Ljava/lang/String;)Z

    .line 950
    return-void
.end method

.method public static rearPicture(Landroid/widget/FrameLayout;)V
    .locals 10

    .line 911
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_1

    .line 913
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    const-string v2, "safeLeft"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    int-to-float v0, v0

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "safeRight"

    invoke-static {p0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->f(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    const v4, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 914
    const-string v4, "picture"

    invoke-static {p0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const-string v5, "panel"

    invoke-static {p0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 915
    const-string v6, "com.dssomobile.oneApp"

    const-string v7, "castPackage"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v5, v7, v9, v8}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 916
    const-string v6, "backdrop"

    if-eqz v5, :cond_2

    :try_start_1
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/drivedeck/rear/DriveDeckUi;->officialSide(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-nez v0, :cond_1

    new-instance v0, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    invoke-direct {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi$SideScene;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/16 p0, 0x8

    invoke-virtual {v4, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 917
    :cond_2
    invoke-static {p0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v5, v5, Lcom/drivedeck/rear/DriveDeckUi$SideScene;

    if-eqz v5, :cond_3

    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/drivedeck/rear/DriveDeckUi$StageGlow;-><init>(Lcom/drivedeck/rear/DriveDeckUi$1;)V

    invoke-virtual {p0, v5}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 918
    :cond_3
    const p0, 0x3c9374bc    # 0.018f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr v2, p0

    int-to-float p0, v1

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v3, v0

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v4, v2, v1, v3, p0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 919
    new-instance p0, Landroid/graphics/ColorMatrix;

    const/16 v0, 0xf

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-direct {p0, v0}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 920
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 921
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "car layout"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 922
    :goto_0
    return-void

    .line 911
    :cond_4
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x3ea3d70a    # 0.32f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ed70a3d    # 0.42f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3eb33333    # 0.35f
        0x0
        0x0
    .end array-data
.end method

.method public static rearStaged(Landroid/app/Activity;)V
    .locals 2

    .line 66
    const-wide/16 v0, 0x1770

    invoke-static {p0, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->recoverRear(Landroid/app/Activity;J)V

    return-void
.end method

.method public static rearWoke(Landroid/app/Activity;)V
    .locals 2

    .line 70
    :try_start_0
    const-string v0, "rear"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 71
    const-wide/16 v0, 0x708

    invoke-static {p0, v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->recoverRear(Landroid/app/Activity;J)V

    goto :goto_0

    .line 73
    :cond_0
    const-string v0, "staticView"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 74
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->poll(Landroid/widget/FrameLayout;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :cond_1
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "handle rear display wake"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    :goto_1
    return-void
.end method

.method private static recoverRear(Landroid/app/Activity;J)V
    .locals 2

    .line 80
    sget-object v0, Lcom/drivedeck/rear/DriveDeckUi;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 99
    return-void
.end method

.method static refresh(Ljava/lang/Object;)V
    .locals 5

    .line 807
    :try_start_0
    const-string v0, "refreshWidget"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 808
    if-nez v0, :cond_0

    const-string v0, "staticWidget"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    invoke-static {v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v0

    .line 809
    :cond_0
    if-eqz v0, :cond_1

    const-string v2, "readWidgetSoon"

    new-array v3, v1, [Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    :cond_1
    check-cast p0, Landroid/content/Context;

    if-eqz v0, :cond_2

    const-string v0, "\u6b63\u5728\u540c\u6b65\u8f66\u51b5"

    goto :goto_0

    :cond_2
    const-string v0, "\u8bf7\u8fde\u63a5\u5b98\u65b9\u8f66\u63a7\u5361\u7247"

    :goto_0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 811
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "refresh"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 812
    :goto_1
    return-void
.end method

.method private static refreshAuthorization(Landroid/app/Activity;)V
    .locals 7

    .line 311
    :try_start_0
    const-string v0, "homeBody"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 312
    const-string v1, "deck-auth-state"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "deck-auth-button"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 313
    if-eqz v1, :cond_a

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 314
    :cond_0
    const-string v2, "installed"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuFlag(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result v2

    .line 315
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuGranted(Landroid/app/Activity;)Z

    move-result p0

    const-string v3, "alive"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v3, v5, v6}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuFlag(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result v3

    .line 316
    if-eqz p0, :cond_1

    const-string v5, "\u5df2\u6388\u6743"

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const-string v5, "\u672a\u5b89\u88c5"

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    const-string v5, "\u5f85\u6388\u6743"

    goto :goto_0

    :cond_3
    const-string v5, "\u670d\u52a1\u672a\u542f\u52a8"

    :goto_0
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p0, :cond_4

    const v5, -0x102e7c

    goto :goto_1

    :cond_4
    const v5, -0x55565a

    :goto_1
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 317
    if-eqz p0, :cond_5

    const-string v1, "\u5df2\u8fde\u63a5"

    goto :goto_2

    :cond_5
    if-nez v2, :cond_6

    const-string v1, "\u4e0b\u8f7d Shizuku"

    goto :goto_2

    :cond_6
    if-eqz v3, :cond_7

    const-string v1, "\u6388\u6743 Shizuku"

    goto :goto_2

    :cond_7
    const-string v1, "\u6253\u5f00 Shizuku"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    if-nez p0, :cond_8

    const/4 v4, 0x1

    :cond_8
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz p0, :cond_9

    const p0, 0x3f266666    # 0.65f

    goto :goto_3

    :cond_9
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setAlpha(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 319
    goto :goto_5

    .line 313
    :cond_a
    :goto_4
    return-void

    .line 319
    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "authorization status"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 320
    :goto_5
    return-void
.end method

.method private static refreshPanel(Landroid/widget/FrameLayout;)V
    .locals 5

    .line 946
    :try_start_0
    const-string v0, "panel"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.dssomobile.oneApp"

    const-string v2, "castPackage"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v4, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/drivedeck/rear/VwLiveBridge;->refresh(Landroid/widget/FrameLayout;)V

    const-string p0, "staticWidget"

    invoke-static {v0, p0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/appwidget/AppWidgetHostView;

    invoke-static {p0}, Lcom/drivedeck/rear/VwWidgetAdapter;->requestUpdate(Landroid/appwidget/AppWidgetHostView;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "refresh"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static run(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 3

    .line 153
    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    goto :goto_0

    .line 154
    :catch_0
    move-exception v1

    .line 155
    const-string v2, "DriveDeck"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    check-cast p0, Landroid/content/Context;

    const-string p1, "\u8bf7\u68c0\u67e5\u8f66\u63a7\u5e94\u7528\u53ca\u6388\u6743\u72b6\u6001"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 158
    :goto_0
    return-void
.end method

.method private static section(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 4

    .line 266
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 267
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const v2, -0xe3e3e4

    const v3, -0xcbcbcc

    invoke-static {v2, v3, v1}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 268
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 269
    return-object v0
.end method

.method private static selectTab(Landroid/app/Activity;Z)V
    .locals 9

    .line 324
    :try_start_0
    const-string v0, "homeBody"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 325
    const-string v1, "deck-button-editor"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 326
    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 327
    :cond_0
    const-string v1, "deck-picker"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 328
    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 329
    :cond_1
    const-string v1, "deck-vehicle"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    const-string v2, "deck-settings-page"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 330
    if-eqz v1, :cond_b

    if-nez v0, :cond_2

    goto/16 :goto_6

    .line 331
    :cond_2
    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz p1, :cond_3

    move v4, v2

    goto :goto_0

    :cond_3
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_4

    move v2, v3

    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 332
    const-string v0, "homeScroll"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 333
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    const-string v2, "deck-navigation"

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 334
    const-string v4, "deck-picker-header"

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 335
    :cond_5
    if-eqz v2, :cond_a

    .line 336
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 337
    move v1, v3

    :goto_1
    const/4 v4, 0x2

    if-ge v1, v4, :cond_a

    .line 338
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 339
    const/4 v5, 0x1

    if-ne v1, v5, :cond_6

    move v6, v5

    goto :goto_2

    :cond_6
    move v6, v3

    :goto_2
    if-ne p1, v6, :cond_7

    move v6, v5

    goto :goto_3

    :cond_7
    move v6, v3

    :goto_3
    if-eqz v6, :cond_8

    const v7, -0xccd2e0

    goto :goto_4

    :cond_8
    const v7, -0xe3e3e4

    :goto_4
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {p0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v7, v3, v8}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 340
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/view/View;->setSelected(Z)V

    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-eqz v6, :cond_9

    const v5, -0x102e7c

    goto :goto_5

    :cond_9
    const v5, -0x55565a

    :goto_5
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 337
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 343
    :cond_a
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 v1, 0x42ac0000    # 86.0f

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    invoke-virtual {v0, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshAuthorization(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 345
    goto :goto_7

    .line 330
    :cond_b
    :goto_6
    return-void

    .line 345
    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "switch tab"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 346
    :goto_7
    return-void
.end method

.method static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 111
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 112
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 113
    return-void
.end method

.method private static settingLink(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "   \u203a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/DriveDeckUi;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 274
    const/16 p2, 0x13

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 275
    const/high16 p2, 0x42580000    # 54.0f

    invoke-static {p0, p2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    return-object p1
.end method

.method public static setup(Landroid/app/Activity;)V
    .locals 20

    .line 719
    move-object/from16 v0, p0

    const-string v1, "deck-setup-header"

    :try_start_0
    const-string v2, "setupBody"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 720
    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    goto/16 :goto_13

    .line 721
    :cond_0
    const v3, -0xeeeeef

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 722
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 723
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/TextView;

    if-eqz v5, :cond_1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 724
    :cond_1
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 725
    const-string v1, "\u9a6d\u5c4f"

    const/high16 v6, 0x42080000    # 34.0f

    const v7, -0xa0c11

    const/4 v8, 0x1

    invoke-static {v0, v1, v6, v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 726
    const v6, 0x3d8f5c29    # 0.07f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-static {v5, v1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 727
    const-string v1, "\u8fde\u63a5\u8f66\u8f86"

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-static {v0, v1, v6, v7, v8}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v5, v1, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 728
    const-string v1, "\u5b8c\u6210\u6388\u6743\u4e0e\u8f66\u8f86\u8fde\u63a5\uff0c\u5373\u53ef\u5728\u80cc\u5c4f\u67e5\u770b\u8f66\u51b5\u3001\u64cd\u4f5c\u8f66\u8f86\u3002"

    const/high16 v6, 0x41600000    # 14.0f

    const v9, -0x55565a

    invoke-static {v0, v1, v6, v9, v4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 729
    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v1, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v0, v10}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v5, v1, v12}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 730
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v1, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 731
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 732
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 733
    move v13, v8

    :goto_0
    if-ge v13, v1, :cond_1d

    .line 734
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    instance-of v15, v14, Landroid/widget/LinearLayout;

    if-nez v15, :cond_2

    move v8, v6

    move v7, v9

    move v10, v11

    goto/16 :goto_12

    .line 735
    :cond_2
    check-cast v14, Landroid/widget/LinearLayout;

    .line 736
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getAlpha()F

    move-result v15

    const v16, 0x3f333333    # 0.7f

    cmpl-float v15, v15, v16

    if-lez v15, :cond_3

    move v15, v8

    goto :goto_1

    :cond_3
    move v15, v4

    .line 737
    :goto_1
    nop

    .line 738
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v16

    const/high16 v3, 0x41100000    # 9.0f

    const/high16 v9, 0x41500000    # 13.0f

    const v17, -0x102e7c

    if-lez v16, :cond_c

    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    instance-of v10, v10, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_c

    .line 739
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    .line 740
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v18

    const v19, -0xd8d8d9

    if-lez v18, :cond_6

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    instance-of v6, v6, Landroid/widget/TextView;

    if-eqz v6, :cond_6

    .line 741
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    if-eqz v15, :cond_4

    move/from16 v11, v17

    goto :goto_2

    :cond_4
    const v11, -0x55565a

    :goto_2
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v11, 0x11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 742
    if-eqz v15, :cond_5

    const v11, -0xb6c3db

    goto :goto_3

    :cond_5
    move/from16 v11, v19

    :goto_3
    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v11, v4, v9}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42000000    # 32.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    :cond_6
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-le v3, v8, :cond_9

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_9

    .line 745
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 746
    const-string v9, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v6, "\u9009\u62e9\u8f66\u8f86\u54c1\u724c"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 747
    :cond_7
    const-string v9, "\u6295\u5230\u80cc\u5c4f"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "\u542f\u52a8\u80cc\u5c4f"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 748
    :cond_8
    :goto_4
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v9, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 750
    :cond_9
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v6, 0x2

    if-le v3, v6, :cond_c

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_c

    .line 751
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v9, "\u2713"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    .line 752
    if-eqz v6, :cond_a

    move/from16 v9, v17

    goto :goto_5

    :cond_a
    const v9, -0x55565a

    :goto_5
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v10, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v6, :cond_b

    const v19, -0xc4cfe0

    :cond_b
    move/from16 v7, v19

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v7, v4, v8}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    .line 755
    :cond_c
    move v6, v4

    :goto_6
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v6, :cond_d

    move/from16 v6, v17

    goto :goto_7

    :cond_d
    if-eqz v15, :cond_e

    const v6, -0x6b88bf

    goto :goto_7

    :cond_e
    const v6, -0xc7c7c8

    :goto_7
    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v7, v8

    invoke-static {v6, v4, v7}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 756
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v0, v11}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v12, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    if-eqz v15, :cond_f

    const v3, -0xdbdee5

    goto :goto_8

    :cond_f
    const v3, -0xe3e3e4

    :goto_8
    if-eqz v15, :cond_10

    const v6, -0x9dafcd

    goto :goto_9

    :cond_10
    const v6, -0xcbcbcc

    :goto_9
    const/high16 v7, 0x41980000    # 19.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v6, v7}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 758
    const/high16 v3, 0x41880000    # 17.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v14, v6, v7, v8, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 759
    if-eqz v15, :cond_11

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_11
    const v8, 0x3f3851ec    # 0.72f

    :goto_a
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 760
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_12

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    :cond_12
    const/4 v3, 0x1

    :goto_b
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v3, v6, :cond_1b

    .line 762
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 763
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_1a

    check-cast v6, Landroid/widget/TextView;

    .line 764
    invoke-virtual {v6}, Landroid/widget/TextView;->isClickable()Z

    move-result v7

    if-eqz v7, :cond_19

    .line 765
    if-eqz v15, :cond_18

    invoke-virtual {v6}, Landroid/widget/TextView;->isEnabled()Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_10

    .line 766
    :cond_13
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u6682\u4e0d"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_15

    const-string v8, "\u91cd\u65b0\u9009\u62e9"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_15

    const-string v8, "\u624b\u52a8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_14

    goto :goto_c

    :cond_14
    move v7, v4

    goto :goto_d

    :cond_15
    :goto_c
    const/4 v7, 0x1

    .line 767
    :goto_d
    if-eqz v7, :cond_16

    const v8, -0xdadadb

    goto :goto_e

    :cond_16
    move/from16 v8, v17

    :goto_e
    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v9, v10

    invoke-static {v8, v4, v9}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v7, :cond_17

    const v7, -0xa0c11

    goto :goto_f

    :cond_17
    const v7, -0xe8ebf0

    :goto_f
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x42480000    # 50.0f

    invoke-static {v0, v7}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 768
    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_11

    .line 765
    :cond_18
    :goto_10
    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_11

    .line 768
    :cond_19
    const v7, -0x55565a

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v0, v8}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v6, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    goto :goto_11

    .line 763
    :cond_1a
    const/high16 v7, 0x41500000    # 13.0f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    .line 761
    :goto_11
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_b

    .line 771
    :cond_1b
    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v15, :cond_1c

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v6, 0x2

    if-gt v3, v6, :cond_1c

    const-string v3, "\u5b8c\u6210\u4e0a\u4e00\u6b65\u540e\u7ee7\u7eed"

    const v7, -0x55565a

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v3, v9, v7, v4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v14, v3, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_12

    :cond_1c
    const v7, -0x55565a

    .line 733
    :goto_12
    add-int/lit8 v13, v13, 0x1

    move v9, v7

    move v6, v8

    move v11, v10

    const/high16 v3, 0x41b00000    # 22.0f

    const v7, -0xa0c11

    const/4 v8, 0x1

    const/high16 v10, 0x41000000    # 8.0f

    goto/16 :goto_0

    .line 773
    :cond_1d
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v5, v12, v0}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 774
    goto :goto_14

    .line 720
    :cond_1e
    :goto_13
    return-void

    .line 774
    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "setup layout"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 775
    :goto_14
    return-void
.end method

.method private static shape(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 126
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 127
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 128
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 129
    if-eqz p1, :cond_0

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 130
    :cond_0
    return-object v0
.end method

.method private static varargs shizukuFlag(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    const-string v0, "com.drivedeck.rear.Shizuku"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static shizukuGranted(Landroid/app/Activity;)Z
    .locals 3

    .line 304
    const/4 p0, 0x0

    :try_start_0
    const-string v0, "granted"

    new-array v1, p0, [Ljava/lang/Class;

    new-array v2, p0, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuFlag(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception v0

    return p0
.end method

.method private static shortVisibleText(Landroid/view/View;)Ljava/lang/String;
    .locals 4

    .line 986
    const-string v0, ""

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 987
    :cond_0
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 988
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 989
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xc

    if-gt v2, v3, :cond_1

    return-object v1

    .line 991
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 992
    check-cast p0, Landroid/view/ViewGroup;

    .line 993
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 994
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/drivedeck/rear/DriveDeckUi;->shortVisibleText(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 995
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 993
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 998
    :cond_3
    return-object v0

    .line 986
    :cond_4
    :goto_1
    return-object v0
.end method

.method static showButtonEditor(Landroid/app/Activity;)V
    .locals 6

    .line 613
    const-string v0, "deck-button-editor"

    :try_start_0
    const-string v1, "homeBody"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 614
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 615
    :cond_0
    const-string v2, "deck-vehicle"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 616
    const-string v2, "deck-settings-page"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 617
    const-string v2, "homeScroll"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 618
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    const-string v5, "deck-navigation"

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 619
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x0

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    new-instance v3, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;

    invoke-direct {v3, p0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v0}, Lcom/drivedeck/rear/DriveDeckUi$ButtonEditor;->setTag(Ljava/lang/Object;)V

    invoke-static {v1, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v2, v4, v4}, Landroid/widget/ScrollView;->scrollTo(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 621
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "button editor"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 622
    :goto_0
    return-void
.end method

.method public static showPage(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 350
    const-string v0, "home"

    :try_start_0
    const-string v1, "pageName"

    invoke-static {p0, v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 351
    const-string v1, "setupScroll"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 352
    const-string v1, "settingsScroll"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 353
    const-string v1, "advancedScroll"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 354
    const-string v1, "homeScroll"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 355
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->selectTab(Landroid/app/Activity;Z)V

    .line 356
    const-string p1, "updateHome"

    invoke-static {p0, p1}, Lcom/drivedeck/rear/DriveDeckUi;->run(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "DriveDeck"

    const-string v0, "show page"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 358
    :goto_0
    return-void
.end method

.method public static showVehiclePicker(Landroid/app/Activity;)V
    .locals 16

    .line 494
    move-object/from16 v0, p0

    :try_start_0
    const-string v1, "\u9009\u62e9\u5e94\u7528"

    invoke-static {v0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->openPicker(Landroid/app/Activity;Ljava/lang/String;)Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    move-result-object v1

    .line 495
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->vehicleApps(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v2

    .line 496
    const-string v3, ""

    const v4, -0x55565a

    const/high16 v5, 0x41500000    # 13.0f

    const/4 v6, 0x0

    invoke-static {v0, v3, v5, v4, v6}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 498
    move v7, v6

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_b

    .line 499
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 500
    move v9, v6

    :goto_1
    const/4 v10, 0x3

    if-ge v9, v10, :cond_9

    .line 501
    add-int v10, v7, v9

    .line 502
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42ec0000    # 118.0f

    invoke-static {v0, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 503
    if-lez v9, :cond_0

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {v0, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 504
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v12

    if-lt v10, v12, :cond_1

    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v15, v6

    goto/16 :goto_6

    .line 505
    :cond_1
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;

    .line 506
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v12

    const/16 v13, 0x11

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v0, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v14}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v12, v15, v6, v14, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 507
    iget-boolean v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    if-eqz v4, :cond_2

    const v4, -0xccd2e0

    goto :goto_2

    :cond_2
    const v4, -0xe3e3e4

    :goto_2
    iget-boolean v6, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    const v14, -0x102e7c

    if-eqz v6, :cond_3

    move v6, v14

    goto :goto_3

    :cond_3
    const v6, -0xcbcbcc

    :goto_3
    const/high16 v15, 0x41700000    # 15.0f

    invoke-static {v0, v15}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-static {v4, v6, v15}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 508
    iget-object v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    const/16 v6, 0x36

    invoke-static {v0, v4, v6}, Lcom/drivedeck/rear/DriveDeckUi;->brandBadge(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    iget-object v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    const v6, -0xa0c11

    const/4 v15, 0x1

    invoke-static {v0, v4, v5, v6, v15}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 510
    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v12, v4, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 511
    iget-boolean v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    if-eqz v4, :cond_4

    const-string v4, "\u5f53\u524d\u5e94\u7528"

    goto :goto_4

    :cond_4
    iget-boolean v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->installed:Z

    if-eqz v4, :cond_6

    iget-object v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    if-nez v4, :cond_5

    const-string v4, "\u5f85\u9002\u914d"

    goto :goto_4

    :cond_5
    const-string v4, "\u5df2\u5b89\u88c5"

    goto :goto_4

    :cond_6
    const-string v4, "\u672a\u5b89\u88c5"

    :goto_4
    iget-boolean v6, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    if-eqz v6, :cond_7

    goto :goto_5

    :cond_7
    const v14, -0x55565a

    :goto_5
    const/high16 v6, 0x41300000    # 11.0f

    const/4 v15, 0x0

    invoke-static {v0, v4, v6, v14, v15}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 512
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v0, v6}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v12, v4, v6}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 513
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 514
    iget-boolean v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->installed:Z

    if-eqz v4, :cond_8

    iget-object v4, v10, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    if-eqz v4, :cond_8

    .line 515
    new-instance v4, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v0, v10}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/app/Activity;Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 520
    :cond_8
    invoke-virtual {v8, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    :goto_6
    add-int/lit8 v9, v9, 0x1

    move v6, v15

    const v4, -0x55565a

    goto/16 :goto_1

    .line 522
    :cond_9
    move v15, v6

    if-nez v7, :cond_a

    const/4 v4, 0x0

    goto :goto_7

    :cond_a
    const/high16 v4, 0x41200000    # 10.0f

    :goto_7
    invoke-static {v0, v4}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v8, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 498
    add-int/lit8 v7, v7, 0x3

    move v6, v15

    const v4, -0x55565a

    goto/16 :goto_0

    .line 524
    :cond_b
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, "\u6682\u65e0\u8f66\u8f86\u5e94\u7528"

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v1, v3, v0}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 525
    :cond_c
    goto :goto_8

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "vehicle picker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 526
    :goto_8
    return-void
.end method

.method public static showWidgetPicker(Landroid/app/Activity;)V
    .locals 18

    .line 568
    move-object/from16 v0, p0

    const-string v1, " "

    :try_start_0
    const-string v2, "\u5b98\u65b9\u8f66\u51b5\u5c0f\u7ec4\u4ef6"

    invoke-static {v0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->openPicker(Landroid/app/Activity;Ljava/lang/String;)Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    move-result-object v2

    .line 569
    const-string v3, "castPackage"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v0, v3, v5, v6}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 570
    const-string v5, "castAppName"

    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v0, v5, v6, v7}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 571
    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v6

    .line 572
    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->boundWidget(Landroid/app/Activity;Ljava/lang/String;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v7

    .line 573
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 574
    invoke-virtual {v6}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/appwidget/AppWidgetProviderInfo;

    .line 575
    iget-object v11, v9, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v11, :cond_0

    iget-object v11, v9, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-static {v9}, Lcom/drivedeck/rear/DriveDeckUi;->profile(Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_1

    goto :goto_0

    .line 576
    :cond_1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v11

    .line 577
    invoke-virtual {v8, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/appwidget/AppWidgetProviderInfo;

    .line 578
    if-eqz v7, :cond_2

    iget-object v13, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v14, v9, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v13, v14}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    move v13, v10

    goto :goto_1

    :cond_2
    move v13, v4

    .line 579
    :goto_1
    if-eqz v7, :cond_3

    if-eqz v12, :cond_3

    iget-object v14, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v15, v12, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v14, v15}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    move v14, v10

    goto :goto_2

    :cond_3
    move v14, v4

    .line 580
    :goto_2
    if-eqz v12, :cond_6

    if-nez v13, :cond_6

    if-nez v14, :cond_5

    const-string v13, "com.dssomobile.oneApp"

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    iget-object v12, v9, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v12}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v12

    const-string v13, ".mid."

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_3

    :cond_4
    iget v13, v9, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    iget v12, v12, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    if-le v13, v12, :cond_5

    goto :goto_3

    :cond_5
    move v10, v4

    .line 581
    :cond_6
    :goto_3
    if-eqz v10, :cond_7

    invoke-virtual {v8, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    :cond_7
    goto :goto_0

    .line 583
    :cond_8
    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v6

    const v9, -0x55565a

    const/high16 v11, 0x41600000    # 14.0f

    const v12, -0xa0c11

    const/high16 v13, 0x41900000    # 18.0f

    if-eqz v6, :cond_9

    .line 584
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->section(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v0, v5, v13, v12, v10}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v1, v3, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 585
    const-string v3, "\u6682\u65e0\u53ef\u7528\u8f66\u51b5\u5c0f\u7ec4\u4ef6"

    invoke-static {v0, v3, v11, v9, v4}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v1, v3, v0}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 586
    invoke-static {v2, v1, v4}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void

    .line 588
    :cond_9
    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 589
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/appwidget/AppWidgetProviderInfo;

    .line 590
    if-eqz v7, :cond_a

    iget-object v15, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v9, v14, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v15, v9}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    move v9, v10

    goto :goto_5

    :cond_a
    move v9, v4

    .line 591
    :goto_5
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v0, v10}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 592
    invoke-virtual {v15, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v9, :cond_b

    const v10, -0xccd2e0

    goto :goto_6

    :cond_b
    const v10, -0xe3e3e4

    :goto_6
    if-eqz v9, :cond_c

    const v12, -0x102e7c

    goto :goto_7

    :cond_c
    const v17, -0xcbcbcc

    move/from16 v12, v17

    :goto_7
    invoke-static {v0, v13}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v10, v12, v11}, Lcom/drivedeck/rear/DriveDeckUi;->shape(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 593
    const/16 v10, 0x3a

    invoke-static {v0, v3, v10}, Lcom/drivedeck/rear/DriveDeckUi;->brandBadge(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 594
    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v0, v12}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 595
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const/high16 v12, 0x41880000    # 17.0f

    move-object/from16 v16, v3

    const/4 v3, 0x1

    const v4, -0xa0c11

    invoke-static {v0, v13, v12, v4, v3}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const/4 v3, 0x0

    invoke-static {v10, v12, v3}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 596
    const/high16 v12, 0x41500000    # 13.0f

    const v13, -0x55565a

    invoke-static {v0, v5, v12, v13, v3}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v10, v4, v3}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v15, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    if-eqz v9, :cond_d

    const-string v3, "\u5df2\u8fde\u63a5"

    goto :goto_8

    :cond_d
    const-string v3, "\u8fde\u63a5"

    :goto_8
    const v4, -0x102e7c

    const/4 v9, 0x1

    invoke-static {v0, v3, v12, v4, v9}, Lcom/drivedeck/rear/DriveDeckUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 598
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 599
    new-instance v3, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;

    invoke-direct {v3, v0, v14, v2}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;Lcom/drivedeck/rear/DriveDeckUi$PickerPage;)V

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 606
    invoke-virtual {v2}, Lcom/drivedeck/rear/DriveDeckUi$PickerPage;->getChildCount()I

    move-result v3

    if-nez v3, :cond_e

    const/4 v3, 0x0

    goto :goto_9

    :cond_e
    const/high16 v3, 0x41400000    # 12.0f

    :goto_9
    invoke-static {v0, v3}, Lcom/drivedeck/rear/DriveDeckUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v2, v15, v3}, Lcom/drivedeck/rear/DriveDeckUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 607
    move v10, v9

    move v9, v13

    move-object/from16 v3, v16

    const/4 v4, 0x0

    const/high16 v11, 0x41600000    # 14.0f

    const v12, -0xa0c11

    const/high16 v13, 0x41900000    # 18.0f

    goto/16 :goto_4

    .line 608
    :cond_f
    goto :goto_a

    :catch_0
    move-exception v0

    const-string v1, "DriveDeck"

    const-string v2, "widget picker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 609
    :goto_a
    return-void
.end method

.method public static skipVwMakerPreview(Landroid/app/Activity;)Z
    .locals 10

    .line 541
    const-string v0, "homeWidget:"

    const-string v1, "makerHost"

    .line 543
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "castPackage"

    new-array v4, v2, [Ljava/lang/Class;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {p0, v3, v4, v5}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "com.dssomobile.oneApp"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v4, :cond_0

    return v2

    .line 544
    :cond_0
    :try_start_1
    const-string v5, "prefs"

    invoke-static {p0, v5}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/SharedPreferences;

    .line 545
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "carWidget:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 546
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v7

    .line 547
    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/appwidget/AppWidgetHost;

    .line 548
    if-eqz v8, :cond_1

    .line 549
    invoke-virtual {v8}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    const/4 v8, 0x0

    invoke-static {p0, v1, v8}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "makerCard"

    invoke-static {p0, v1, v8}, Lcom/drivedeck/rear/DriveDeckUi;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 552
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 553
    if-lez v1, :cond_4

    if-eq v1, v6, :cond_4

    .line 554
    invoke-virtual {v7, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v6

    .line 555
    if-eqz v6, :cond_3

    iget-object v6, v6, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 556
    new-instance v6, Landroid/appwidget/AppWidgetHost;

    const/16 v7, 0x4359

    invoke-direct {v6, p0, v7}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    .line 557
    invoke-virtual {v6}, Landroid/appwidget/AppWidgetHost;->getAppWidgetIds()[I

    move-result-object v7

    array-length v8, v7

    :goto_0
    if-ge v2, v8, :cond_3

    aget v9, v7, v2

    if-ne v9, v1, :cond_2

    invoke-virtual {v6, v9}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 559
    :cond_3
    :goto_1
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 561
    :cond_4
    const-string v0, "makerBox"

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_5

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 562
    :cond_5
    const/4 p0, 0x1

    return p0

    .line 563
    :catch_0
    move-exception p0

    move v2, v4

    goto :goto_2

    :catch_1
    move-exception p0

    :goto_2
    const-string v0, "DriveDeck"

    const-string v1, "retired VW widget preview"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 134
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 137
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    const-string p0, "sans-serif"

    invoke-static {p0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 139
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 140
    return-object v0
.end method

.method public static updateHomeStyle(Landroid/app/Activity;)V
    .locals 4

    .line 374
    const-string v0, "\u524d\u5f80\u8bbe\u7f6e"

    :try_start_0
    const-string v1, "homeDetail"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 375
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->shizukuGranted(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 376
    const-string v1, "homeState"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "actionButton"

    invoke-static {p0, v2}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 377
    const-string v3, "\u5f85\u8fde\u63a5"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 379
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/DriveDeckUi;->refreshAuthorization(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 380
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "DriveDeck"

    const-string v1, "home style"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 381
    :goto_0
    return-void
.end method

.method private static vehicleApps(Landroid/app/Activity;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 444
    const-string v0, "com.drivedeck.rear.PresetStore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 445
    const-class v1, Landroid/content/Context;

    const-class v2, Landroid/content/SharedPreferences;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "apps"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 446
    const-string v1, "prefs"

    invoke-static {p0, v1}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 447
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "castPackage"

    invoke-static {p0, v4, v2, v3}, Lcom/drivedeck/rear/DriveDeckUi;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 448
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 449
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 450
    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;

    invoke-direct {v5, p0, v4, v2}, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;-><init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v5, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    goto :goto_0

    .line 453
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v4, "drivedeck-presets.json"

    invoke-virtual {v0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 454
    :try_start_0
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 455
    const/16 v5, 0x1000

    new-array v5, v5, [B

    :goto_1
    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    invoke-virtual {v4, v5, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 456
    :cond_1
    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "items"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 457
    nop

    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v1, v5, :cond_2

    .line 458
    new-instance v5, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {v5, p0, v6, v2}, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 459
    iget-object v6, v5, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v6, v5}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 457
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 461
    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 462
    :cond_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 463
    new-instance v0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 464
    return-object p0

    .line 453
    :catchall_0
    move-exception p0

    if-eqz v0, :cond_4

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p0
.end method

.method public static widgetActions([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 6

    .line 1032
    const-string v4, ""

    const-string v5, ""

    const-string v0, "com.dssomobile.oneApp"

    const-string v1, "frame_notify_refresh_mid|rl_notify_refresh_mid|iv_notify_refresh_mid|frame_notify_refresh_big|rl_notify_refresh_big|iv_notify_refresh_big"

    const-string v2, ""

    const-string v3, ""

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetHeight(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    .line 1014
    const-string v0, "com.dssomobile.oneApp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, ".big."

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p2, 0x17c

    goto :goto_0

    :cond_0
    const/16 p2, 0xb4

    :cond_1
    :goto_0
    return p2
.end method

.method public static widgetPhotos([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 4

    .line 1028
    const-string v0, "mid_layout_root|big_layout_root|ll_status_no_login"

    const-string v1, ""

    const-string v2, "com.dssomobile.oneApp"

    const-string v3, "iv_app_vehicle_picture_mid|iv_app_vehicle_picture_big|iv_app_vehicle_picture"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static widgetProfiles([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 19

    .line 1008
    const-string v17, ""

    const-string v18, ""

    const-string v1, "vwanhui"

    const-string v2, "\u5927\u4f17\u5b89\u5fbd"

    const-string v3, "com.dssomobile.oneApp"

    const-string v4, "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.mid.OneAppWidgetMidProvider"

    const-string v5, "mid_layout_root|ll_status_no_login"

    const-string v6, "tv_veh_last_miles_mid"

    const-string v7, "tv_veh_last_miles_unit_mid"

    const-string v8, ""

    const-string v9, "tv_veh_last_charge_mid"

    const-string v10, ""

    const-string v11, ""

    const-string v12, ""

    const-string v13, ""

    const-string v14, "tv_tips_mid|tv_error_mid"

    const-string v15, "tv_update_time_mid"

    const-string v16, ""

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    const-string v17, ""

    const-string v18, ""

    const-string v1, "vwanhui_big"

    const-string v2, "\u5927\u4f17\u5b89\u5fbd"

    const-string v3, "com.dssomobile.oneApp"

    const-string v4, "com.dssomobile.oneapp.app.app.cea_mm_widget.widget.cea_mm.widget_provider.big.OneAppWidgetBigProvider"

    const-string v5, "big_layout_root|ll_status_no_login"

    const-string v6, "tv_veh_last_miles_big"

    const-string v7, "tv_veh_last_miles_unit_big"

    const-string v8, ""

    const-string v9, "tv_veh_last_charge_big"

    const-string v10, ""

    const-string v11, ""

    const-string v12, ""

    const-string v13, ""

    const-string v14, "tv_tips_big|tv_error_big"

    const-string v15, "tv_update_time_big"

    const-string v16, ""

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static widgetSlots([[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 18

    .line 1017
    const/16 v0, 0xc

    new-array v0, v0, [[Ljava/lang/String;

    .line 1018
    const-string v1, "_mid"

    const-string v2, "_big"

    const-string v3, ""

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 1019
    nop

    .line 1020
    const/4 v2, 0x0

    move v4, v2

    :goto_0
    const/4 v5, 0x3

    if-ge v2, v5, :cond_2

    aget-object v5, v1, v2

    const/4 v6, 0x1

    move v7, v6

    :goto_1
    const/4 v8, 0x4

    if-gt v7, v8, :cond_1

    .line 1021
    if-ne v7, v6, :cond_0

    move-object v8, v3

    goto :goto_2

    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1022
    :goto_2
    add-int/lit8 v9, v4, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ll_function"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "bt_update"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "tv_update_loading_spinner"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v16, ""

    const-string v17, "-1"

    const-string v11, "com.dssomobile.oneApp"

    const-string v14, ""

    filled-new-array/range {v11 .. v17}, [Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v4

    .line 1020
    add-int/lit8 v7, v7, 0x1

    move v4, v9

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1024
    :cond_2
    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/drivedeck/rear/DriveDeckUi;->append([[Ljava/lang/String;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
