.class final Lcom/drivedeck/rear/CarWidgetPhotoData;
.super Ljava/lang/Object;
.source "CarWidgetPhotoData.java"


# static fields
.field static final ROWS:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 4
    const-string v0, "com.lynkco.customer"

    const-string v1, "car_img"

    const-string v2, ""

    filled-new-array {v0, v1, v2, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "wg_middle_init"

    const-string v1, "wg_view_mileage"

    const-string v4, "com.geelygalaxy.customer"

    filled-new-array {v4, v2, v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "wg_middle_unbound|wg_middle_unable"

    const-string v1, "wg_middle_layout_mileage"

    const-string v5, "com.geely.consumer"

    filled-new-array {v5, v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "fl_visitor"

    const-string v1, "rl_car_owner"

    const-string v6, "com.zeekrlife.mobile"

    const-string v7, "iv_vehicle_image"

    filled-new-array {v6, v7, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "ivWidgetBigCar"

    const-string v1, "tvWidgetBigFail|ll_a"

    const-string v7, "com.dahua.leapmotor"

    filled-new-array {v7, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "com.saicmotor.mg"

    const-string v1, "middle_widget_image_placeholder"

    const-string v8, "middle_widget_no_image_placeholder|ll_middle_widget_vehicle_g25|middle_widget_nologin_layout"

    filled-new-array {v0, v1, v8, v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v9, "com.saicmotor.tocapp"

    filled-new-array {v9, v1, v8, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v1, "rl_start_container"

    const-string v8, "com.immotors.lapp"

    const-string v10, "iv_car"

    filled-new-array {v8, v10, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v8, "iv_car_4_2|iv_car"

    const-string v11, "iv_visitor"

    const-string v12, "com.sunao.qm.qm_android"

    filled-new-array {v12, v8, v11, v2}, [Ljava/lang/String;

    move-result-object v11

    const-string v8, "com.chery.icar"

    const-string v12, "ll_nocar"

    filled-new-array {v8, v10, v12, v2}, [Ljava/lang/String;

    move-result-object v12

    const-string v8, "pic"

    const-string v13, "llMiddleDefault"

    const-string v14, "com.dfmc.dfpv.sapp"

    filled-new-array {v14, v8, v13, v2}, [Ljava/lang/String;

    move-result-object v13

    const-string v8, "iv_car_cover"

    const-string v14, "rl_initial"

    const-string v15, "com.bjev.arcfox"

    filled-new-array {v15, v8, v14, v2}, [Ljava/lang/String;

    move-result-object v14

    const-string v8, "com.gacne.www"

    const-string v15, "tv_start_hyper"

    filled-new-array {v8, v10, v15, v2}, [Ljava/lang/String;

    move-result-object v15

    move-object v8, v0

    move-object v10, v1

    filled-new-array/range {v3 .. v15}, [[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/rear/DriveDeckUi;->widgetPhotos([[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/CarWidgetPhotoData;->ROWS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
