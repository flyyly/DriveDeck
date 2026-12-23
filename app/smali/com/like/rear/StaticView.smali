.class final Lcom/like/rear/StaticView;
.super Landroid/widget/FrameLayout;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/like/rear/StaticView$Ctl;
    }
.end annotation


# static fields
.field private static final ANSWER_MS:J = 0xfa0L

.field private static final APPROVAL_MS:J = 0x2710L

.field private static final BACKGROUND_HOLD_MS:J = 0x258L

.field private static final BOX:[F

.field private static final CONFIRM_TIMEOUT_MS:J = 0x1f40L

.field private static final FACTS:I = 0x6

.field private static final FACTS_A_LINE:I = 0x3

.field private static final HOLD_MS:J = 0x28aL


# instance fields
.field private allControls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/like/rear/CarWidgetButtons$Button;",
            ">;"
        }
    .end annotation
.end field

.field private answeredAt:J

.field private answeredTitle:Ljava/lang/String;

.field private approvedAt:J

.field private approvedPkg:Ljava/lang/String;

.field private armedControl:Lcom/like/rear/StaticView$Ctl;

.field private final backdrop:Landroid/widget/ImageView;

.field private backgroundDownX:F

.field private backgroundDownY:F

.field private final backgroundPicker:Lcom/like/rear/BackgroundPicker;

.field private backgroundPress:Z

.field private backgroundSelecting:Z

.field private backlit:Landroid/graphics/Bitmap;

.field private bottomTouchOnDock:Z

.field private bottomTouchOnPin:Z

.field private charge:Lcom/like/rear/CarWidgetCharge;

.field private chargeApp:Ljava/lang/String;

.field private chargeReadings:Lorg/json/JSONArray;

.field private final charging:Landroid/widget/TextView;

.field private final clock:Landroid/widget/TextView;

.field private final confirmation:Landroid/widget/FrameLayout;

.field private final confirmationActions:Landroid/widget/LinearLayout;

.field private final confirmationCancel:Landroid/widget/TextView;

.field private final confirmationCard:Landroid/widget/LinearLayout;

.field private final confirmationOk:Landroid/widget/TextView;

.field private final confirmationText:Landroid/widget/TextView;

.field private cutoutBottom:I

.field private cutoutLeft:I

.field private cutoutRight:I

.field private cutoutTop:I

.field private final dock:Landroid/widget/LinearLayout;

.field private dockPage:I

.field private final energy:Landroid/widget/ImageView;

.field private final enterBackgroundMode:Ljava/lang/Runnable;

.field private final expireControl:Ljava/lang/Runnable;

.field private final facts:Landroid/widget/LinearLayout;

.field private gestureLayer:Lcom/like/rear/GestureEdgeLayer;

.field private gestureLayerStarting:Z

.field private green:Z

.field private final hero:Landroid/widget/LinearLayout;

.field private final hideReceipt:Ljava/lang/Runnable;

.field private final hint:Landroid/widget/TextView;

.field private lastNote:Ljava/lang/String;

.field private officialBacklit:Landroid/graphics/Bitmap;

.field private officialPicture:Landroid/graphics/Bitmap;

.field private officialProfile:Landroid/graphics/Bitmap;

.field private final panel:Lcom/like/rear/Panel;

.field private picked:Z

.field private final picture:Landroid/widget/ImageView;

.field private final popup:Landroid/widget/LinearLayout;

.field private final popupButtons:Landroid/widget/LinearLayout;

.field private final popupText:Landroid/widget/TextView;

.field private problem:Ljava/lang/String;

.field private profile:Landroid/graphics/Bitmap;

.field private final range:Landroid/widget/TextView;

.field private final receipt:Landroid/widget/TextView;

.field private final rem:F

.field private safeBottom:I

.field private safeLeft:I

.field private safeRight:I

.field private safeTop:I

.field private shown:Lcom/like/rear/SideBackground;

.field private shownFacts:Ljava/lang/String;

.field private shownPrompt:Ljava/lang/String;

.field private final unit:Landroid/widget/TextView;

.field private final updated:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-vkNZ-zzdL4R_BHpOaQRtR3cmdM(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->startGestureLayer()V

    return-void
.end method

.method public static synthetic $r8$lambda$2xf3qGXmTTdeJO68soNQ7dqI7kQ(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->layoutChrome()V

    return-void
.end method

.method public static synthetic $r8$lambda$A5pJ3YrD-U12do245eizZ-87Fic(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->confirmArmedControl()V

    return-void
.end method

.method public static synthetic $r8$lambda$HW6lwZ8lGlqFxLB7XQkgk7vV_dw(Lcom/like/rear/StaticView;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->dispatchBottomTouch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LfsHQi6Ez5cjH3Q9rF0yVaTp06w(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method public static synthetic $r8$lambda$n_DVPS3x-Kj3WoP_jJSRwEKFeD8(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->hideReceiptNow()V

    return-void
.end method

.method public static synthetic $r8$lambda$v26oDf2k8dzQAmxIBSD9-F-c9t0(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->enterBackgroundMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetallControls(Lcom/like/rear/StaticView;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetarmedControl(Lcom/like/rear/StaticView;)Lcom/like/rear/StaticView$Ctl;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdockPage(Lcom/like/rear/StaticView;)I
    .locals 0

    iget p0, p0, Lcom/like/rear/StaticView;->dockPage:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/like/rear/StaticView;)Lcom/like/rear/Panel;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrem(Lcom/like/rear/StaticView;)F
    .locals 0

    iget p0, p0, Lcom/like/rear/StaticView;->rem:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputdockPage(Lcom/like/rear/StaticView;I)V
    .locals 0

    iput p1, p0, Lcom/like/rear/StaticView;->dockPage:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildDock(Lcom/like/rear/StaticView;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->buildDock(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelControlConfirmation(Lcom/like/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawDockPage(Lcom/like/rear/StaticView;III)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/like/rear/StaticView;->drawDockPage(III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpageCount(Lcom/like/rear/StaticView;)I
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/StaticView;->pageCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpress(Lcom/like/rear/StaticView;Lcom/like/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->press(Lcom/like/rear/StaticView$Ctl;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowControlConfirmation(Lcom/like/rear/StaticView;Lcom/like/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->showControlConfirmation(Lcom/like/rear/StaticView$Ctl;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 658
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/like/rear/StaticView;->BOX:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3ecccccd    # 0.4f
        0x3f5eb852    # 0.87f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/like/rear/Panel;)V
    .locals 19

    .line 69
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 62
    new-instance v3, Lcom/like/rear/StaticView$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda7;-><init>(Lcom/like/rear/StaticView;)V

    iput-object v3, v0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    .line 64
    const-string v3, ""

    iput-object v3, v0, Lcom/like/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 548
    new-instance v4, Lcom/like/rear/CarWidgetCharge;

    invoke-direct {v4}, Lcom/like/rear/CarWidgetCharge;-><init>()V

    iput-object v4, v0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    .line 549
    iput-object v3, v0, Lcom/like/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 555
    iput-object v3, v0, Lcom/like/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 796
    const-string v4, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\u2026"

    iput-object v4, v0, Lcom/like/rear/StaticView;->problem:Ljava/lang/String;

    .line 815
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    .line 891
    new-instance v4, Lcom/like/rear/StaticView$$ExternalSyntheticLambda11;

    invoke-direct {v4, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda11;-><init>(Lcom/like/rear/StaticView;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    .line 901
    new-instance v4, Lcom/like/rear/StaticView$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda12;-><init>(Lcom/like/rear/StaticView;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    .line 70
    iput-object v2, v0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    .line 71
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    iput v4, v0, Lcom/like/rear/StaticView;->rem:F

    .line 72
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/like/rear/StaticView;->setClickable(Z)V

    .line 73
    const/high16 v5, -0x1000000

    invoke-virtual {v0, v5}, Lcom/like/rear/StaticView;->setBackgroundColor(I)V

    .line 74
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    .line 75
    iget-object v6, v0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 76
    iget-object v6, v0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    .line 78
    iget-object v6, v0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 79
    iget-object v6, v0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Lcom/like/rear/StaticView$$ExternalSyntheticLambda13;

    invoke-direct {v7, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda13;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 82
    iget-object v6, v0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v10, -0x74000000

    const/4 v11, 0x0

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v7, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 86
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v7, v8, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 88
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x48000000

    filled-new-array {v11, v12}, [I

    move-result-object v12

    invoke-direct {v9, v10, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 89
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x50

    invoke-direct {v9, v8, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v7, v9}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v9, Lcom/like/rear/StaticView$$ExternalSyntheticLambda14;

    invoke-direct {v9, v0, v6, v7}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda14;-><init>(Lcom/like/rear/StaticView;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v9}, Lcom/like/rear/StaticView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 99
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    .line 100
    iget-object v6, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 101
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    const-string v7, "--"

    const v9, 0x4039999a    # 2.9f

    invoke-direct {v0, v1, v7, v9}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    .line 104
    iget-object v7, v0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v12, 0x1f4

    invoke-static {v9, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 105
    iget-object v7, v0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 106
    iget-object v7, v0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    const v9, -0x435c28f6    # -0.02f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 107
    const-string v7, "km"

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v7, v9}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    .line 108
    iget-object v7, v0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    const v14, 0x3e99999a    # 0.3f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v15, v0, Lcom/like/rear/StaticView;->rem:F

    const/high16 v16, 0x3e800000    # 0.25f

    mul-float v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v7, v13, v11, v11, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 109
    iget-object v7, v0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    iget-object v7, v0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    iget-object v7, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v13, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    .line 113
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 114
    const v13, 0x40ffffff    # 7.9999995f

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 115
    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    const v17, 0x3dcccccd    # 0.1f

    mul-float v13, v13, v17

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 116
    const v13, -0xda3695

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 117
    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float v13, v13, v17

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 118
    iget-object v13, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v13, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    iget-object v6, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 120
    iget-object v6, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    new-instance v13, Landroid/graphics/drawable/ClipDrawable;

    const v9, 0x800003

    invoke-direct {v13, v7, v9, v4}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 121
    iget-object v6, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 122
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x40cccccd    # 6.4f

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v13, v9

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v9

    const v13, 0x3e4ccccd    # 0.2f

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v6, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float v5, v5, v16

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 124
    iget-object v5, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v5, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    .line 126
    iget-object v5, v0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    iget-object v5, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    const v5, 0x3f59999a    # 0.85f

    invoke-direct {v0, v1, v3, v5}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    .line 129
    iget-object v5, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    const v6, -0xb41f76    # -2.7099916E38f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 130
    iget-object v5, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v6, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 131
    iget-object v5, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    iget v6, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v6, v14

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v11, v6, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 132
    iget-object v5, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 133
    iget-object v5, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    const v5, 0x3f1eb852    # 0.62f

    invoke-direct {v0, v1, v3, v5}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    .line 135
    iget-object v5, v0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    iget v6, v0, Lcom/like/rear/StaticView;->rem:F

    const v9, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v12, v0, Lcom/like/rear/StaticView;->rem:F

    const v13, 0x3f19999a    # 0.6f

    mul-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v5, v11, v6, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    iget-object v5, v0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    iget v6, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float v6, v6, v16

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 137
    iget-object v5, v0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v6, Lcom/like/rear/StaticView$$ExternalSyntheticLambda15;

    invoke-direct {v6, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda15;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object v5, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v5, v0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800033

    invoke-direct {v6, v15, v15, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v5, v6}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v5, Lcom/like/rear/RearClock;

    invoke-direct {v5, v1, v2}, Lcom/like/rear/RearClock;-><init>(Landroid/content/Context;Lcom/like/rear/Panel;)V

    iput-object v5, v0, Lcom/like/rear/StaticView;->clock:Landroid/widget/TextView;

    .line 142
    iget-object v5, v0, Lcom/like/rear/StaticView;->clock:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800035

    invoke-direct {v6, v15, v15, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v5, v6}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    const v5, 0x3f933333    # 1.15f

    invoke-direct {v0, v1, v3, v5}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    .line 145
    iget-object v6, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    iget-object v6, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget v12, v0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v4, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v14

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v6, v12, v13, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 148
    const/high16 v5, -0x34000000    # -3.3554432E7f

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 149
    const v5, 0x3fb33333    # 1.4f

    iget v6, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    iget-object v5, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    iget-object v4, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 152
    iget-object v4, v0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v4, Lcom/like/rear/StaticView$1;

    invoke-direct {v4, v0, v1}, Lcom/like/rear/StaticView$1;-><init>(Lcom/like/rear/StaticView;Landroid/content/Context;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    .line 240
    iget-object v4, v0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x409ccccd    # 4.9f

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v5, v8, v12, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v1, v3, v4}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    .line 243
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 244
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    const v5, -0x33000001    # -1.3421772E8f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 246
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v4, v11, v5, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 247
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v14

    const/4 v9, 0x0

    const/high16 v10, -0x1000000

    invoke-virtual {v4, v5, v9, v9, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 248
    iget-object v4, v0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    .line 252
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 253
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    const v12, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget v13, v0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v14, v0, Lcom/like/rear/StaticView;->rem:F

    const v18, 0x3f19999a    # 0.6f

    mul-float v14, v14, v18

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v4, v5, v10, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 254
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 255
    const v5, -0xfd9d9da

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 256
    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v10, v12

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 257
    iget-object v10, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 258
    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v3, v4}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    .line 259
    iget-object v4, v0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    const v13, 0x3f947ae1    # 1.16f

    mul-float/2addr v10, v13

    const/high16 v13, 0x42000000    # 32.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v4, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 260
    iget-object v4, v0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 261
    iget-object v4, v0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v10, 0x4

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 262
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 263
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    .line 264
    iget-object v4, v0, Lcom/like/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    const v10, 0x800005

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 265
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/like/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 267
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Lcom/like/rear/StaticView$$ExternalSyntheticLambda16;

    invoke-direct {v10}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda16;-><init>()V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    iget-object v4, v0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x42280000    # 42.0f

    iget v7, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v7, v14

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v10, v7, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v10}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 272
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/high16 v7, -0x67000000

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 273
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 274
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v7, Lcom/like/rear/StaticView$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda17;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    .line 276
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 277
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v7, 0x3f866666    # 1.05f

    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v10, v7

    .line 278
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v10, v0, Lcom/like/rear/StaticView;->rem:F

    const/high16 v14, 0x3f800000    # 1.0f

    mul-float/2addr v10, v14

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const v14, 0x3f866666    # 1.05f

    iget v15, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v15, v14

    .line 279
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v14

    iget v15, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v15, v12

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 277
    invoke-virtual {v4, v7, v10, v14, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 280
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 281
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 282
    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 283
    iget-object v5, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 285
    const v4, 0x3f666666    # 0.9f

    invoke-direct {v0, v1, v3, v4}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    .line 286
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 287
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 288
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 289
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget v4, v0, Lcom/like/rear/StaticView;->rem:F

    const v5, 0x3f947ae1    # 1.16f

    mul-float/2addr v4, v5

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 290
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 291
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f933333    # 1.15f

    invoke-virtual {v3, v9, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 292
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f333333    # 0.7f

    iget v5, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v11, v11, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 293
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 294
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/like/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    .line 295
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 296
    const v3, 0x40666666    # 3.6f

    iget v4, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x58

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 297
    new-instance v4, Lcom/like/rear/StaticView$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda12;-><init>(Lcom/like/rear/StaticView;)V

    const-string v5, "\u53d6\u6d88"

    const v7, -0xc4c4c1

    invoke-direct {v0, v5, v7, v8, v4}, Lcom/like/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/like/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    .line 299
    invoke-static/range {p1 .. p1}, Lcom/like/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/like/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v5

    new-instance v7, Lcom/like/rear/StaticView$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda18;-><init>(Lcom/like/rear/StaticView;)V

    const-string v9, "\u786e\u8ba4"

    invoke-direct {v0, v9, v4, v5, v7}, Lcom/like/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/like/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    .line 301
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 302
    const v5, 0x3ee66666    # 0.45f

    iget v7, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 303
    iget-object v5, v0, Lcom/like/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/like/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    invoke-virtual {v5, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/like/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    iget v9, v0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v9, v7

    .line 308
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v9, -0x2

    invoke-direct {v5, v7, v9, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 307
    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 310
    iget-object v3, v0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v3, Lcom/like/rear/BackgroundPicker;

    invoke-direct {v3, v1}, Lcom/like/rear/BackgroundPicker;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    .line 313
    iget-object v1, v0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    new-instance v3, Lcom/like/rear/StaticView$$ExternalSyntheticLambda8;

    invoke-direct {v3, v2}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda8;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v1, v3}, Lcom/like/rear/BackgroundPicker;->setListener(Lcom/like/rear/BackgroundPicker$Listener;)V

    .line 316
    iget-object v1, v0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    new-instance v1, Lcom/like/rear/StaticView$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda9;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/like/rear/StaticView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 333
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/StaticView;->layoutChrome()V

    .line 334
    new-instance v1, Lcom/like/rear/StaticView$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda10;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/like/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 335
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/StaticView;->reload()V

    .line 336
    return-void
.end method

.method private answerForUser(Ljava/lang/String;)Z
    .locals 10

    .line 781
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 782
    iget-object v2, p0, Lcom/like/rear/StaticView;->answeredTitle:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-wide v4, p0, Lcom/like/rear/StaticView;->answeredAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0xfa0

    cmp-long v2, v4, v6

    if-gez v2, :cond_0

    return v3

    .line 783
    :cond_0
    iget-object v2, p0, Lcom/like/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 784
    const/4 v4, 0x0

    if-nez v2, :cond_1

    return v4

    .line 785
    :cond_1
    iget-object v5, p0, Lcom/like/rear/StaticView;->shownPrompt:Ljava/lang/String;

    if-nez v5, :cond_2

    iget-wide v5, p0, Lcom/like/rear/StaticView;->approvedAt:J

    sub-long v5, v0, v5

    const-wide/16 v7, 0x2710

    cmp-long v5, v5, v7

    if-gez v5, :cond_2

    iget-object v5, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v5}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    move v2, v4

    .line 786
    :goto_0
    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v2, p1, v3}, Lcom/like/rear/Panel;->answerWidget(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_1

    :cond_3
    move v2, v4

    .line 787
    :goto_1
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/like/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 788
    iget-wide v5, p0, Lcom/like/rear/StaticView;->approvedAt:J

    sub-long v5, v0, v5

    iget-object v7, p0, Lcom/like/rear/StaticView;->shownPrompt:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\" after "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms, shown="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", answered="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "LinxConfirm"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    if-nez v2, :cond_4

    return v4

    .line 790
    :cond_4
    iput-object p1, p0, Lcom/like/rear/StaticView;->answeredTitle:Ljava/lang/String;

    .line 791
    iput-wide v0, p0, Lcom/like/rear/StaticView;->answeredAt:J

    .line 792
    iget-object v0, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 793
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "\u5df2\u786e\u8ba4"

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u786e\u8ba4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-virtual {p0, p1}, Lcom/like/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 794
    return v3
.end method

.method private applyColors()V
    .locals 7

    .line 682
    nop

    .line 683
    nop

    .line 684
    nop

    .line 685
    iget-object v0, p0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 686
    iget-object v0, p0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 687
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    iget-object v3, p0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 688
    iget-object v3, p0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 689
    move v4, v0

    :goto_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 690
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 691
    const v6, -0x4c000001

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 692
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 689
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 687
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 695
    :cond_1
    iget-object v2, p0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    const v3, -0x66000001

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    iget-object v2, p0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    iget-boolean v4, p0, Lcom/like/rear/StaticView;->green:Z

    if-eqz v4, :cond_2

    const v4, -0xd000001

    goto :goto_2

    :cond_2
    const v4, -0xb41f76    # -2.7099916E38f

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 697
    iget-object v2, p0, Lcom/like/rear/StaticView;->clock:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 698
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "ic_refresh"

    invoke-virtual {p0, v2}, Lcom/like/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 699
    if-eqz v1, :cond_3

    .line 700
    const/high16 v2, 0x3f400000    # 0.75f

    iget v4, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 701
    invoke-virtual {v1, v0, v0, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 702
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 704
    :cond_3
    iget-object v2, p0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 705
    nop

    :goto_3
    iget-object v1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 706
    :cond_4
    return-void
.end method

.method private approve(Z)V
    .locals 2

    .line 776
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {p1}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/like/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 777
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/like/rear/StaticView;->approvedAt:J

    .line 778
    return-void
.end method

.method private static blank(Ljava/lang/String;)Z
    .locals 1

    .line 743
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "([-\u2014\u2013]+\\s*(km|\u516c\u91cc|L|%|\u2103|\u00b0C)?)?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private buildDock(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/like/rear/CarWidgetButtons$Button;",
            ">;)V"
        }
    .end annotation

    .line 819
    iput-object p1, p0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    .line 820
    iget v0, p0, Lcom/like/rear/StaticView;->dockPage:I

    invoke-direct {p0}, Lcom/like/rear/StaticView;->pageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/like/rear/StaticView;->dockPage:I

    .line 821
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/like/rear/StaticView;->dockPage:I

    const/4 v2, 0x4

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 822
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    .line 823
    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/like/rear/StaticView$Ctl;

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 824
    :goto_1
    if-nez v4, :cond_1

    .line 825
    new-instance v4, Lcom/like/rear/StaticView$Ctl;

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/like/rear/StaticView$Ctl;-><init>(Lcom/like/rear/StaticView;Landroid/content/Context;)V

    .line 826
    iget-object v5, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    :cond_1
    iget v5, p0, Lcom/like/rear/StaticView;->dockPage:I

    mul-int/2addr v5, v2

    add-int/2addr v5, v3

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/like/rear/CarWidgetButtons$Button;

    invoke-virtual {v4, v5}, Lcom/like/rear/StaticView$Ctl;->set(Lcom/like/rear/CarWidgetButtons$Button;)V

    .line 822
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 830
    :cond_2
    :goto_2
    iget-object p1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-le p1, v0, :cond_4

    .line 831
    iget-object p1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/like/rear/StaticView$Ctl;

    .line 832
    iget-object v1, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    if-ne v1, p1, :cond_3

    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    .line 833
    :cond_3
    iget-object v1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 834
    goto :goto_2

    .line 835
    :cond_4
    iget-object p1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

    .line 836
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->rearControls(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private cancelControlConfirmation()V
    .locals 2

    .line 904
    iget-object v0, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    invoke-virtual {v0}, Lcom/like/rear/StaticView$Ctl;->invalidate()V

    .line 905
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    .line 906
    iget-object v0, p0, Lcom/like/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 907
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 908
    return-void
.end method

.method private confirmArmedControl()V
    .locals 1

    .line 931
    iget-object v0, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    .line 932
    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    .line 933
    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/like/rear/StaticView;->press(Lcom/like/rear/StaticView$Ctl;)V

    .line 934
    :cond_0
    return-void
.end method

.method private confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 463
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-direct {p0, v0, p1, v1}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 464
    iget v0, p0, Lcom/like/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 465
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 466
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {p1, p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 467
    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 468
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 469
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 470
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 471
    const p2, 0x3f19999a    # 0.6f

    iget v0, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v0, p2

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 472
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 473
    new-instance p2, Lcom/like/rear/StaticView$$ExternalSyntheticLambda1;

    invoke-direct {p2, p4}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 474
    return-object p1
.end method

.method private dispatchBottomTouch(Landroid/view/MotionEvent;)V
    .locals 5

    .line 365
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 366
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-object v3, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v3, v3, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v3, v3, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v3}, Lcom/like/rear/PinPad;->asking()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    iput-boolean v3, p0, Lcom/like/rear/StaticView;->bottomTouchOnPin:Z

    .line 367
    :cond_1
    iget-boolean v3, p0, Lcom/like/rear/StaticView;->bottomTouchOnPin:Z

    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v0, p1}, Lcom/like/rear/PinPad;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-void

    .line 369
    :cond_2
    iget-boolean v3, p0, Lcom/like/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_4

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->isShown()Z

    move-result v3

    if-nez v3, :cond_4

    .line 370
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-ne v0, p0, :cond_3

    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v1, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    invoke-virtual {v0, v1, p1}, Lcom/like/rear/Panel;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 371
    :cond_3
    return-void

    .line 373
    :cond_4
    if-nez v0, :cond_6

    .line 374
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->isShown()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 375
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    .line 376
    invoke-virtual {v3}, Lcom/like/rear/BackgroundPicker;->isOpen()Z

    move-result v3

    if-nez v3, :cond_5

    .line 377
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    .line 378
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    move v3, v1

    goto :goto_1

    :cond_5
    move v3, v2

    :goto_1
    iput-boolean v3, p0, Lcom/like/rear/StaticView;->bottomTouchOnDock:Z

    .line 380
    :cond_6
    iget-boolean v3, p0, Lcom/like/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_7

    return-void

    .line 381
    :cond_7
    iget-object v3, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 382
    iget-object v3, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 383
    const/4 p1, 0x3

    if-eq v0, p1, :cond_8

    if-ne v0, v1, :cond_9

    :cond_8
    iput-boolean v2, p0, Lcom/like/rear/StaticView;->bottomTouchOnDock:Z

    .line 384
    :cond_9
    return-void
.end method

.method private drawDockPage(III)Landroid/graphics/Bitmap;
    .locals 17

    .line 840
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    if-lez v1, :cond_3

    if-gtz v2, :cond_0

    goto :goto_2

    .line 841
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 842
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 843
    iget-object v4, v0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x4

    mul-int/lit8 v11, p1, 0x4

    sub-int/2addr v4, v11

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 844
    const/4 v13, 0x0

    move v4, v13

    :goto_0
    if-ge v4, v12, :cond_2

    .line 845
    mul-int v5, v1, v4

    div-int/2addr v5, v12

    add-int/lit8 v14, v4, 0x1

    mul-int v6, v1, v14

    div-int/2addr v6, v12

    .line 846
    new-instance v15, Lcom/like/rear/StaticView$Ctl;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v15, v0, v7}, Lcom/like/rear/StaticView$Ctl;-><init>(Lcom/like/rear/StaticView;Landroid/content/Context;)V

    .line 847
    iget-object v7, v0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    add-int/2addr v4, v11

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/like/rear/CarWidgetButtons$Button;

    invoke-virtual {v15, v4}, Lcom/like/rear/StaticView$Ctl;->set(Lcom/like/rear/CarWidgetButtons$Button;)V

    .line 848
    sub-int v4, v6, v5

    invoke-virtual {v15, v13, v13, v4, v2}, Lcom/like/rear/StaticView$Ctl;->layout(IIII)V

    .line 849
    int-to-float v9, v5

    int-to-float v7, v6

    int-to-float v8, v2

    iget-boolean v4, v15, Lcom/like/rear/StaticView$Ctl;->available:Z

    if-eqz v4, :cond_1

    const/16 v4, 0xff

    goto :goto_1

    :cond_1
    const/16 v4, 0x59

    :goto_1
    move/from16 v16, v4

    const/4 v6, 0x0

    move-object v4, v10

    move v5, v9

    move v13, v9

    move/from16 v9, v16

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v4

    .line 850
    const/4 v5, 0x0

    invoke-virtual {v10, v13, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 851
    invoke-virtual {v15, v10}, Lcom/like/rear/StaticView$Ctl;->draw(Landroid/graphics/Canvas;)V

    .line 852
    invoke-virtual {v10, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 844
    move v4, v14

    const/4 v13, 0x0

    goto :goto_0

    .line 854
    :cond_2
    return-object v3

    .line 840
    :cond_3
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private enterBackgroundMode()V
    .locals 3

    .line 399
    iget-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_0

    return-void

    .line 400
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    .line 401
    iget-object v0, p0, Lcom/like/rear/StaticView;->shown:Lcom/like/rear/SideBackground;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open current="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LynkPicker"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->performHapticFeedback(I)Z

    .line 403
    iget-object v0, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    iget-object v1, p0, Lcom/like/rear/StaticView;->shown:Lcom/like/rear/SideBackground;

    invoke-virtual {v0, v1}, Lcom/like/rear/BackgroundPicker;->open(Lcom/like/rear/SideBackground;)V

    .line 404
    return-void
.end method

.method private hideReceiptNow()V
    .locals 2

    .line 893
    iget-object v0, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private inBackgroundGestureZone(FF)Z
    .locals 7

    invoke-static/range {p0 .. p2}, Lcom/like/rear/DriveDeckUi;->ownTouch(Landroid/widget/FrameLayout;FF)Z

    move-result v0

    if-eqz v0, :deck_original_touch_zone

    const/4 v0, 0x0

    return v0

    :deck_original_touch_zone

    .line 387
    iget-object v0, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    .line 388
    invoke-virtual {v0}, Lcom/like/rear/BackgroundPicker;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 389
    :cond_0
    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    .line 390
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1

    return v1

    .line 391
    :cond_1
    iget v0, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 392
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/like/rear/StaticView;->cutoutRight:I

    sub-int/2addr v2, v4

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 393
    iget v3, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 394
    iget v4, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    int-to-float v4, v4

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 395
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v5

    if-lez v5, :cond_2

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_2

    cmpl-float p1, p2, v3

    if-ltz p1, :cond_2

    cmpg-float p1, p2, v4

    if-gtz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 388
    :cond_3
    :goto_0
    return v1
.end method

.method static synthetic lambda$confirmationButton$10(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 473
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/view/View;ILandroid/view/View;)V
    .locals 4

    .line 94
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float p1, p1

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x30

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x50

    invoke-direct {p0, v3, p1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    return-void
.end method

.method static synthetic lambda$new$4(Landroid/view/View;)V
    .locals 0

    .line 267
    return-void
.end method

.method static synthetic lambda$new$6(Lcom/like/rear/Panel;Lcom/like/rear/SideBackground;)V
    .locals 0

    .line 314
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->selectBackground(Lcom/like/rear/SideBackground;)V

    .line 315
    return-void
.end method

.method static synthetic lambda$popupButton$12(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 880
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$startGestureLayer$9()V
    .locals 0

    .line 352
    return-void
.end method

.method private layoutBackCard(Landroid/view/View;F)V
    .locals 6

    .line 523
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_0

    .line 524
    :cond_0
    const v0, 0x3ed70a3d    # 0.42f

    iget v1, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 525
    iget v1, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/like/rear/StaticView;->cutoutRight:I

    add-int/2addr v2, v0

    .line 526
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v0

    sub-int/2addr v0, v1

    sub-int/2addr v0, v2

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 527
    int-to-float v4, v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 528
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 529
    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 530
    const/4 v4, -0x2

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 531
    const/16 v4, 0x13

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 532
    sub-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 533
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 534
    iget p2, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 535
    iget p2, p0, Lcom/like/rear/StaticView;->cutoutBottom:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 536
    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    return-void

    .line 523
    :cond_1
    :goto_0
    return-void
.end method

.method private layoutChrome()V
    .locals 8

    .line 489
    iget v0, p0, Lcom/like/rear/StaticView;->safeLeft:I

    iget v1, p0, Lcom/like/rear/StaticView;->rem:F

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/like/rear/StaticView;->safeTop:I

    iget v3, p0, Lcom/like/rear/StaticView;->rem:F

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v1, v3

    .line 490
    iget v3, p0, Lcom/like/rear/StaticView;->safeRight:I

    iget v5, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v3, v2

    .line 491
    iget-object v2, p0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 492
    iget v5, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v4, v0

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 493
    const v4, 0x3e99999a    # 0.3f

    iget v5, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v1, v4

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 494
    iget-object v1, p0, Lcom/like/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    iget-object v1, p0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 499
    const/4 v2, -0x1

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 500
    const/16 v2, 0x10

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 501
    iget v2, p0, Lcom/like/rear/StaticView;->safeLeft:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 502
    iget v2, p0, Lcom/like/rear/StaticView;->safeRight:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 503
    iget-object v2, p0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    const/4 v1, 0x2

    new-array v2, v1, [Landroid/view/View;

    iget-object v4, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v5, 0x0

    aput-object v4, v2, v5

    const/4 v4, 0x1

    iget-object v6, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    aput-object v6, v2, v4

    :goto_0
    if-ge v5, v1, :cond_0

    aget-object v4, v2, v5

    .line 505
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 506
    iget v7, p0, Lcom/like/rear/StaticView;->safeLeft:I

    div-int/2addr v7, v1

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 507
    iget v7, p0, Lcom/like/rear/StaticView;->safeRight:I

    div-int/2addr v7, v1

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 508
    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 510
    :cond_0
    iget-object v1, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 511
    const v2, 0x408b3333    # 4.35f

    iget v4, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 512
    const v2, 0x3e4ccccd    # 0.2f

    iget v4, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 514
    const v0, 0x3f99999a    # 1.2f

    iget v2, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v3, v0

    const/16 v0, 0x42

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 515
    iget v0, p0, Lcom/like/rear/StaticView;->safeBottom:I

    const v2, 0x3f733333    # 0.95f

    iget v3, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 516
    iget-object v0, p0, Lcom/like/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    iget-object v0, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const v1, 0x3f6b851f    # 0.92f

    invoke-direct {p0, v0, v1}, Lcom/like/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 518
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/like/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 519
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->rear(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private mirrored()Z
    .locals 3

    .line 1074
    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v0, v0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sideMirror"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private pageCount()I
    .locals 2

    .line 817
    iget-object v0, p0, Lcom/like/rear/StaticView;->allControls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private popupButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 872
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-direct {p0, v0, p1, v1}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 873
    iget v0, p0, Lcom/like/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 874
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 875
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 876
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 877
    const v0, 0x40333333    # 2.8f

    iget v1, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x4c

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 878
    iget v0, p0, Lcom/like/rear/StaticView;->rem:F

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v2, p0, Lcom/like/rear/StaticView;->rem:F

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v1

    .line 879
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v4, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 878
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 880
    new-instance v0, Lcom/like/rear/StaticView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 881
    return-object p1
.end method

.method private prepareOfficial()V
    .locals 3

    .line 621
    iget-object v0, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/like/rear/StaticView;->mirrored()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/like/rear/StaticView;->profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    .line 622
    iget-object v0, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lcom/like/rear/StaticView;->green:Z

    invoke-static {v0, v1}, Lcom/like/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/like/rear/StaticView;->officialBacklit:Landroid/graphics/Bitmap;

    .line 623
    return-void
.end method

.method private press(Lcom/like/rear/StaticView$Ctl;)V
    .locals 6

    .line 937
    invoke-virtual {p1}, Lcom/like/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/like/rear/StaticView$Ctl;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 938
    :cond_0
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/like/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 939
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/like/rear/StaticView$Ctl;->pending(Z)V

    .line 940
    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 941
    iget-object v1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v1}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    .line 942
    iget-object v2, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v3, p1, Lcom/like/rear/StaticView$Ctl;->key:Ljava/lang/String;

    iget-object v4, p1, Lcom/like/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Lcom/like/rear/StaticView$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v0, p1, v1}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda2;-><init>(Lcom/like/rear/StaticView;[ZLcom/like/rear/StaticView$Ctl;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4, v5}, Lcom/like/rear/Panel;->pressWidget(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/function/BiConsumer;)V

    .line 948
    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {p1}, Lcom/like/rear/Panel;->widgetNeedsApp()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/like/rear/StaticView$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0, v0, v1}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda3;-><init>(Lcom/like/rear/StaticView;[ZLjava/lang/String;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Lcom/like/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 949
    :cond_1
    return-void

    .line 937
    :cond_2
    :goto_0
    return-void
.end method

.method private static profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .locals 7

    .line 634
    invoke-static {p0}, Lcom/like/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 635
    if-nez p1, :cond_0

    return-object v0

    .line 636
    :cond_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 637
    const/high16 p0, -0x40800000    # -1.0f

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v5, p0, p1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 638
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private refresh()V
    .locals 1

    .line 897
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->refreshWidget()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u5237\u65b0\u8f66\u51b5"

    goto :goto_0

    :cond_0
    const-string v0, "\u5c0f\u7ec4\u4ef6\u73b0\u5728\u4e0d\u80fd\u5237\u65b0"

    :goto_0
    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 898
    return-void
.end method

.method private setReading(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 747
    invoke-static {p2}, Lcom/like/rear/StaticView;->blank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 748
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    return-void
.end method

.method private showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 10

    .line 558
    iget-object v0, p0, Lcom/like/rear/StaticView;->chargeApp:Ljava/lang/String;

    iget-object v1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v1}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 560
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 561
    new-instance v0, Lcom/like/rear/CarWidgetCharge;

    invoke-direct {v0}, Lcom/like/rear/CarWidgetCharge;-><init>()V

    iput-object v0, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    .line 563
    :cond_0
    iput-object p1, p0, Lcom/like/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 564
    iput-object p2, p0, Lcom/like/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    .line 565
    iget-object v0, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/like/rear/CarWidgetCharge;->observe(Ljava/lang/String;J)V

    .line 566
    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-boolean p1, p1, Lcom/like/rear/Panel;->chargePreview:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    invoke-virtual {p1}, Lcom/like/rear/CarWidgetCharge;->charging()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v0

    .line 567
    :goto_1
    iget-object v2, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-boolean v2, v2, Lcom/like/rear/Panel;->chargePreview:Z

    if-eqz v2, :cond_3

    const-string v2, "\u5145\u7535\u4e2d \u00b7 \u9884\u89c8"

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    invoke-virtual {v2}, Lcom/like/rear/CarWidgetCharge;->note()Ljava/lang/String;

    move-result-object v2

    .line 568
    :goto_2
    nop

    .line 569
    const-string v3, ""

    move v4, v1

    move-object v5, v3

    :goto_3
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_5

    .line 570
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 571
    if-eqz v6, :cond_4

    const-string v7, "icon"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "battery"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "text"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "[0-9]+([.][0-9]+)?\\s*[%\uff05]"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 572
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[^0-9.]"

    invoke-virtual {v5, v6, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 569
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 574
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    move p2, v0

    goto :goto_4

    :cond_6
    move p2, v1

    .line 575
    :goto_4
    if-eqz p2, :cond_7

    iget-object v3, p0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 576
    :cond_7
    iget-object v3, p0, Lcom/like/rear/StaticView;->energy:Landroid/widget/ImageView;

    const/16 v4, 0x8

    if-eqz p2, :cond_8

    move p2, v1

    goto :goto_5

    :cond_8
    move p2, v4

    :goto_5
    invoke-virtual {v3, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 577
    iget-object p2, p0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    iget-object p2, p0, Lcom/like/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_6

    :cond_9
    move v4, v1

    :goto_6
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 579
    if-nez p1, :cond_a

    iput-boolean v1, p0, Lcom/like/rear/StaticView;->picked:Z

    .line 580
    :cond_a
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/like/rear/Trial;->open(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-boolean p1, p0, Lcom/like/rear/StaticView;->picked:Z

    if-nez p1, :cond_c

    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-boolean p1, p1, Lcom/like/rear/Panel;->chargePreview:Z

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    invoke-virtual {p1}, Lcom/like/rear/CarWidgetCharge;->charging()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object p1, p1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "chargeGreen"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_c

    :cond_b
    goto :goto_7

    :cond_c
    move v0, v1

    .line 581
    :goto_7
    iget-boolean p1, p0, Lcom/like/rear/StaticView;->green:Z

    if-ne v0, p1, :cond_d

    return-void

    .line 582
    :cond_d
    iput-boolean v0, p0, Lcom/like/rear/StaticView;->green:Z

    .line 583
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->reload()V

    .line 584
    return-void
.end method

.method private showControlConfirmation(Lcom/like/rear/StaticView$Ctl;)V
    .locals 4

    .line 911
    invoke-virtual {p1}, Lcom/like/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/like/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 912
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    .line 913
    iput-object p1, p0, Lcom/like/rear/StaticView;->armedControl:Lcom/like/rear/StaticView$Ctl;

    .line 914
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/like/rear/StaticView$Ctl;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u786e\u8ba4\u6267\u884c\u8fd9\u4e2a\u64cd\u4f5c\uff1f"

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/like/rear/StaticView$Ctl;->label:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u786e\u8ba4\u6267\u884c\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 915
    const/high16 v0, 0x40400000    # 3.0f

    iget v1, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 916
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lcom/like/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 917
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 918
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/like/rear/StaticView$Ctl;->tint(I)Landroid/graphics/ColorFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 919
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 920
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/like/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 921
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 922
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 923
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 924
    iget-object v0, p0, Lcom/like/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 925
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->wakeForWidget()V

    .line 926
    iget-object v0, p0, Lcom/like/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p0, v0, v1, v2}, Lcom/like/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 927
    invoke-virtual {p1}, Lcom/like/rear/StaticView$Ctl;->invalidate()V

    .line 928
    return-void

    .line 911
    :cond_2
    :goto_1
    return-void
.end method

.method private showFacts(Lorg/json/JSONArray;)V
    .locals 12

    .line 712
    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    .line 713
    :goto_0
    iget-object v2, p0, Lcom/like/rear/StaticView;->shownFacts:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 714
    :cond_1
    iput-object v1, p0, Lcom/like/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 715
    iget-object v1, p0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 716
    nop

    .line 717
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_1
    if-eqz p1, :cond_8

    const/4 v5, 0x6

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_8

    .line 718
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 719
    if-nez v5, :cond_2

    goto/16 :goto_4

    .line 720
    :cond_2
    const/16 v6, 0x10

    const/4 v7, -0x2

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_4

    .line 721
    :cond_3
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 722
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 723
    const v8, 0x3e99999a    # 0.3f

    iget v9, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v2, v8, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 724
    iget-object v8, p0, Lcom/like/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 726
    :cond_4
    const-string v8, "icon"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    move v8, v2

    goto :goto_2

    :cond_5
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ic_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/like/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v8

    .line 728
    :goto_2
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v9

    check-cast v9, Landroid/app/Activity;

    if-nez v8, :cond_6

    const-string v10, "name"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_6
    move-object v10, v0

    :goto_3
    const-string v11, "text"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v10, 0x3f400000    # 0.75f

    invoke-direct {p0, v9, v5, v10}, Lcom/like/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    .line 729
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 730
    if-eqz v8, :cond_7

    .line 731
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 732
    iget v8, p0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget v9, p0, Lcom/like/rear/StaticView;->rem:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v6, v2, v2, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 733
    invoke-virtual {v5, v6, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 734
    const v6, 0x3e19999a    # 0.15f

    iget v8, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 736
    :cond_7
    const v6, 0x3f0ccccd    # 0.55f

    iget v8, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v2, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 737
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 739
    :cond_8
    invoke-direct {p0}, Lcom/like/rear/StaticView;->applyColors()V

    .line 740
    return-void
.end method

.method private showHint()V
    .locals 3

    .line 807
    iget-object v0, p0, Lcom/like/rear/StaticView;->problem:Ljava/lang/String;

    .line 808
    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/like/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 809
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->widgetHasPicture()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u539f\u5382\u8f66\u56fe\u2026"

    goto :goto_0

    :cond_0
    const-string v0, "\u8fd9\u4e2a\u5e94\u7528\u7684\u5c0f\u7ec4\u4ef6\u6ca1\u6709\u8f66\u56fe\n\u53ef\u4ee5\u5728\u624b\u673a\u4e0a\u7684 DriveDeck \u91cc\u5bfc\u5165"

    .line 810
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    iget-object v1, p0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 812
    iget-object v1, p0, Lcom/like/rear/StaticView;->hint:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const/16 v2, 0x8

    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 813
    return-void
.end method

.method private showProfile()V
    .locals 4

    .line 625
    iget-object v0, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/like/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    :goto_0
    iget-object v1, p0, Lcom/like/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/StaticView;->officialBacklit:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/like/rear/StaticView;->backlit:Landroid/graphics/Bitmap;

    .line 626
    :goto_1
    iget-object v2, p0, Lcom/like/rear/StaticView;->shown:Lcom/like/rear/SideBackground;

    sget-object v3, Lcom/like/rear/SideBackground;->BACKLIGHT:Lcom/like/rear/SideBackground;

    if-ne v2, v3, :cond_2

    if-eqz v1, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    move-object v2, v0

    .line 627
    :goto_2
    iget-object v3, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 628
    iget-object v3, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_3

    :cond_3
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 629
    iget-object v2, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {v2, v0, v1}, Lcom/like/rear/BackgroundPicker;->setCar(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 630
    return-void
.end method

.method private showPrompt(Ljava/lang/String;)V
    .locals 8

    .line 858
    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    .line 859
    iput-object p1, p0, Lcom/like/rear/StaticView;->shownPrompt:Ljava/lang/String;

    .line 860
    iget-object v0, p0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v1}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u8981\u6c42\u786e\u8ba4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 861
    iget-object v0, p0, Lcom/like/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 862
    iget-object v0, p0, Lcom/like/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 863
    const/4 v0, 0x2

    new-array v2, v0, [Z

    fill-array-data v2, :array_0

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_2

    aget-boolean v4, v2, v3

    .line 864
    iget-object v5, p0, Lcom/like/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_1

    const-string v6, "\u786e\u8ba4"

    goto :goto_2

    :cond_1
    const-string v6, "\u53d6\u6d88"

    :goto_2
    new-instance v7, Lcom/like/rear/StaticView$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0, p1, v4}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda5;-><init>(Lcom/like/rear/StaticView;Ljava/lang/String;Z)V

    invoke-direct {p0, v6, v7}, Lcom/like/rear/StaticView;->popupButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 863
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 868
    :cond_2
    iget-object p1, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 869
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method private showReadings(Lorg/json/JSONObject;)V
    .locals 4

    .line 799
    iget-object v0, p0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    const-string v1, "range"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/like/rear/StaticView;->setReading(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/like/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 801
    iget-object v0, p0, Lcom/like/rear/StaticView;->unit:Landroid/widget/TextView;

    const-string v1, "unit"

    const-string v2, "km"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 802
    const-string v0, "readings"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/like/rear/StaticView;->showFacts(Lorg/json/JSONArray;)V

    .line 803
    iget-object v0, p0, Lcom/like/rear/StaticView;->updated:Landroid/widget/TextView;

    const-string v1, "updated"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 804
    return-void
.end method

.method private startGestureLayer()V
    .locals 10

    .line 344
    iget-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/like/rear/StaticView;->gestureLayerStarting:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 345
    :cond_0
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 346
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->gestureLayerStarting:Z

    .line 348
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 349
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 350
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    iget v5, v1, Landroid/graphics/Point;->x:I

    iget v6, v1, Landroid/graphics/Point;->y:I

    new-instance v7, Lcom/like/rear/StaticView$$ExternalSyntheticLambda19;

    invoke-direct {v7, p0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda19;-><init>(Lcom/like/rear/StaticView;)V

    new-instance v8, Lcom/like/rear/StaticView$$ExternalSyntheticLambda20;

    invoke-direct {v8}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda20;-><init>()V

    new-instance v9, Lcom/like/rear/StaticView$$ExternalSyntheticLambda21;

    invoke-direct {v9, p0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda21;-><init>(Lcom/like/rear/StaticView;)V

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lcom/like/rear/GestureEdgeLayer;->start(Landroid/view/View;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)Lcom/like/rear/GestureEdgeLayer;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 353
    :catchall_0
    move-exception v1

    .line 354
    :try_start_1
    const-string v2, "LynkGesture"

    const-string v3, "start failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 356
    :goto_0
    iput-boolean v0, p0, Lcom/like/rear/StaticView;->gestureLayerStarting:Z

    .line 357
    nop

    .line 358
    return-void

    .line 356
    :catchall_1
    move-exception v1

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->gestureLayerStarting:Z

    .line 357
    throw v1

    .line 344
    :cond_2
    :goto_1
    return-void
.end method

.method private text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 478
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget p1, p0, Lcom/like/rear/StaticView;->rem:F

    mul-float/2addr p3, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 481
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 482
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 483
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 484
    return-object v0
.end method

.method static trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 17

    .line 642
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 643
    new-array v10, v8, [I

    .line 644
    const/4 v0, -0x1

    move v12, v0

    move v13, v12

    move v15, v8

    move v7, v9

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v9, :cond_6

    .line 645
    const/4 v4, 0x0

    const/16 v16, 0x1

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v10

    move v3, v8

    move v5, v14

    move v6, v8

    move v11, v7

    move/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 646
    move v7, v11

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v8, :cond_5

    .line 647
    aget v1, v10, v0

    ushr-int/lit8 v1, v1, 0x18

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 648
    :cond_0
    if-ge v0, v15, :cond_1

    move v15, v0

    .line 649
    :cond_1
    if-le v0, v12, :cond_2

    move v12, v0

    .line 650
    :cond_2
    if-ge v14, v7, :cond_3

    move v7, v14

    .line 651
    :cond_3
    if-le v14, v13, :cond_4

    move v13, v14

    .line 646
    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 644
    :cond_5
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 654
    :cond_6
    move v11, v7

    if-gez v12, :cond_7

    move-object/from16 v0, p0

    goto :goto_3

    :cond_7
    sub-int/2addr v12, v15

    add-int/lit8 v12, v12, 0x1

    sub-int/2addr v13, v11

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v15, v11, v12, v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_3
    return-object v0
.end method


# virtual methods
.method backgroundPicked()V
    .locals 2

    .line 552
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-boolean v0, v0, Lcom/like/rear/Panel;->chargePreview:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->charge:Lcom/like/rear/CarWidgetCharge;

    invoke-virtual {v0}, Lcom/like/rear/CarWidgetCharge;->charging()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/like/rear/StaticView;->picked:Z

    iput-boolean v1, p0, Lcom/like/rear/StaticView;->green:Z

    return-void
.end method

.method chargeSwitched()V
    .locals 2

    .line 554
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->picked:Z

    iget-object v0, p0, Lcom/like/rear/StaticView;->lastNote:Ljava/lang/String;

    iget-object v1, p0, Lcom/like/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    invoke-direct {p0, v0, v1}, Lcom/like/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    return-void
.end method

.method coverPage(Z)V
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    invoke-virtual {v0, p1}, Lcom/like/rear/GestureEdgeLayer;->cover(Z)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 407
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 408
    if-nez v0, :cond_0

    .line 409
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 410
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getVisibility()I

    move-result v3

    iget-object v4, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    .line 411
    invoke-virtual {v4}, Lcom/like/rear/BackgroundPicker;->isOpen()Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dispatch down x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " y="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " picker="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 409
    const-string v2, "LynkPicker"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    :cond_0
    iget-object v1, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {v1}, Lcom/like/rear/BackgroundPicker;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 414
    :cond_1
    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/like/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v1

    if-nez v1, :cond_2

    .line 415
    iget-object v0, p0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 416
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    .line 417
    iput-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    .line 418
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 420
    :cond_2
    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    if-eqz v0, :cond_3

    goto :goto_0

    .line 422
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 421
    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Lcom/like/rear/StaticView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method icon(Ljava/lang/String;)I
    .locals 3

    .line 752
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method synthetic lambda$new$0$com-like-rear-StaticView(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 80
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    new-instance p2, Lcom/like/rear/StaticView$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda6;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 81
    :cond_1
    return-void
.end method

.method synthetic lambda$new$2$com-like-rear-StaticView(Landroid/view/View;Landroid/view/View;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 91
    sub-int/2addr p7, p5

    .line 92
    sub-int/2addr p11, p9

    if-ne p7, p11, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance p3, Lcom/like/rear/StaticView$$ExternalSyntheticLambda22;

    invoke-direct {p3, p1, p7, p2}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda22;-><init>(Landroid/view/View;ILandroid/view/View;)V

    invoke-virtual {p0, p3}, Lcom/like/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 97
    return-void
.end method

.method synthetic lambda$new$3$com-like-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 137
    invoke-direct {p0}, Lcom/like/rear/StaticView;->refresh()V

    return-void
.end method

.method synthetic lambda$new$5$com-like-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 274
    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method synthetic lambda$new$7$com-like-rear-StaticView(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 319
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    .line 320
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    .line 321
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    iput v1, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    .line 322
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    iput v1, p0, Lcom/like/rear/StaticView;->cutoutRight:I

    .line 323
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p1

    goto :goto_3

    :cond_3
    move p1, v0

    :goto_3
    iput p1, p0, Lcom/like/rear/StaticView;->cutoutBottom:I

    .line 325
    iget p1, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    if-lez p1, :cond_4

    iget p1, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    add-int/lit8 p1, p1, -0x23

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_4
    iput v0, p0, Lcom/like/rear/StaticView;->safeLeft:I

    .line 326
    iget p1, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    iput p1, p0, Lcom/like/rear/StaticView;->safeTop:I

    .line 327
    iget p1, p0, Lcom/like/rear/StaticView;->cutoutRight:I

    iput p1, p0, Lcom/like/rear/StaticView;->safeRight:I

    .line 328
    iget p1, p0, Lcom/like/rear/StaticView;->cutoutBottom:I

    iput p1, p0, Lcom/like/rear/StaticView;->safeBottom:I

    .line 329
    iget-object p1, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    iget v0, p0, Lcom/like/rear/StaticView;->cutoutLeft:I

    iget v1, p0, Lcom/like/rear/StaticView;->cutoutTop:I

    iget v2, p0, Lcom/like/rear/StaticView;->cutoutRight:I

    iget v3, p0, Lcom/like/rear/StaticView;->cutoutBottom:I

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/like/rear/BackgroundPicker;->setSafeInsets(IIII)V

    .line 330
    invoke-direct {p0}, Lcom/like/rear/StaticView;->layoutChrome()V

    .line 331
    return-object p2
.end method

.method synthetic lambda$press$13$com-like-rear-StaticView([ZLcom/like/rear/StaticView$Ctl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 2

    .line 943
    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 944
    if-nez p4, :cond_0

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->approve(Z)V

    .line 945
    :cond_0
    if-nez p4, :cond_1

    move v0, v1

    :cond_1
    invoke-virtual {p2, v0}, Lcom/like/rear/StaticView$Ctl;->pending(Z)V

    .line 946
    if-nez p4, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5df2\u63d0\u4ea4\u7ed9"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u5c0f\u7ec4\u4ef6"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    :cond_2
    invoke-virtual {p0, p4}, Lcom/like/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 947
    return-void
.end method

.method synthetic lambda$press$14$com-like-rear-StaticView([ZLjava/lang/String;)V
    .locals 1

    .line 948
    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6b63\u5728\u540e\u53f0\u6253\u5f00"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/like/rear/StaticView;->toast(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showPrompt$11$com-like-rear-StaticView(Ljava/lang/String;Z)V
    .locals 2

    .line 865
    iget-object v0, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 866
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0, p1, p2}, Lcom/like/rear/Panel;->answerWidget(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "\u5c0f\u7ec4\u4ef6\u7684\u786e\u8ba4\u5df2\u7ecf\u5931\u6548"

    invoke-virtual {p0, p1}, Lcom/like/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 867
    :cond_0
    return-void
.end method

.method synthetic lambda$startGestureLayer$8$com-like-rear-StaticView()V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->gestureBack()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 339
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 340
    new-instance v0, Lcom/like/rear/StaticView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/like/rear/StaticView$$ExternalSyntheticLambda4;-><init>(Lcom/like/rear/StaticView;)V

    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 341
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 952
    invoke-direct {p0}, Lcom/like/rear/StaticView;->cancelControlConfirmation()V

    .line 953
    iget-object v0, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {v0}, Lcom/like/rear/BackgroundPicker;->dismiss()V

    .line 954
    iget-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    invoke-virtual {v0}, Lcom/like/rear/GestureEdgeLayer;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/StaticView;->gestureLayer:Lcom/like/rear/GestureEdgeLayer;

    .line 955
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 956
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 540
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 541
    invoke-direct {p0}, Lcom/like/rear/StaticView;->layoutChrome()V

    .line 542
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 426
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 427
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 428
    iget-object v0, p0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/like/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 429
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/like/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v0

    iput-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    .line 430
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 431
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-boolean v4, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "down x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " y="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " zone="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 430
    const-string v3, "LynkPicker"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iput-boolean v1, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    .line 433
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/like/rear/StaticView;->backgroundDownX:F

    .line 434
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/like/rear/StaticView;->backgroundDownY:F

    .line 435
    iget-boolean p1, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    const-wide/16 v0, 0x258

    invoke-virtual {p0, p1, v0, v1}, Lcom/like/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 436
    :cond_0
    return v2

    .line 438
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/like/rear/StaticView;->backgroundDownX:F

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v4, p0, Lcom/like/rear/StaticView;->backgroundDownY:F

    sub-float/2addr p1, v4

    .line 439
    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    .line 440
    iget-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    if-eqz v0, :cond_2

    .line 441
    iget-object p1, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/like/rear/BackgroundPicker;->dragBy(F)V

    goto :goto_0

    .line 442
    :cond_2
    iget-boolean v0, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    if-eqz v0, :cond_3

    float-to-double v3, v3

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    iget p1, p0, Lcom/like/rear/StaticView;->rem:F

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_3

    .line 443
    iget-object p1, p0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/like/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 444
    iput-boolean v1, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    .line 446
    :cond_3
    :goto_0
    return v2

    .line 448
    :cond_4
    const/4 p1, 0x3

    if-eq v0, v2, :cond_6

    if-ne v0, p1, :cond_5

    goto :goto_1

    .line 459
    :cond_5
    return v2

    .line 449
    :cond_6
    :goto_1
    iget-object v4, p0, Lcom/like/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v4}, Lcom/like/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 450
    if-ne v0, v2, :cond_7

    iget-boolean v4, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    if-eqz v4, :cond_7

    .line 451
    iget-object p1, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/like/rear/BackgroundPicker;->releaseExternal(F)V

    goto :goto_2

    .line 452
    :cond_7
    if-ne v0, p1, :cond_8

    iget-boolean p1, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    if-eqz p1, :cond_8

    .line 453
    iget-object p1, p0, Lcom/like/rear/StaticView;->backgroundPicker:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {p1}, Lcom/like/rear/BackgroundPicker;->dismiss()V

    .line 455
    :cond_8
    :goto_2
    iput-boolean v1, p0, Lcom/like/rear/StaticView;->backgroundPress:Z

    .line 456
    iput-boolean v1, p0, Lcom/like/rear/StaticView;->backgroundSelecting:Z

    .line 457
    return v2
.end method

.method placePicture()V
    .locals 10

    .line 661
    iget-object v0, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    .line 662
    iget-object v2, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 663
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 664
    :cond_0
    sget-boolean v3, Lcom/like/rear/License;->unlocked:Z

    const/16 v4, 0x64

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-object v3, v3, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "sideScale"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v4

    .line 665
    :goto_0
    iget-object v5, p0, Lcom/like/rear/StaticView;->shown:Lcom/like/rear/SideBackground;

    sget-object v6, Lcom/like/rear/SideBackground;->BACKLIGHT:Lcom/like/rear/SideBackground;

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-ne v5, v6, :cond_2

    .line 667
    int-to-float v4, v0

    sget-object v5, Lcom/like/rear/StaticView;->BOX:[F

    aget v5, v5, v8

    sget-object v6, Lcom/like/rear/StaticView;->BOX:[F

    aget v6, v6, v7

    sub-float/2addr v5, v6

    mul-float/2addr v5, v4

    int-to-float v3, v3

    mul-float/2addr v5, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v5, v3

    .line 668
    int-to-float v3, v1

    const v6, 0x3eb5c28f    # 0.355f

    mul-float/2addr v6, v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v5

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 669
    const v6, 0x3f228f5c    # 0.635f

    mul-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v5, v6

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 670
    const v6, 0x3f37ced9    # 0.718f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 671
    iget-object v6, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int v2, v3, v2

    sub-int/2addr v0, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int/2addr v0, v5

    sub-int/2addr v1, v3

    invoke-virtual {v6, v4, v2, v0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 672
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    return-void

    .line 674
    :cond_2
    sub-int/2addr v3, v4

    int-to-float v2, v3

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    .line 675
    sget-object v3, Lcom/like/rear/StaticView;->BOX:[F

    aget v3, v3, v8

    sget-object v4, Lcom/like/rear/StaticView;->BOX:[F

    aget v4, v4, v7

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    sget-object v4, Lcom/like/rear/StaticView;->BOX:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    sget-object v6, Lcom/like/rear/StaticView;->BOX:[F

    const/4 v9, 0x1

    aget v6, v6, v9

    sub-float/2addr v4, v6

    mul-float/2addr v4, v2

    .line 676
    iget-object v2, p0, Lcom/like/rear/StaticView;->picture:Landroid/widget/ImageView;

    int-to-float v0, v0

    sget-object v6, Lcom/like/rear/StaticView;->BOX:[F

    aget v6, v6, v7

    sub-float/2addr v6, v3

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v1, v1

    sget-object v7, Lcom/like/rear/StaticView;->BOX:[F

    aget v7, v7, v9

    sub-float/2addr v7, v4

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v9, Lcom/like/rear/StaticView;->BOX:[F

    aget v8, v9, v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    sub-float/2addr v8, v3

    mul-float/2addr v0, v8

    .line 677
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sget-object v3, Lcom/like/rear/StaticView;->BOX:[F

    aget v3, v3, v5

    sub-float/2addr v9, v3

    sub-float/2addr v9, v4

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 676
    invoke-virtual {v2, v6, v7, v0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 678
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    return-void

    .line 663
    :cond_3
    :goto_1
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->rearPicture(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method reload()V
    .locals 6

    .line 588
    iget-boolean v0, p0, Lcom/like/rear/StaticView;->green:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/like/rear/SideBackground;->BACKLIGHT:Lcom/like/rear/SideBackground;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/SideBackground;->selected(Landroid/content/Context;)Lcom/like/rear/SideBackground;

    move-result-object v0

    .line 589
    :goto_0
    iget-boolean v1, p0, Lcom/like/rear/StaticView;->green:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-static {v2, v1}, Lcom/like/rear/Backlight;->scene(ZZ)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 590
    :goto_1
    if-nez v1, :cond_2

    sget-object v3, Lcom/like/rear/SideBackground;->DEFAULT:Lcom/like/rear/SideBackground;

    if-eq v0, v3, :cond_2

    .line 591
    sget-object v0, Lcom/like/rear/SideBackground;->DEFAULT:Lcom/like/rear/SideBackground;

    .line 592
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 594
    :cond_2
    iput-object v0, p0, Lcom/like/rear/StaticView;->shown:Lcom/like/rear/SideBackground;

    .line 595
    iget-object v2, p0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v3, Lcom/like/rear/SideBackground;->BACKLIGHT:Lcom/like/rear/SideBackground;

    if-ne v0, v3, :cond_3

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_2

    :cond_3
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 596
    iget-object v2, p0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 597
    iget-object v1, p0, Lcom/like/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v2, Lcom/like/rear/SideBackground;->CUSTOM:Lcom/like/rear/SideBackground;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_4

    .line 598
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v4, 0x30000000

    const/high16 v5, -0x67000000

    filled-new-array {v5, v4, v5}, [I

    move-result-object v4

    invoke-direct {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_3

    :cond_4
    move-object v0, v3

    .line 597
    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 599
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->widgetHasPicture()Z

    move-result v0

    if-nez v0, :cond_6

    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    invoke-virtual {v0}, Lcom/like/rear/Panel;->carFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_5

    :cond_6
    :goto_4
    move-object v0, v3

    .line 600
    :goto_5
    if-nez v0, :cond_7

    move-object v0, v3

    goto :goto_6

    :cond_7
    invoke-direct {p0}, Lcom/like/rear/StaticView;->mirrored()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/like/rear/StaticView;->profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_6
    iput-object v0, p0, Lcom/like/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    .line 601
    iget-object v0, p0, Lcom/like/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8

    goto :goto_7

    :cond_8
    iget-object v0, p0, Lcom/like/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lcom/like/rear/StaticView;->green:Z

    invoke-static {v0, v1}, Lcom/like/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_7
    iput-object v3, p0, Lcom/like/rear/StaticView;->backlit:Landroid/graphics/Bitmap;

    .line 602
    invoke-direct {p0}, Lcom/like/rear/StaticView;->prepareOfficial()V

    .line 603
    invoke-direct {p0}, Lcom/like/rear/StaticView;->showProfile()V

    .line 604
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->placePicture()V

    .line 605
    invoke-direct {p0}, Lcom/like/rear/StaticView;->applyColors()V

    .line 606
    invoke-direct {p0}, Lcom/like/rear/StaticView;->layoutChrome()V

    .line 607
    invoke-direct {p0}, Lcom/like/rear/StaticView;->showHint()V

    .line 608
    return-void
.end method

.method setOfficialPicture(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 611
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 612
    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 613
    :cond_1
    iput-object p1, p0, Lcom/like/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    .line 614
    invoke-direct {p0}, Lcom/like/rear/StaticView;->prepareOfficial()V

    .line 615
    invoke-direct {p0}, Lcom/like/rear/StaticView;->showProfile()V

    .line 616
    invoke-virtual {p0}, Lcom/like/rear/StaticView;->placePicture()V

    .line 617
    invoke-direct {p0}, Lcom/like/rear/StaticView;->showHint()V

    .line 618
    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 3

    .line 885
    iget-object v0, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 886
    iget-object p1, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 887
    iget-object p1, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/like/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 888
    iget-object p1, p0, Lcom/like/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/like/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 889
    return-void
.end method

.method update(Lorg/json/JSONObject;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lcom/like/rear/CarWidgetButtons$Button;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 759
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->showReadings(Lorg/json/JSONObject;)V

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "readings"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/like/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    goto :goto_0

    .line 761
    :cond_0
    if-eqz p4, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, p1}, Lcom/like/rear/StaticView;->showReadings(Lorg/json/JSONObject;)V

    .line 762
    :cond_1
    iget-object p1, p0, Lcom/like/rear/StaticView;->panel:Lcom/like/rear/Panel;

    iget-boolean p1, p1, Lcom/like/rear/Panel;->chargePreview:Z

    if-eqz p1, :cond_2

    const-string p1, ""

    invoke-direct {p0, p1, v0}, Lcom/like/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 764
    :cond_2
    :goto_0
    iput-object p4, p0, Lcom/like/rear/StaticView;->problem:Ljava/lang/String;

    .line 765
    invoke-direct {p0, p2}, Lcom/like/rear/StaticView;->buildDock(Ljava/util/List;)V

    .line 766
    if-nez p3, :cond_3

    iget-object p1, p0, Lcom/like/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iput-object v0, p0, Lcom/like/rear/StaticView;->shownPrompt:Ljava/lang/String;

    goto :goto_1

    .line 767
    :cond_3
    invoke-direct {p0, p3}, Lcom/like/rear/StaticView;->answerForUser(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/like/rear/StaticView;->shownPrompt:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0, p3}, Lcom/like/rear/StaticView;->showPrompt(Ljava/lang/String;)V

    .line 768
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/like/rear/StaticView;->showHint()V

    .line 769
    return-void
.end method
