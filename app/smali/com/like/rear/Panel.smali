.class public Lcom/like/rear/Panel;
.super Landroid/app/Activity;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/like/rear/Panel$IntChange;
    }
.end annotation


# static fields
.field private static final BIND_REAR_WIDGET:I = 0x2c

.field private static final CONFIG_CAR_WIDGET:I = 0x2d

.field static final HALF_DPI:I = 0x103

.field static final HALF_H:I = 0x52c

.field static final HALF_W:I = 0x260

.field private static final HOME_WIDGET_HOST_ID:I = 0x4359

.field static final PICK_BACKGROUND:I = 0x2a

.field static final PICK_CAR:I = 0x29

.field static final PICK_PRESET:I = 0x2d

.field static final REAR_H:I = 0x23c

.field static final REAR_W:I = 0x388

.field private static final REAR_WIDGET_HOST_ID:I = 0x4358

.field private static final SHOP:Ljava/lang/String; = "https://wzyp.cn/shop/C6U21XEL"

.field private static final UNLOCKS:Ljava/lang/String;

.field private static final WIDGET_LOADING_MS:J = 0x3a98L

.field static active:Lcom/like/rear/Panel;


# instance fields
.field actionButton:Landroid/widget/TextView;

.field advancedBody:Landroid/widget/LinearLayout;

.field advancedScroll:Landroid/widget/ScrollView;

.field private allApps:Z

.field private final autoBound:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field autoProjected:Z

.field private volatile backgroundAllowed:Z

.field private backgroundBox:Landroid/widget/LinearLayout;

.field backgroundCard:Landroid/widget/LinearLayout;

.field backgroundRow:Landroid/widget/LinearLayout;

.field private backgroundsUnlocked:Z

.field private bindButton:Landroid/widget/TextView;

.field private bindingCarWidget:Z

.field body:Landroid/widget/LinearLayout;

.field private boxH:F

.field private boxW:F

.field private boxX:F

.field private boxY:F

.field private carBox:Landroid/widget/LinearLayout;

.field private carFacts:Landroid/widget/TextView;

.field private carNote:Landroid/widget/TextView;

.field private carRange:Landroid/widget/TextView;

.field private castBox:Landroid/widget/LinearLayout;

.field castClock:Lcom/like/rear/RearClock;

.field private final castDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private final castDisplayStates:[I

.field private castHint:Landroid/widget/TextView;

.field private catalogAt:J

.field chargePreview:Z

.field closed:Z

.field codes:Lcom/like/rear/ShellDisplay$Codes;

.field cropH:Landroid/widget/SeekBar;

.field cropValues:Landroid/widget/TextView;

.field cropW:Landroid/widget/SeekBar;

.field private cutH:I

.field private cutY:I

.field volatile debug:Lcom/like/rear/DebugLink;

.field debugButton:Landroid/widget/TextView;

.field private debugCharge:Ljava/lang/String;

.field diagText:Landroid/widget/TextView;

.field private framer:Lcom/like/rear/FramePicker;

.field private framingCover:Landroid/widget/TextView;

.field handler:Landroid/os/Handler;

.field height:I

.field private final hideCastHint:Ljava/lang/Runnable;

.field private final hideStatus:Ljava/lang/Runnable;

.field homeBody:Landroid/widget/LinearLayout;

.field homeDetail:Landroid/widget/TextView;

.field final homePoll:Ljava/lang/Runnable;

.field private homePolls:I

.field homePresetDetail:Landroid/widget/TextView;

.field homePresetName:Landroid/widget/TextView;

.field homeScroll:Landroid/widget/ScrollView;

.field homeState:Landroid/widget/TextView;

.field final inputs:Ljava/util/concurrent/ExecutorService;

.field private keeping:Ljava/lang/String;

.field lastFrame:Landroid/graphics/Bitmap;

.field left:F

.field private logoFirstTap:J

.field private logoTaps:I

.field private lookBox:Landroid/widget/LinearLayout;

.field private final makerAgain:Ljava/lang/Runnable;

.field private makerBox:Landroid/widget/LinearLayout;

.field private makerCard:Landroid/appwidget/AppWidgetHostView;

.field private makerFilled:Z

.field private makerHost:Landroid/appwidget/AppWidgetHost;

.field private makerOpen:Z

.field private makerRefused:Z

.field private makerSlot:Landroid/widget/FrameLayout;

.field private makerTries:I

.field mode:Ljava/lang/String;

.field mode3d:Landroid/widget/TextView;

.field modeNote:Landroid/widget/TextView;

.field modeStatic:Landroid/widget/TextView;

.field private officialControlDialog:Landroid/app/AlertDialog;

.field pageName:Ljava/lang/String;

.field pending:Landroid/view/Surface;

.field private pendingWidgetId:I

.field private permissionsAsked:Z

.field private pickAppH:F

.field private pickAppW:F

.field private pickAppX:F

.field private pickAppY:F

.field private pickApply:Landroid/widget/TextView;

.field private pickCancel:Landroid/widget/TextView;

.field private pickDownX:F

.field private pickDownY:F

.field private pickFit:F

.field private pickStart:Landroid/widget/TextView;

.field private picking:Z

.field private pinAsked:Z

.field private pinBox:Landroid/widget/LinearLayout;

.field private pinNote:Ljava/lang/String;

.field pinPad:Lcom/like/rear/PinPad;

.field pipe:Ljava/io/DataOutputStream;

.field prefs:Landroid/content/SharedPreferences;

.field preview:Landroid/widget/ImageView;

.field private quiet:Z

.field rear:Lcom/like/rear/Screen;

.field private volatile rearHomeRequested:Z

.field private rearWidgetCanvas:Landroid/widget/FrameLayout;

.field private rearWidgetHost:Landroid/appwidget/AppWidgetHost;

.field private rearWidgetView:Landroid/appwidget/AppWidgetHostView;

.field final refreshPreview:Ljava/lang/Runnable;

.field private refreshingCatalog:Z

.field private restarts:I

.field private restartsSince:J

.field private retrying:Z

.field running:Z

.field private saveH:I

.field private saveLeft:F

.field private saveScale:F

.field private saveTop:F

.field private saveW:I

.field private saver:Lcom/like/rear/CastSaver;

.field scale:F

.field settingsBody:Landroid/widget/LinearLayout;

.field settingsScroll:Landroid/widget/ScrollView;

.field private setupBody:Landroid/widget/LinearLayout;

.field private setupNoShortcut:Z

.field private setupNote:Ljava/lang/String;

.field private setupPicked:Z

.field private setupScroll:Landroid/widget/ScrollView;

.field private setupShown:Ljava/lang/String;

.field private shizukuLost:Z

.field shortcutButton:Landroid/widget/TextView;

.field shortcutPackage:Ljava/lang/String;

.field shown:Z

.field private shownCar:Ljava/lang/String;

.field private shownWidgetPhoto:Landroid/graphics/Bitmap;

.field sideScaleLabel:Landroid/widget/TextView;

.field volatile staging:Z

.field staticBox:Landroid/widget/LinearLayout;

.field staticView:Lcom/like/rear/StaticView;

.field private staticWidget:Landroid/appwidget/AppWidgetHostView;

.field private staticWidgetParent:Landroid/widget/FrameLayout;

.field status:Landroid/widget/TextView;

.field stopButton:Landroid/widget/TextView;

.field surface:Landroid/view/Surface;

.field top:F

.field private final touchLock:Lcom/like/rear/TouchLock;

.field touchStartX:F

.field touchStartY:F

.field tracking:Z

.field private trialShown:Ljava/lang/String;

.field ui:Lcom/like/rear/Ui;

.field private final unlockReceiver:Landroid/content/BroadcastReceiver;

.field private unlockRow:Landroid/widget/LinearLayout;

.field private unlockSheet:Landroid/app/Dialog;

.field private unlockShown:Ljava/lang/String;

.field private updateRequired:Z

.field values:Landroid/widget/TextView;

.field final vdpi:I

.field final vh:I

.field video:Lcom/like/rear/CastGpuView;

.field volatile virtual:Lcom/like/rear/ShellDisplay;

.field final vw:I

.field private final waker:Lcom/like/rear/WidgetWaker;

.field private final widgetButtons:Lcom/like/rear/CarWidgetButtons;

.field private widgetCache:Lcom/like/rear/CarWidgetCache;

.field private widgetCarPhoto:Landroid/widget/ImageView;

.field private widgetFit:F

.field private widgetGapSince:J

.field private widgetLast:Lorg/json/JSONObject;

.field private widgetMode:Z

.field private widgetSince:J

.field private final widgetStatePoll:Ljava/lang/Runnable;

.field private widgetX:F

.field private widgetY:F

.field private widgetZoom:F

.field width:I

.field private workAsked:Ljava/lang/String;

.field worker:Ljava/util/concurrent/ExecutorService;

.field zoomValue:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$DtOcZiYhhW-mYminI9Dv9hCOU5A(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->publishStaticState()V

    return-void
.end method

.method public static synthetic $r8$lambda$G9MDnnzHEsU7jS11m3AhsTfNIHY(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->syncTrial()V

    return-void
.end method

.method public static synthetic $r8$lambda$JZWGNheM0TvxU5Eak7CYHOD6XW0(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->openShortcutPermission()V

    return-void
.end method

.method public static synthetic $r8$lambda$K3Im87hRToIOOa2Bv1iZfNbzDYM(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildPin()V

    return-void
.end method

.method public static synthetic $r8$lambda$PBr0TWX9lYB9qmszLji6TpHoeqc(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->startRearGuard()V

    return-void
.end method

.method public static synthetic $r8$lambda$RzVs6XUBVo4qGXJU4F-Vm2hbzjM(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->pickCarWidget()V

    return-void
.end method

.method public static synthetic $r8$lambda$TSw_rD8JDv1hEUY4muf8Pm8Pa8s(Lcom/like/rear/Panel;)Z
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->askUnlockPin()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$k3cycQxaFw3xooOLTc6PLIfTkyk(Lcom/like/rear/Panel;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->castHint(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qV4ZLhsxBS8vH3-CHOx5F5FXO-o(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->setupShizuku()V

    return-void
.end method

.method public static synthetic $r8$lambda$rXk5P8nHcxpN3co73SuElXPwkYw(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->openShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcastDisplayStates(Lcom/like/rear/Panel;)[I
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->castDisplayStates:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcutH(Lcom/like/rear/Panel;)I
    .locals 0

    iget p0, p0, Lcom/like/rear/Panel;->cutH:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetframer(Lcom/like/rear/Panel;)Lcom/like/rear/FramePicker;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethideStatus(Lcom/like/rear/Panel;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->hideStatus:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethomePolls(Lcom/like/rear/Panel;)I
    .locals 0

    iget p0, p0, Lcom/like/rear/Panel;->homePolls:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpicking(Lcom/like/rear/Panel;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/like/rear/Panel;->picking:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrearHomeRequested(Lcom/like/rear/Panel;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrearWidgetCanvas(Lcom/like/rear/Panel;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->rearWidgetCanvas:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsaver(Lcom/like/rear/Panel;)Lcom/like/rear/CastSaver;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstaticWidget(Lcom/like/rear/Panel;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    iget-object p0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwidgetMode(Lcom/like/rear/Panel;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwidgetX(Lcom/like/rear/Panel;)F
    .locals 0

    iget p0, p0, Lcom/like/rear/Panel;->widgetX:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwidgetY(Lcom/like/rear/Panel;)F
    .locals 0

    iget p0, p0, Lcom/like/rear/Panel;->widgetY:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputcutH(Lcom/like/rear/Panel;I)V
    .locals 0

    iput p1, p0, Lcom/like/rear/Panel;->cutH:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcutY(Lcom/like/rear/Panel;I)V
    .locals 0

    iput p1, p0, Lcom/like/rear/Panel;->cutY:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhomePolls(Lcom/like/rear/Panel;I)V
    .locals 0

    iput p1, p0, Lcom/like/rear/Panel;->homePolls:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmakerFilled(Lcom/like/rear/Panel;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/like/rear/Panel;->makerFilled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwidgetX(Lcom/like/rear/Panel;F)V
    .locals 0

    iput p1, p0, Lcom/like/rear/Panel;->widgetX:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwidgetY(Lcom/like/rear/Panel;F)V
    .locals 0

    iput p1, p0, Lcom/like/rear/Panel;->widgetY:F

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyWidgetPlacement(Lcom/like/rear/Panel;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->applyWidgetPlacement(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcastDisplayState(Lcom/like/rear/Panel;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->castDisplayState(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mendFraming(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->endFraming()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlockRear(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->lockRear()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickTouch(Lcom/like/rear/Panel;Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/like/rear/Panel;->pickTouch(Landroid/view/View;Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpublishStaticState(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->publishStaticState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestoreAfterHome(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->restoreAfterHome()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRearGuard(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->startRearGuard()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwatchLicense(Lcom/like/rear/Panel;)V
    .locals 0

    invoke-direct {p0}, Lcom/like/rear/Panel;->watchLicense()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 19
    :try_start_0
    const-string v0, "Landroid/view/"

    const-string v1, "Landroid/window/"

    const-string v2, "Landroid/os/"

    const-string v3, "Landroid/hardware/display/"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lsposed/hiddenapibypass/HiddenApiBypass;->addHiddenApiExemptions([Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 21
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 696
    const-string v0, "\u3001"

    sget-object v1, Lcom/like/rear/UnlockPreviews;->ORDER:[Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/like/rear/Panel;->UNLOCKS:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    const-string v0, "home"

    iput-object v0, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    .line 44
    const/16 v0, 0x260

    iput v0, p0, Lcom/like/rear/Panel;->width:I

    const/16 v1, 0x23c

    iput v1, p0, Lcom/like/rear/Panel;->height:I

    .line 47
    iput v0, p0, Lcom/like/rear/Panel;->vw:I

    const/16 v0, 0x52c

    iput v0, p0, Lcom/like/rear/Panel;->vh:I

    const/16 v0, 0x103

    iput v0, p0, Lcom/like/rear/Panel;->vdpi:I

    .line 59
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    .line 65
    const/4 v0, 0x0

    filled-new-array {v0, v0}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->castDisplayStates:[I

    .line 66
    new-instance v1, Lcom/like/rear/Panel$1;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$1;-><init>(Lcom/like/rear/Panel;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->castDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 82
    new-instance v1, Lcom/like/rear/Panel$2;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$2;-><init>(Lcom/like/rear/Panel;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->unlockReceiver:Landroid/content/BroadcastReceiver;

    .line 94
    new-instance v1, Lcom/like/rear/TouchLock;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda97;

    invoke-direct {v2, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda97;-><init>(Lcom/like/rear/Panel;)V

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda98;

    invoke-direct {v3, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda98;-><init>(Lcom/like/rear/Panel;)V

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda99;

    invoke-direct {v4, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda99;-><init>(Lcom/like/rear/Panel;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/like/rear/TouchLock;-><init>(Ljava/util/function/BooleanSupplier;Ljava/util/function/BooleanSupplier;Ljava/util/function/Consumer;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    .line 108
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda100;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda100;-><init>(Lcom/like/rear/Panel;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->hideCastHint:Ljava/lang/Runnable;

    .line 440
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda101;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda101;-><init>(Lcom/like/rear/Panel;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->hideStatus:Ljava/lang/Runnable;

    .line 498
    new-instance v1, Lcom/like/rear/Panel$4;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$4;-><init>(Lcom/like/rear/Panel;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->homePoll:Ljava/lang/Runnable;

    .line 716
    const-string v1, ""

    iput-object v1, p0, Lcom/like/rear/Panel;->unlockShown:Ljava/lang/String;

    .line 776
    iput-object v1, p0, Lcom/like/rear/Panel;->trialShown:Ljava/lang/String;

    .line 1063
    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda102;

    invoke-direct {v2, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda102;-><init>(Lcom/like/rear/Panel;)V

    iput-object v2, p0, Lcom/like/rear/Panel;->makerAgain:Ljava/lang/Runnable;

    .line 1334
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/like/rear/Panel;->catalogAt:J

    .line 2367
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/like/rear/Panel;->widgetZoom:F

    iput v2, p0, Lcom/like/rear/Panel;->widgetFit:F

    .line 2386
    iput v0, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 2469
    new-instance v0, Lcom/like/rear/Panel$10;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$10;-><init>(Lcom/like/rear/Panel;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->widgetStatePoll:Ljava/lang/Runnable;

    .line 2477
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/like/rear/Panel;->autoBound:Ljava/util/Set;

    .line 2509
    iput-object v1, p0, Lcom/like/rear/Panel;->workAsked:Ljava/lang/String;

    .line 2614
    new-instance v0, Lcom/like/rear/CarWidgetButtons;

    invoke-direct {v0}, Lcom/like/rear/CarWidgetButtons;-><init>()V

    iput-object v0, p0, Lcom/like/rear/Panel;->widgetButtons:Lcom/like/rear/CarWidgetButtons;

    .line 2618
    new-instance v0, Lcom/like/rear/WidgetWaker;

    invoke-direct {v0, p0}, Lcom/like/rear/WidgetWaker;-><init>(Lcom/like/rear/Panel;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    .line 2773
    new-instance v0, Lcom/like/rear/Panel$12;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$12;-><init>(Lcom/like/rear/Panel;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    .line 2927
    const-wide/32 v2, -0x1d4c0

    iput-wide v2, p0, Lcom/like/rear/Panel;->restartsSince:J

    .line 2928
    iput-object v1, p0, Lcom/like/rear/Panel;->keeping:Ljava/lang/String;

    .line 2957
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private acceptWidgetBind(I)V
    .locals 7

    .line 2334
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    .line 2335
    iget-boolean v1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v1

    if-nez v1, :cond_0

    .line 2336
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    .line 2337
    const-string p1, "\u5c0f\u7ec4\u4ef6\u6765\u6e90\u4e0d\u5339\u914d\uff0c\u672a\u7ed1\u5b9a"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    .line 2338
    return-void

    .line 2340
    :cond_0
    iget-boolean v1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v1, :cond_1

    iget v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->widgetFeatures:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_1

    .line 2343
    :try_start_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v1

    const/16 v5, 0x2d

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Landroid/appwidget/AppWidgetHost;->startAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2344
    return-void

    .line 2345
    :catch_0
    move-exception v0

    .line 2346
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    .line 2347
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u5b98\u65b9\u914d\u7f6e\uff0c\u539f\u7ed1\u5b9a\u672a\u6539\u53d8"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    .line 2348
    return-void

    .line 2351
    :cond_1
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->completeRearWidgetBind(I)V

    .line 2352
    return-void
.end method

.method private actionFeedback(Ljava/lang/String;)V
    .locals 1

    .line 1619
    iget-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1620
    :cond_0
    return-void
.end method

.method private static appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;
    .locals 1

    .line 2853
    iget-object v0, p0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->nameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2854
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private appOptions(Landroid/widget/LinearLayout;ZLjava/util/function/Consumer;Ljava/lang/Runnable;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Lcom/like/rear/PresetStore$Preset;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 609
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 610
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "android.intent.category.LAUNCHER"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 611
    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 612
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 613
    nop

    .line 614
    iget-object v4, v0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v4}, Lcom/like/rear/PresetStore;->apps(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v6, v5

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v8, 0x8

    if-eqz v7, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/like/rear/PresetStore$Preset;

    .line 615
    iget-object v9, v7, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 616
    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 617
    const/4 v9, 0x1

    if-eqz p2, :cond_2

    iget-object v10, v7, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    move v10, v9

    goto :goto_2

    :cond_2
    move v10, v5

    :goto_2
    sget-boolean v11, Lcom/like/rear/License;->unlocked:Z

    if-nez v11, :cond_3

    iget-object v11, v7, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {v11}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_3

    :cond_3
    move v9, v5

    .line 618
    :goto_3
    iget-object v11, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v7}, Lcom/like/rear/Panel;->appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;

    move-result-object v12

    if-eqz v9, :cond_4

    const-string v13, "\u53ea\u652f\u6301 3D\uff0c\u9700\u8981\u6fc0\u6d3b\u5b8c\u6574\u7248"

    goto :goto_4

    :cond_4
    const-string v13, ""

    :goto_4
    new-instance v14, Lcom/like/rear/Panel$$ExternalSyntheticLambda117;

    move-object/from16 v15, p3

    invoke-direct {v14, v0, v9, v15, v7}, Lcom/like/rear/Panel$$ExternalSyntheticLambda117;-><init>(Lcom/like/rear/Panel;ZLjava/util/function/Consumer;Lcom/like/rear/PresetStore$Preset;)V

    invoke-virtual {v11, v12, v13, v10, v14}, Lcom/like/rear/Ui;->option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 622
    iget-object v9, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v9, v1, v7, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 623
    goto :goto_1

    .line 624
    :cond_5
    if-nez v6, :cond_6

    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v4, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v6, "\u624b\u673a\u4e0a\u6ca1\u6709\u627e\u5230\u652f\u6301\u7684\u8f66\u63a7\u5e94\u7528\uff0c\u8bf7\u5148\u5b89\u88c5\u5e76\u767b\u5f55\u3002"

    invoke-virtual {v4, v6}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v1, v4, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 625
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    return-void

    .line 626
    :cond_7
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-boolean v4, v0, Lcom/like/rear/Panel;->allApps:Z

    if-eqz v4, :cond_8

    const-string v4, "\u6536\u8d77"

    goto :goto_5

    :cond_8
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u67e5\u770b\u5176\u4ed6\u652f\u6301\u7684\u54c1\u724c\uff08"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\uff09"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_5
    const/high16 v6, 0x41600000    # 14.0f

    const v7, -0x72726e

    invoke-virtual {v2, v4, v6, v7}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 627
    const/16 v4, 0xc

    invoke-virtual {v0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {v0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 628
    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda118;

    move-object/from16 v6, p4

    invoke-direct {v4, v0, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda118;-><init>(Lcom/like/rear/Panel;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 629
    iget-object v4, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v6, 0x4

    invoke-virtual {v4, v1, v2, v6}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 630
    iget-boolean v2, v0, Lcom/like/rear/Panel;->allApps:Z

    if-nez v2, :cond_9

    return-void

    .line 631
    :cond_9
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/like/rear/PresetStore$Preset;

    .line 632
    iget-object v4, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v3}, Lcom/like/rear/Panel;->appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda119;

    invoke-direct {v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda119;-><init>()V

    const-string v7, "\u672a\u5b89\u88c5"

    invoke-virtual {v4, v3, v7, v5, v6}, Lcom/like/rear/Ui;->option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 633
    iget-object v4, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v4, v3, v5}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 634
    iget-object v4, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v4, v1, v3, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 635
    goto :goto_6

    .line 636
    :cond_a
    return-void
.end method

.method private applyDebugGeometry(Landroid/os/Bundle;)Z
    .locals 9

    .line 3502
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 3503
    :cond_0
    nop

    .line 3504
    const-string v1, "cropW"

    const-string v2, "cropWidth"

    const-string v3, "width"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v4

    const/16 v5, 0xa0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    .line 3505
    iget v4, p0, Lcom/like/rear/Panel;->width:I

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v4, v2}, Lcom/like/rear/Panel;->debugIntAny(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x388

    invoke-static {v2, v5, v3}, Lcom/like/rear/Panel;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/like/rear/Panel;->width:I

    .line 3506
    iget-object v2, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    iget v3, p0, Lcom/like/rear/Panel;->width:I

    sub-int/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3507
    :cond_1
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget v3, p0, Lcom/like/rear/Panel;->width:I

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3508
    move v1, v6

    goto :goto_0

    .line 3504
    :cond_2
    move v1, v0

    .line 3510
    :goto_0
    const-string v2, "cropH"

    const-string v3, "cropHeight"

    const-string v4, "height"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v7}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 3511
    iget v1, p0, Lcom/like/rear/Panel;->height:I

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v1, v3}, Lcom/like/rear/Panel;->debugIntAny(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v1

    const/16 v3, 0x23c

    invoke-static {v1, v5, v3}, Lcom/like/rear/Panel;->clampInt(III)I

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->height:I

    .line 3512
    iget-object v1, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    iget v3, p0, Lcom/like/rear/Panel;->height:I

    sub-int/2addr v3, v5

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3513
    :cond_3
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget v3, p0, Lcom/like/rear/Panel;->height:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3514
    move v1, v6

    .line 3516
    :cond_4
    const-string v2, "scale"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    const v5, 0x3e19999a    # 0.15f

    const/high16 v7, 0x42c80000    # 100.0f

    if-eqz v3, :cond_6

    .line 3517
    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    invoke-static {p1, v2, v1}, Lcom/like/rear/Panel;->debugFloat(Landroid/os/Bundle;Ljava/lang/String;F)F

    move-result v1

    .line 3518
    const/high16 v2, 0x40800000    # 4.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5

    div-float/2addr v1, v7

    .line 3519
    :cond_5
    invoke-static {v1, v5, v4}, Lcom/like/rear/Panel;->clampFloat(FFF)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->scale:F

    .line 3520
    nop

    .line 3521
    move v1, v6

    goto :goto_1

    :cond_6
    const-string v2, "zoom"

    const-string v3, "scalePct"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, v8}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 3522
    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v1, v7

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/like/rear/Panel;->debugFloatAny(Landroid/os/Bundle;F[Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v7

    invoke-static {v1, v5, v4}, Lcom/like/rear/Panel;->clampFloat(FFF)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->scale:F

    .line 3523
    move v1, v6

    .line 3525
    :cond_7
    :goto_1
    const-string v2, "left"

    const-string v3, "x"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 3526
    iget v1, p0, Lcom/like/rear/Panel;->left:F

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/like/rear/Panel;->debugFloatAny(Landroid/os/Bundle;F[Ljava/lang/String;)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->left:F

    .line 3527
    move v1, v6

    .line 3529
    :cond_8
    const-string v2, "top"

    const-string v3, "y"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 3530
    iget v1, p0, Lcom/like/rear/Panel;->top:F

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/like/rear/Panel;->debugFloatAny(Landroid/os/Bundle;F[Ljava/lang/String;)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->top:F

    .line 3531
    move v1, v6

    .line 3533
    :cond_9
    const-string v2, "cutY"

    const-string v3, "cutH"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 3534
    iget v1, p0, Lcom/like/rear/Panel;->cutH:I

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v1, v3}, Lcom/like/rear/Panel;->debugIntAny(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result v1

    const/16 v3, 0x296

    invoke-static {v1, v0, v3}, Lcom/like/rear/Panel;->clampInt(III)I

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->cutH:I

    .line 3535
    iget v1, p0, Lcom/like/rear/Panel;->cutY:I

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/like/rear/Panel;->debugIntAny(Landroid/os/Bundle;I[Ljava/lang/String;)I

    move-result p1

    iget v1, p0, Lcom/like/rear/Panel;->cutH:I

    rsub-int v1, v1, 0x52c

    invoke-static {p1, v0, v1}, Lcom/like/rear/Panel;->clampInt(III)I

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->cutY:I

    .line 3536
    goto :goto_2

    .line 3533
    :cond_a
    move v6, v1

    .line 3538
    :goto_2
    if-eqz v6, :cond_b

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 3539
    :cond_b
    return v6
.end method

.method private applyFrameSelect()V
    .locals 6

    .line 2052
    iget-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    if-nez v0, :cond_0

    return-void

    .line 2054
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->boxW:F

    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/like/rear/Panel;->boxH:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/like/rear/Panel;->boxX:F

    iget v1, p0, Lcom/like/rear/Panel;->pickAppX:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/like/rear/Panel;->pickFit:F

    div-float/2addr v0, v1

    iget v1, p0, Lcom/like/rear/Panel;->boxY:F

    iget v2, p0, Lcom/like/rear/Panel;->pickAppY:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/like/rear/Panel;->pickFit:F

    div-float/2addr v1, v2

    iget v2, p0, Lcom/like/rear/Panel;->boxW:F

    iget v3, p0, Lcom/like/rear/Panel;->pickFit:F

    div-float/2addr v2, v3

    iget v3, p0, Lcom/like/rear/Panel;->boxH:F

    iget v4, p0, Lcom/like/rear/Panel;->pickFit:F

    div-float/2addr v3, v4

    goto :goto_0

    .line 2055
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    .line 2056
    :goto_0
    iget v4, p0, Lcom/like/rear/Panel;->saveW:I

    iput v4, p0, Lcom/like/rear/Panel;->width:I

    iget v4, p0, Lcom/like/rear/Panel;->saveH:I

    iput v4, p0, Lcom/like/rear/Panel;->height:I

    .line 2057
    iget v4, p0, Lcom/like/rear/Panel;->width:I

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget v5, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v5, v5

    div-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Lcom/like/rear/Panel;->scale:F

    .line 2058
    iget v4, p0, Lcom/like/rear/Panel;->width:I

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    div-float/2addr v2, v5

    add-float/2addr v0, v2

    iget v2, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v0, v2

    sub-float/2addr v4, v0

    iput v4, p0, Lcom/like/rear/Panel;->left:F

    .line 2059
    iget v0, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v0, v0

    div-float/2addr v0, v5

    div-float/2addr v3, v5

    add-float/2addr v1, v3

    iget v2, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    .line 2060
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    .line 2061
    iget-object v0, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/like/rear/Panel;->width:I

    add-int/lit16 v1, v1, -0xa0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2062
    :cond_2
    iget-object v0, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/like/rear/Panel;->height:I

    add-int/lit16 v1, v1, -0xa0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2063
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyCrop()V

    .line 2064
    invoke-direct {p0}, Lcom/like/rear/Panel;->endPicking()V

    .line 2065
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u6846\u9009\u53d6\u666f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2066
    return-void
.end method

.method private applyWidgetPlacement(Z)V
    .locals 5

    .line 2370
    iget-object v0, p0, Lcom/like/rear/Panel;->rearWidgetView:Landroid/appwidget/AppWidgetHostView;

    .line 2371
    if-nez v0, :cond_0

    return-void

    .line 2372
    :cond_0
    const/high16 v1, 0x43e20000    # 452.0f

    iget v2, p0, Lcom/like/rear/Panel;->widgetX:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, -0x3c1e0000    # -452.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->widgetX:F

    .line 2373
    const/high16 v1, 0x438f0000    # 286.0f

    iget v2, p0, Lcom/like/rear/Panel;->widgetY:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, -0x3c710000    # -286.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->widgetY:F

    .line 2374
    iget v1, p0, Lcom/like/rear/Panel;->widgetX:F

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetHostView;->setTranslationX(F)V

    .line 2375
    iget v1, p0, Lcom/like/rear/Panel;->widgetY:F

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetHostView;->setTranslationY(F)V

    .line 2376
    iget v1, p0, Lcom/like/rear/Panel;->widgetFit:F

    iget v2, p0, Lcom/like/rear/Panel;->widgetZoom:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetHostView;->setScaleX(F)V

    .line 2377
    iget v1, p0, Lcom/like/rear/Panel;->widgetFit:F

    iget v2, p0, Lcom/like/rear/Panel;->widgetZoom:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetHostView;->setScaleY(F)V

    .line 2378
    iget-object v0, p0, Lcom/like/rear/Panel;->zoomValue:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->zoomValue:Landroid/widget/TextView;

    iget v1, p0, Lcom/like/rear/Panel;->widgetZoom:F

    invoke-static {v1}, Lcom/like/rear/Panel;->percent(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2379
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->values:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->values:Landroid/widget/TextView;

    iget v1, p0, Lcom/like/rear/Panel;->widgetX:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p0, Lcom/like/rear/Panel;->widgetY:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c0f\u7ec4\u4ef6  X "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "   Y "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2380
    :cond_2
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "widgetX"

    iget v1, p0, Lcom/like/rear/Panel;->widgetX:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "widgetY"

    iget v1, p0, Lcom/like/rear/Panel;->widgetY:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/like/rear/Panel;->widgetZoom:F

    .line 2381
    const-string v1, "widgetZoom"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2382
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 2383
    return-void
.end method

.method private askUnlockPin()Z
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/like/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    if-nez v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    iget-object v1, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda37;

    invoke-direct {v2, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda37;-><init>(Lcom/like/rear/TouchLock;)V

    invoke-virtual {v0, v2}, Lcom/like/rear/PinPad;->ask(Ljava/lang/Runnable;)V

    .line 99
    const/4 v0, 0x1

    return v0

    .line 97
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private attachRearWidget(Lcom/like/rear/Screen;Landroid/widget/FrameLayout;)V
    .locals 8

    .line 2659
    iput-object p2, p0, Lcom/like/rear/Panel;->rearWidgetCanvas:Landroid/widget/FrameLayout;

    .line 2660
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2661
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2662
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "rearWidgetId"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 2663
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 2664
    if-nez v1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string p2, "\u8bf7\u91cd\u65b0\u9009\u62e9\u5c0f\u7ec4\u4ef6"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2665
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v2

    .line 2666
    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHost;->startListening()V

    .line 2667
    invoke-virtual {v2, p1, v0, v1}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v7

    .line 2668
    iput-object v7, p0, Lcom/like/rear/Panel;->rearWidgetView:Landroid/appwidget/AppWidgetHostView;

    .line 2669
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "widgetX"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->widgetX:F

    .line 2670
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "widgetY"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->widgetY:F

    .line 2671
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "widgetZoom"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->widgetZoom:F

    .line 2672
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/16 v3, 0x11

    const/4 v4, -0x1

    invoke-direct {v0, v4, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, v7, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2673
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda27;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, v1

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/like/rear/Panel$$ExternalSyntheticLambda27;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/Screen;Landroid/appwidget/AppWidgetProviderInfo;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHostView;)V

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 2692
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u80cc\u5c4f\u5c0f\u7ec4\u4ef6 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2693
    return-void
.end method

.method private autoBindCarWidget()V
    .locals 7

    .line 2480
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    .line 2481
    iget-boolean v1, p0, Lcom/like/rear/Panel;->shown:Z

    if-eqz v1, :cond_6

    if-eqz v0, :cond_6

    iget v1, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    if-gtz v1, :cond_6

    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v1

    if-gtz v1, :cond_6

    iget-object v1, p0, Lcom/like/rear/Panel;->autoBound:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 2482
    :cond_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 2483
    invoke-virtual {v1}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/appwidget/AppWidgetProviderInfo;

    .line 2484
    iget-object v4, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v3}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 2485
    :cond_2
    iget-object v2, v3, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v2, :cond_3

    iget v2, v3, Landroid/appwidget/AppWidgetProviderInfo;->widgetFeatures:I

    and-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_3

    return-void

    .line 2486
    :cond_3
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v2

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v2

    .line 2487
    invoke-virtual {v3}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v4

    iget-object v5, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result v1

    .line 2488
    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "auto bind "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LinxWidget"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2489
    if-eqz v1, :cond_4

    .line 2490
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {v0}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2491
    const-string v0, "\u5df2\u7ed1\u5b9a\uff0c\u6295\u5c4f\u540e\u663e\u793a\u8f66\u51b5\u3002"

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    goto :goto_1

    .line 2493
    :cond_4
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 2494
    :goto_1
    return-void

    .line 2496
    :cond_5
    return-void

    .line 2481
    :cond_6
    :goto_2
    return-void
.end method

.method private awaitFraming(I)V
    .locals 4

    .line 3443
    iget-object v0, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 3444
    :cond_0
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->frame()V

    return-void

    .line 3445
    :cond_1
    if-lez p1, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda14;-><init>(Lcom/like/rear/Panel;I)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 3446
    :cond_2
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v0, "\u8bf7\u5148\u7528 3D \u6295\u5c4f\uff0c\u518d\u60ac\u6d6e\u53d6\u666f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3447
    :goto_0
    return-void

    .line 3443
    :cond_3
    :goto_1
    return-void
.end method

.method private backgroundTile(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/ImageView;
    .locals 7

    .line 1802
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    const/16 v4, 0x68

    const/16 v5, 0x42

    const-string v2, "\u80cc\u666f\uff1a"

    move-object v0, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/like/rear/Panel;->tile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageView;

    move-result-object p1

    return-object p1
.end method

.method private backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 910
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 911
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0x121217

    invoke-virtual {v2, p2, v3, v4}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 912
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x72726e

    invoke-virtual {v2, p3, v3, v4}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    :cond_0
    iget-object p3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p3, v2}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 914
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 915
    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    iput v3, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 916
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda112;

    invoke-direct {v4, p5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda112;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {v3, p4, p2, v4}, Lcom/like/rear/Ui;->toggle(ZLjava/lang/String;Lcom/like/rear/Ui$Toggle$Listener;)Lcom/like/rear/Ui$Toggle;

    move-result-object p2

    .line 917
    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    new-instance p3, Lcom/like/rear/Panel$$ExternalSyntheticLambda113;

    invoke-direct {p3, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda113;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 919
    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p2, p1, v0, v2}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 920
    return-void
.end method

.method private backgroundToggles(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 898
    invoke-static {p0}, Lcom/like/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda66;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda66;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u540e\u53f0\u4fdd\u6d3b"

    const-string v3, "\u5173\u95ed DriveDeck \u540e\u7ee7\u7eed\u6295\u5c4f"

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 904
    invoke-static {p0}, Lcom/like/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v10

    new-instance v11, Lcom/like/rear/Panel$$ExternalSyntheticLambda67;

    invoke-direct {v11, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda67;-><init>(Lcom/like/rear/Panel;)V

    const-string v8, "\u5728\u6700\u8fd1\u4efb\u52a1\u4e2d\u9690\u85cf"

    const-string v9, ""

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 908
    return-void
.end method

.method private bindRearWidget(Landroid/appwidget/AppWidgetProviderInfo;)V
    .locals 5

    .line 2418
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 2419
    iget-boolean v1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    if-eqz v1, :cond_0

    iget-object v1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "rearWidgetId"

    .line 2420
    :goto_0
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2421
    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    .line 2422
    if-eqz v2, :cond_2

    iget-object v2, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v4, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v2, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2423
    iget-boolean p1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    if-eqz p1, :cond_1

    iput-boolean v3, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    const-string p1, "\u5df2\u7ed1\u5b9a\uff0c\u6295\u5c4f\u540e\u663e\u793a\u8f66\u51b5\u3002"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    goto :goto_1

    .line 2424
    :cond_1
    invoke-direct {p0, v1}, Lcom/like/rear/Panel;->showRearWidget(I)V

    .line 2425
    :goto_1
    return-void

    .line 2427
    :cond_2
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v1

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v1

    .line 2428
    iput v1, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 2429
    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v2

    iget-object v3, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2430
    invoke-direct {p0, v1}, Lcom/like/rear/Panel;->acceptWidgetBind(I)V

    .line 2431
    return-void

    .line 2433
    :cond_3
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.appwidget.action.APPWIDGET_BIND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2434
    const-string v2, "appWidgetId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iget-object v2, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    .line 2435
    const-string v3, "appWidgetProvider"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 2436
    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p1

    const-string v2, "appWidgetProviderProfile"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    .line 2437
    const/16 v0, 0x2c

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lcom/like/rear/Panel;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2442
    goto :goto_2

    .line 2438
    :catch_0
    move-exception p1

    .line 2439
    invoke-direct {p0, v1}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    .line 2440
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v0, "\u7cfb\u7edf\u672a\u63d0\u4f9b\u5c0f\u7ec4\u4ef6\u7ed1\u5b9a\u754c\u9762"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2441
    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    .line 2443
    :goto_2
    return-void
.end method

.method private buildBackground()V
    .locals 6

    .line 824
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    const/4 v1, -0x2

    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 825
    iget-object v0, p0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    .line 827
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x72726e

    const-string v5, "\u7531 LIKE\u51fa\u53d1 \u5f00\u53d1"

    invoke-virtual {v0, v5, v3, v4}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 828
    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 829
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 830
    const/16 v4, 0x14

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 831
    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 832
    iget-object v4, p0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 834
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 835
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->backgroundToggles(Landroid/widget/LinearLayout;)V

    .line 836
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/like/rear/Panel;->flush(Landroid/widget/LinearLayout;)V

    .line 837
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    .line 838
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildPin()V

    .line 840
    return-void
.end method

.method private buildCar(Landroid/widget/LinearLayout;)V
    .locals 6

    .line 445
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    .line 446
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v1, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-virtual {v0, p1, v1, v2}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 447
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 448
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v3, ""

    const/high16 v4, 0x42000000    # 32.0f

    const v5, -0x121217

    invoke-virtual {v1, v3, v4, v5}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->carRange:Landroid/widget/TextView;

    .line 449
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v1, v3, v4, v5}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->carFacts:Landroid/widget/TextView;

    .line 450
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x72726e

    invoke-virtual {v1, v3, v4, v5}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->carNote:Landroid/widget/TextView;

    .line 451
    iget-object v1, p0, Lcom/like/rear/Panel;->carRange:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 452
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, p0, Lcom/like/rear/Panel;->carFacts:Landroid/widget/TextView;

    const/4 v4, 0x2

    invoke-virtual {v1, v0, v3, v4}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 453
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, p0, Lcom/like/rear/Panel;->carNote:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-virtual {v1, v0, v3, v4}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 454
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    .line 456
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 457
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    const-string v1, "\u8f66\u56fe"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 458
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 459
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x96

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    const/16 v4, 0x5c

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    iget-object v0, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda59;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda59;-><init>(Lcom/like/rear/Panel;)V

    const-string v1, "\u7ed1\u5b9a\u5c0f\u7ec4\u4ef6"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v3, v4, v0}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/like/rear/Panel;->bindButton:Landroid/widget/TextView;

    .line 462
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v0, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/like/rear/Panel;->bindButton:Landroid/widget/TextView;

    invoke-virtual {p1, v0, v1, v2}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 463
    return-void
.end method

.method private buildCastBox()V
    .locals 8

    .line 3191
    iget-object v6, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3192
    iget-object v0, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    .line 3193
    iget-object v0, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3199
    invoke-virtual {p0}, Lcom/like/rear/Panel;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda54;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u6dfb\u52a0\u5230\u684c\u9762"

    invoke-virtual {p0, v0, v2, v1}, Lcom/like/rear/Panel;->rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    .line 3200
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x72726e

    const-string v5, "\u5728\u4e3b\u5c4f\u8bf7\u7528\u8fd9\u4e2a\u5feb\u6377\u65b9\u5f0f\u6253\u5f00\u5e94\u7528\uff0c\u907f\u514d\u548c\u80cc\u5c4f\u62a2\u753b\u9762\u3002"

    invoke-virtual {v2, v5, v3, v4}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v3}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 3201
    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "touchLock"

    const/4 v7, 0x1

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda55;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda55;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u9632\u8bef\u89e6"

    const-string v3, "\u957f\u6309\u80cc\u5c4f\u89e3\u9501\u540e\u624d\u80fd\u64cd\u4f5c"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 3205
    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "saverRest"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda56;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda56;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u95f2\u7f6e\u65f6\u5b9a\u683c\u753b\u9762"

    const-string v3, "30 \u79d2\u4e0d\u78b0\u5c31\u505c\u6b62\u6e32\u67d3\uff0c\u78b0\u4e00\u4e0b\u6062\u590d"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 3209
    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "saver30"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda57;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda57;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u9650\u5236\u4e3a 30 \u5e27"

    const-string v3, "\u66f4\u7701\u7535\uff1b\u5207\u6362\u65f6\u4f1a\u91cd\u65b0\u6295\u5c4f"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 3213
    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 3214
    const-string v2, "saverLow"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda58;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda58;-><init>(Lcom/like/rear/Panel;)V

    .line 3213
    const-string v2, "\u4f4e\u7535\u91cf\u8f6c\u9759\u6001"

    const-string v3, "\u4f4e\u4e8e 20% \u65f6\u6539\u7528\u9759\u6001\uff0c\u5145\u7535\u540e\u6062\u590d"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 3215
    iget-object v0, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/like/rear/Panel;->flush(Landroid/widget/LinearLayout;)V

    .line 3216
    iput-object v6, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3217
    iget-object v0, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3218
    return-void
.end method

.method private buildFreeBackgrounds()V
    .locals 1

    .line 1738
    iget-object v0, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    .line 1739
    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildBackgrounds()V

    .line 1740
    iget-object v0, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/like/rear/Panel;->flush(Landroid/widget/LinearLayout;)V

    .line 1741
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->fillBackgrounds()V

    .line 1742
    :cond_0
    return-void
.end method

.method private buildMakerCard()V
    .locals 6

    .line 967
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    .line 968
    iput-object v0, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    .line 969
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->makerRefused:Z

    .line 970
    sget-boolean v1, Lcom/like/rear/License;->unlocked:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 971
    :cond_0
    iget-object v1, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    .line 972
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 973
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0x121217

    const-string v5, "\u5b98\u65b9\u5361\u7247"

    invoke-virtual {v2, v5, v3, v4}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 974
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-boolean v3, p0, Lcom/like/rear/Panel;->makerOpen:Z

    if-eqz v3, :cond_1

    const-string v3, "\u6536\u8d77"

    goto :goto_0

    :cond_1
    const-string v3, "\u5c55\u5f00"

    :goto_0
    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x72726e

    invoke-virtual {v2, v3, v4, v5}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 975
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 976
    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {v1, v0, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 977
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda60;

    invoke-direct {v0, p0, v2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda60;-><init>(Lcom/like/rear/Panel;Landroid/widget/TextView;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 982
    iget-object v0, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    .line 984
    iget-object v0, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setFilterTouchesWhenObscured(Z)V

    .line 985
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v1, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    const/16 v3, 0xc

    invoke-virtual {v0, v1, v2, v3}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 986
    iget-object v0, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 987
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 988
    return-void

    .line 970
    :cond_2
    :goto_1
    return-void
.end method

.method private buildPin()V
    .locals 14

    .line 847
    iget-object v0, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 848
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 849
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/like/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result v0

    .line 850
    iget-object v2, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda75;

    invoke-direct {v6, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda75;-><init>(Lcom/like/rear/Panel;)V

    const-string v3, "\u64cd\u4f5c\u5bc6\u7801"

    const-string v4, ""

    move-object v1, p0

    move v5, v0

    invoke-direct/range {v1 .. v6}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 854
    if-nez v0, :cond_1

    return-void

    .line 855
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pinKeep"

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 856
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 857
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v4, "\u8f93\u5bf9\u540e\u514d\u5bc6"

    const v5, -0x72726e

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v3, v4, v6, v5}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v4, "\u4fee\u6539\u5bc6\u7801"

    const v7, -0x121217

    invoke-virtual {v3, v4, v6, v7}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 859
    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v3, v4, v7, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 860
    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda76;

    invoke-direct {v4, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda76;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 861
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 862
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v4, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v1, v6}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 863
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 864
    const/16 v3, 0x1e

    const/4 v4, 0x1

    filled-new-array {v9, v4, v2, v3}, [I

    move-result-object v2

    move v3, v9

    :goto_0
    const/4 v7, 0x4

    if-ge v3, v7, :cond_5

    aget v7, v2, v3

    .line 865
    iget-object v8, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v8, v5}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 866
    if-lez v7, :cond_2

    invoke-virtual {p0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 867
    :cond_2
    iget-object v10, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-nez v7, :cond_3

    const-string v11, "\u6bcf\u6b21"

    goto :goto_1

    :cond_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u5206\u949f"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_1
    if-ne v7, v0, :cond_4

    move v12, v4

    goto :goto_2

    :cond_4
    move v12, v9

    :goto_2
    new-instance v13, Lcom/like/rear/Panel$$ExternalSyntheticLambda77;

    invoke-direct {v13, p0, v7}, Lcom/like/rear/Panel$$ExternalSyntheticLambda77;-><init>(Lcom/like/rear/Panel;I)V

    const/4 v7, 0x0

    invoke-virtual {v10, v11, v12, v7, v13}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v7

    .line 873
    invoke-virtual {v7, v9, v9, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 874
    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 875
    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 864
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 877
    :cond_5
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, p0, Lcom/like/rear/Panel;->pinBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 878
    return-void
.end method

.method private buildSetup()V
    .locals 17

    .line 531
    move-object/from16 v6, p0

    iget-object v0, v6, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->setup(Landroid/app/Activity;)V

    return-void

    .line 532
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/like/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v7

    invoke-static {}, Lcom/like/rear/Shizuku;->alive()Z

    move-result v8

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v9

    .line 533
    iget-boolean v0, v6, Lcom/like/rear/Panel;->setupPicked:Z

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v1

    iget-object v1, v1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object v2, v6, Lcom/like/rear/Panel;->setupNote:Ljava/lang/String;

    iget-boolean v3, v6, Lcom/like/rear/Panel;->setupPicked:Z

    const/4 v11, 0x0

    if-eqz v3, :cond_1

    .line 534
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lcom/like/rear/Panel;->shortcutPinned(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v11

    :goto_0
    sget-boolean v4, Lcom/like/rear/License;->unlocked:Z

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v5

    iget-boolean v12, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    iget-boolean v13, v6, Lcom/like/rear/Panel;->pinAsked:Z

    iget-object v14, v6, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v10, "|"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 535
    iget-object v1, v6, Lcom/like/rear/Panel;->setupShown:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v6, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lez v1, :cond_2

    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->setup(Landroid/app/Activity;)V

    return-void

    .line 536
    :cond_2
    iput-object v0, v6, Lcom/like/rear/Panel;->setupShown:Ljava/lang/String;

    .line 537
    iget-object v0, v6, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 538
    iget-object v0, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v1, 0x41e00000    # 28.0f

    const v2, -0x121217

    const-string v3, "\u5f00\u59cb\u4f7f\u7528"

    invoke-virtual {v0, v3, v1, v2}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 539
    const/16 v10, 0x12

    invoke-virtual {v6, v10}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    const/4 v12, 0x4

    invoke-virtual {v6, v12}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-virtual {v0, v11, v1, v11, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 540
    iget-object v1, v6, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 542
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->givePermissions()V

    .line 543
    if-eqz v9, :cond_3

    const-string v0, "\u5df2\u6388\u6743"

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_3
    if-nez v7, :cond_4

    const-string v0, "\u672a\u5b89\u88c5"

    goto :goto_1

    :cond_4
    if-eqz v8, :cond_5

    const-string v0, "\u672a\u6388\u6743"

    goto :goto_1

    :cond_5
    const-string v0, "\u672a\u542f\u52a8"

    goto :goto_1

    :goto_2
    const/4 v5, 0x1

    const-string v1, "1"

    const-string v2, "\u6388\u6743 Shizuku"

    move-object/from16 v0, p0

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->setupStep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 544
    const/16 v13, 0xe

    const/4 v14, 0x0

    if-nez v9, :cond_a

    .line 545
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-nez v7, :cond_6

    const-string v2, "DriveDeck \u901a\u8fc7 Shizuku \u628a\u5e94\u7528\u653e\u5230\u80cc\u5c4f\u3002"

    goto :goto_3

    :cond_6
    if-eqz v8, :cond_7

    const-string v2, "\u5728\u5f39\u7a97\u91cc\u9009\u300c\u59cb\u7ec8\u5141\u8bb8\u300d\u3002"

    goto :goto_3

    :cond_7
    const-string v2, "\u6253\u5f00 Shizuku\uff0c\u6309\u91cc\u9762\u7684\u8bf4\u660e\u542f\u52a8\u670d\u52a1\u3002"

    :goto_3
    invoke-virtual {v1, v2}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-nez v7, :cond_8

    const-string v2, "\u4e0b\u8f7d Shizuku"

    goto :goto_4

    :cond_8
    if-eqz v8, :cond_9

    const-string v2, "\u6388\u6743"

    goto :goto_4

    :cond_9
    const-string v2, "\u6253\u5f00 Shizuku"

    :goto_4
    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda80;

    invoke-direct {v3, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda80;-><init>(Lcom/like/rear/Panel;)V

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4, v14, v3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 547
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v0, v1, v13}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 549
    :cond_a
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-eqz v9, :cond_b

    const-string v3, "\u9700\u8981\u7684\u6743\u9650\u5df2\u901a\u8fc7 Shizuku \u81ea\u52a8\u5f00\u542f\uff0c\u4e0d\u7528\u518d\u53bb\u8bbe\u7f6e\u91cc\u627e\u3002"

    goto :goto_5

    .line 550
    :cond_b
    const-string v3, "\u6388\u6743\u540e\u4f1a\u81ea\u52a8\u5f00\u542f\u9700\u8981\u7684\u6743\u9650\uff1a\u684c\u9762\u5feb\u6377\u65b9\u5f0f\u3001\u9501\u5c4f\u663e\u793a\u3001\u540e\u53f0\u5f39\u51fa\u754c\u9762\u548c\u60ac\u6d6e\u7a97\u3002"

    .line 549
    :goto_5
    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v7, 0x8

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 551
    iget-object v1, v6, Lcom/like/rear/Panel;->setupNote:Ljava/lang/String;

    if-eqz v1, :cond_c

    if-nez v9, :cond_c

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, v6, Lcom/like/rear/Panel;->setupNote:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 553
    :cond_c
    iget-boolean v0, v6, Lcom/like/rear/Panel;->setupPicked:Z

    const-string v8, ""

    if-eqz v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    move-object v3, v0

    goto :goto_6

    :cond_d
    move-object v3, v8

    :goto_6
    iget-boolean v4, v6, Lcom/like/rear/Panel;->setupPicked:Z

    const-string v1, "2"

    const-string v2, "\u9009\u62e9\u5e94\u7528"

    move-object/from16 v0, p0

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->setupStep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 554
    if-eqz v9, :cond_e

    iget-boolean v1, v6, Lcom/like/rear/Panel;->setupPicked:Z

    if-eqz v1, :cond_e

    .line 555
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda82;

    invoke-direct {v4}, Lcom/like/rear/Panel$$ExternalSyntheticLambda82;-><init>()V

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v8, v5, v4}, Lcom/like/rear/Ui;->option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 556
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x72726e

    const-string v4, "\u91cd\u65b0\u9009\u62e9"

    invoke-virtual {v1, v4, v2, v3}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 557
    const/16 v2, 0xc

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-virtual {v6, v7}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {v1, v11, v2, v11, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 558
    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda83;

    invoke-direct {v2, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda83;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 559
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v0, v1, v12}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 560
    goto :goto_7

    :cond_e
    if-eqz v9, :cond_f

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda84;

    invoke-direct {v1, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda84;-><init>(Lcom/like/rear/Panel;)V

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda85;

    invoke-direct {v2, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda85;-><init>(Lcom/like/rear/Panel;)V

    invoke-direct {v6, v0, v11, v1, v2}, Lcom/like/rear/Panel;->appOptions(Landroid/widget/LinearLayout;ZLjava/util/function/Consumer;Ljava/lang/Runnable;)V

    .line 569
    :cond_f
    :goto_7
    if-eqz v9, :cond_10

    iget-boolean v0, v6, Lcom/like/rear/Panel;->setupPicked:Z

    if-eqz v0, :cond_10

    const/4 v9, 0x1

    goto :goto_8

    :cond_10
    move v9, v11

    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v12

    .line 570
    if-eqz v9, :cond_12

    if-eqz v12, :cond_11

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v0

    if-lez v0, :cond_12

    goto :goto_9

    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/like/rear/Panel;->shortcutPinned(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    :goto_9
    const/4 v15, 0x1

    goto :goto_a

    :cond_12
    move v15, v11

    .line 572
    :goto_a
    if-eqz v9, :cond_14

    if-eqz v12, :cond_13

    if-nez v15, :cond_14

    :cond_13
    const/16 v16, 0x1

    goto :goto_b

    :cond_14
    move/from16 v16, v11

    .line 573
    :goto_b
    if-eqz v16, :cond_18

    if-eqz v12, :cond_15

    const-string v0, "\u7ed1\u5b9a\u5b98\u65b9\u5c0f\u7ec4\u4ef6"

    goto :goto_c

    :cond_15
    const-string v0, "\u521b\u5efa\u684c\u9762\u5feb\u6377\u65b9\u5f0f"

    :goto_c
    move-object v2, v0

    if-eqz v15, :cond_16

    const-string v0, "\u5df2\u521b\u5efa"

    :goto_d
    move-object v3, v0

    goto :goto_e

    :cond_16
    iget-boolean v0, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    if-eqz v0, :cond_17

    const-string v0, "\u5df2\u8df3\u8fc7"

    goto :goto_d

    :cond_17
    move-object v3, v8

    :goto_e
    const/4 v5, 0x1

    const-string v1, "3"

    move-object/from16 v0, p0

    move v4, v15

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->setupStep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/LinearLayout;

    move-result-object v0

    goto :goto_f

    :cond_18
    move-object v0, v14

    .line 574
    :goto_f
    if-eqz v16, :cond_1a

    if-eqz v12, :cond_1a

    .line 575
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lcom/like/rear/Panel;->shortcutLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6ca1\u80fd\u81ea\u52a8\u7ed1\u5b9a\u300c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u300d\u7684\u684c\u9762\u5c0f\u7ec4\u4ef6\uff0c\u8bf7\u624b\u52a8\u7ed1\u5b9a\u4e00\u6b21\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 577
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-boolean v3, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda59;

    invoke-direct {v4, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda59;-><init>(Lcom/like/rear/Panel;)V

    const-string v5, "\u7ed1\u5b9a\u5c0f\u7ec4\u4ef6"

    invoke-virtual {v2, v5, v3, v14, v4}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v13}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 578
    iget-object v1, v6, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    if-eqz v1, :cond_19

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, v6, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 579
    :cond_19
    iget-boolean v1, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    if-nez v1, :cond_1e

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda86;

    invoke-direct {v3, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda86;-><init>(Lcom/like/rear/Panel;)V

    const-string v4, "\u6682\u4e0d\u7ed1\u5b9a"

    invoke-virtual {v2, v4, v11, v14, v3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto/16 :goto_11

    .line 581
    :cond_1a
    if-eqz v16, :cond_1e

    .line 582
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/like/rear/Panel;->shortcutLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 583
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u80cc\u5c4f\u6295\u7684\u5c31\u662f\u300c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\u300d\u672c\u8eab\u3002\u5728\u4e3b\u5c4f\u76f4\u63a5\u70b9\u5b83\u539f\u6765\u7684\u56fe\u6807\uff0c\u4f1a\u548c\u80cc\u5c4f\u51b2\u7a81\uff0c\u80cc\u5c4f\u753b\u9762\u4f1a\u88ab\u62a2\u8d70\u3002\n\u4ee5\u540e\u5728\u4e3b\u5c4f\u8bf7\u7528\u8fd9\u4e2a\u5feb\u6377\u65b9\u5f0f\u6253\u5f00\uff1aDriveDeck \u4f1a\u5148\u5904\u7406\u597d\u80cc\u5c4f\uff0c\u7528\u5b8c\u79bb\u5f00\u540e\u81ea\u52a8\u56de\u5230\u80cc\u5c4f\u3002"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v0, v1, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 585
    if-nez v15, :cond_1e

    .line 586
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-boolean v3, v6, Lcom/like/rear/Panel;->pinAsked:Z

    if-eqz v3, :cond_1b

    const-string v3, "\u91cd\u65b0\u521b\u5efa"

    goto :goto_10

    :cond_1b
    const-string v3, "\u521b\u5efa\u5feb\u6377\u65b9\u5f0f"

    :goto_10
    iget-boolean v4, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    const/4 v5, 0x1

    xor-int/2addr v4, v5

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda54;

    invoke-direct {v5, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda54;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v3, v4, v14, v5}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v13}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 587
    iget-object v1, v6, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    if-eqz v1, :cond_1c

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, v6, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 588
    :cond_1c
    iget-boolean v1, v6, Lcom/like/rear/Panel;->pinAsked:Z

    if-eqz v1, :cond_1d

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda87;

    invoke-direct {v3, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda87;-><init>(Lcom/like/rear/Panel;)V

    const-string v4, "\u624b\u52a8\u5f00\u542f\u6743\u9650"

    invoke-virtual {v2, v4, v11, v14, v3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 589
    :cond_1d
    iget-boolean v1, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    if-nez v1, :cond_1e

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda88;

    invoke-direct {v3, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda88;-><init>(Lcom/like/rear/Panel;)V

    const-string v4, "\u6682\u4e0d\u521b\u5efa"

    invoke-virtual {v2, v4, v11, v14, v3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 593
    :cond_1e
    :goto_11
    if-eqz v9, :cond_20

    if-nez v15, :cond_1f

    iget-boolean v0, v6, Lcom/like/rear/Panel;->setupNoShortcut:Z

    if-eqz v0, :cond_20

    :cond_1f
    const/4 v11, 0x1

    .line 594
    :cond_20
    if-eqz v16, :cond_21

    const-string v0, "4"

    goto :goto_12

    :cond_21
    const-string v0, "3"

    :goto_12
    move-object v1, v0

    const-string v3, ""

    const/4 v4, 0x0

    const-string v2, "\u6295\u5230\u80cc\u5c4f"

    move-object/from16 v0, p0

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->setupStep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 595
    if-eqz v11, :cond_22

    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v3, "\u6295\u5c4f\u540e\uff0c\u70b9\u80cc\u5c4f\u53f3\u4e0a\u89d2\u7684\u65f6\u95f4\u53ef\u4ee5\u8fd4\u56de\u7cfb\u7edf\u80cc\u5c4f\uff1b\u91cd\u65b0\u4eae\u5c4f\u6216\u89e3\u9501\u65f6\u4f1a\u81ea\u52a8\u56de\u6765\u3002"

    invoke-virtual {v2, v3}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v7}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 596
    :cond_22
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda81;

    invoke-direct {v2, v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda81;-><init>(Lcom/like/rear/Panel;)V

    const-string v3, "\u5f00\u59cb\u6295\u5c4f"

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4, v14, v2}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 602
    if-eqz v11, :cond_23

    invoke-direct {v6, v0}, Lcom/like/rear/Panel;->backgroundToggles(Landroid/widget/LinearLayout;)V

    .line 603
    :cond_23
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v1, v11}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 604
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v0, v1, v10}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 605
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->setup(Landroid/app/Activity;)V

    return-void
.end method

.method private buildUnlockCard()V
    .locals 0

    return-void
.end method

.method private cameraWidth()I
    .locals 4

    .line 3414
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 3415
    const/16 v1, 0x128

    if-nez v0, :cond_0

    return v1

    .line 3416
    :cond_0
    invoke-virtual {v0}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    .line 3417
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 3418
    invoke-virtual {v0, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 3419
    if-eqz v2, :cond_2

    iget v0, v3, Landroid/graphics/Point;->x:I

    if-gtz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v0

    mul-int/lit16 v0, v0, 0x388

    int-to-float v0, v0

    iget v1, v3, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    :cond_2
    :goto_0
    return v1
.end method

.method private cancelPicking()V
    .locals 2

    .line 2068
    iget-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->endPicking()V

    return-void

    .line 2069
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->saveScale:F

    iput v0, p0, Lcom/like/rear/Panel;->scale:F

    iget v0, p0, Lcom/like/rear/Panel;->saveLeft:F

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    iget v0, p0, Lcom/like/rear/Panel;->saveTop:F

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    iget v0, p0, Lcom/like/rear/Panel;->saveW:I

    iput v0, p0, Lcom/like/rear/Panel;->width:I

    iget v0, p0, Lcom/like/rear/Panel;->saveH:I

    iput v0, p0, Lcom/like/rear/Panel;->height:I

    .line 2070
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    .line 2071
    iget-object v0, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/like/rear/Panel;->width:I

    add-int/lit16 v1, v1, -0xa0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2072
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/like/rear/Panel;->height:I

    add-int/lit16 v1, v1, -0xa0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2073
    :cond_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyCrop()V

    .line 2074
    invoke-direct {p0}, Lcom/like/rear/Panel;->endPicking()V

    .line 2075
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u53d6\u6d88\u6846\u9009"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2076
    return-void
.end method

.method private static carWidgetKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "carWidget:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private castBounds(II)[F
    .locals 10

    .line 2094
    int-to-float p1, p1

    const/high16 v0, 0x44620000    # 904.0f

    div-float v0, p1, v0

    int-to-float p2, p2

    const/high16 v1, 0x440f0000    # 572.0f

    div-float v1, p2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2095
    iget v1, p0, Lcom/like/rear/Panel;->width:I

    int-to-float v1, v1

    mul-float/2addr v1, v0

    sub-float v1, p1, v1

    iget v2, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr p2, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    .line 2096
    iget v2, p0, Lcom/like/rear/Panel;->left:F

    mul-float/2addr v2, v0

    add-float/2addr v2, v1

    iget v3, p0, Lcom/like/rear/Panel;->top:F

    mul-float/2addr v3, v0

    add-float/2addr v3, p2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v4

    iget v5, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v5

    iget v6, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v5, v6

    mul-float/2addr v5, v0

    iget v6, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v6, p2

    iget v0, p0, Lcom/like/rear/Panel;->cutY:I

    int-to-float v0, v0

    const v7, 0x44a58000    # 1324.0f

    div-float/2addr v0, v7

    iget v8, p0, Lcom/like/rear/Panel;->cutH:I

    int-to-float v8, v8

    div-float/2addr v8, v7

    const/16 v7, 0xa

    new-array v7, v7, [F

    const/4 v9, 0x0

    aput v2, v7, v9

    const/4 v2, 0x1

    aput v3, v7, v2

    const/4 v2, 0x2

    aput v4, v7, v2

    const/4 v2, 0x3

    aput v5, v7, v2

    const/4 v2, 0x4

    aput v1, v7, v2

    const/4 v1, 0x5

    aput p2, v7, v1

    const/4 p2, 0x6

    aput p1, v7, p2

    const/4 p1, 0x7

    aput v6, v7, p1

    const/16 p1, 0x8

    aput v0, v7, p1

    const/16 p1, 0x9

    aput v8, v7, p1

    return-object v7
.end method

.method private castComponent()Landroid/content/ComponentName;
    .locals 5

    .line 2861
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 2862
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2863
    :cond_0
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 2864
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 2865
    if-gtz v2, :cond_1

    return-object v1

    .line 2866
    :cond_1
    new-instance v1, Landroid/content/ComponentName;

    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 2868
    :cond_2
    const-string v2, "com.lynkco.customer"

    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-object v1

    .line 2869
    :cond_3
    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method private castDisplayState(I)I
    .locals 1

    .line 89
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    .line 90
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/Display;->getState()I

    move-result p1

    :goto_0
    return p1
.end method

.method private castHint(Ljava/lang/String;)V
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object p1, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 114
    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/like/rear/Panel;->hideCastHint:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 115
    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/like/rear/Panel;->hideCastHint:Ljava/lang/Runnable;

    const-wide/16 v1, 0x640

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 116
    return-void
.end method

.method private castLocks()Z
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "touchLock"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/like/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    return v2
.end method

.method private static clampFloat(FFF)F
    .locals 0

    .line 3406
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static clampInt(III)I
    .locals 0

    .line 3402
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private closeCast()V
    .locals 4

    .line 3047
    invoke-direct {p0}, Lcom/like/rear/Panel;->lockRear()V

    .line 3048
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->ended()V

    .line 3049
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3050
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->tracking:Z

    .line 3051
    iget-object v0, p0, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda69;-><init>(Lcom/like/rear/Panel;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3052
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_2

    .line 3053
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v0, v0, Lcom/like/rear/ShellDisplay;->id:I

    .line 3054
    iget-object v1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    invoke-virtual {v1}, Lcom/like/rear/ShellDisplay;->release()V

    .line 3055
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, -0x1

    const-string v3, "activeDisplay"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3057
    :cond_2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    .line 3058
    iput-object v0, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    .line 3059
    return-void
.end method

.method private completeRearWidgetBind(I)V
    .locals 4

    .line 2446
    const/4 v0, 0x0

    iput v0, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 2447
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 2448
    if-nez v1, :cond_0

    .line 2449
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    .line 2450
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v0, "\u5c0f\u7ec4\u4ef6\u6ca1\u6709\u7ed1\u5b9a\u6210\u529f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2451
    return-void

    .line 2453
    :cond_0
    iget-boolean v2, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2454
    iput-boolean v0, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2455
    if-eqz v2, :cond_1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "rearWidgetId"

    .line 2456
    :goto_0
    iget-object v3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 2457
    iget-object v3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2458
    if-lez v0, :cond_2

    if-eq v0, p1, :cond_2

    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 2459
    :cond_2
    if-eqz v2, :cond_3

    .line 2460
    const-string p1, "\u5df2\u7ed1\u5b9a\uff0c\u6295\u5c4f\u540e\u663e\u793a\u8f66\u51b5\u3002"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    .line 2461
    iget-boolean p1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/like/rear/Panel;->syncStaticWidget()V

    goto :goto_1

    .line 2462
    :cond_3
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->showRearWidget(I)V

    .line 2463
    :cond_4
    :goto_1
    return-void
.end method

.method private debugAppLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 3544
    :try_start_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 3545
    :catch_0
    move-exception v0

    .line 3546
    return-object p1
.end method

.method private static debugFloat(Landroid/os/Bundle;Ljava/lang/String;F)F
    .locals 1

    .line 3380
    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3381
    :cond_0
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 3382
    instance-of p2, p0, Ljava/lang/Number;

    if-eqz p2, :cond_1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0

    .line 3384
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 3385
    :catch_0
    move-exception p0

    .line 3386
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e0d\u662f\u6570\u5b57"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3380
    :cond_2
    :goto_0
    return p2
.end method

.method private static varargs debugFloatAny(Landroid/os/Bundle;F[Ljava/lang/String;)F
    .locals 4

    .line 3391
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/like/rear/Panel;->debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {p0, v2, p1}, Lcom/like/rear/Panel;->debugFloat(Landroid/os/Bundle;Ljava/lang/String;F)F

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3392
    :cond_1
    return p1
.end method

.method private static varargs debugHas(Landroid/os/Bundle;[Ljava/lang/String;)Z
    .locals 4

    .line 3374
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 3375
    :cond_0
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3376
    :cond_2
    return v0
.end method

.method private static varargs debugIntAny(Landroid/os/Bundle;I[Ljava/lang/String;)I
    .locals 0

    .line 3396
    int-to-float p1, p1

    invoke-static {p0, p1, p2}, Lcom/like/rear/Panel;->debugFloatAny(Landroid/os/Bundle;F[Ljava/lang/String;)F

    move-result p0

    .line 3397
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p1

    if-nez p1, :cond_0

    .line 3398
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 3397
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6570\u503c\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private debugState()Lorg/json/JSONObject;
    .locals 7

    .line 3552
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 3553
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3554
    const-string v2, "id"

    if-eqz v1, :cond_0

    .line 3555
    :try_start_1
    const-string v3, "preset"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    iget-object v5, v1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    .line 3556
    invoke-virtual {v4, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "name"

    iget-object v6, v1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "package"

    iget-object v6, v1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "activity"

    iget-object v1, v1, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    .line 3557
    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "widget"

    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 3555
    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3559
    :cond_0
    const-string v1, "mode"

    iget-object v3, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "running"

    iget-boolean v4, p0, Lcom/like/rear/Panel;->running:Z

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "staging"

    iget-boolean v4, p0, Lcom/like/rear/Panel;->staging:Z

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "shizuku"

    .line 3560
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "rearDisplay"

    const-class v4, Landroid/hardware/display/DisplayManager;

    .line 3561
    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/display/DisplayManager;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "virtual"

    .line 3562
    iget-object v4, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-nez v4, :cond_2

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_1

    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    iget-object v5, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v5, v5, Lcom/like/rear/ShellDisplay;->id:I

    invoke-virtual {v4, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "virtualSize"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "vw"

    .line 3563
    const/16 v5, 0x260

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "vh"

    const/16 v5, 0x52c

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "vdpi"

    const/16 v5, 0x103

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "geometry"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "left"

    iget v5, p0, Lcom/like/rear/Panel;->left:F

    float-to-double v5, v5

    .line 3565
    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "top"

    iget v5, p0, Lcom/like/rear/Panel;->top:F

    float-to-double v5, v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "scale"

    iget v5, p0, Lcom/like/rear/Panel;->scale:F

    float-to-double v5, v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "zoomPct"

    iget v5, p0, Lcom/like/rear/Panel;->scale:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    .line 3566
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "cropW"

    iget v5, p0, Lcom/like/rear/Panel;->width:I

    .line 3567
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "cropH"

    iget v5, p0, Lcom/like/rear/Panel;->height:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "cutY"

    iget v5, p0, Lcom/like/rear/Panel;->cutY:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "cutH"

    iget v5, p0, Lcom/like/rear/Panel;->cutH:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    .line 3564
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "screen"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "w"

    .line 3568
    const/16 v5, 0x388

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "h"

    const/16 v5, 0x23c

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 3569
    return-object v0

    .line 3570
    :catch_0
    move-exception v0

    .line 3571
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private static varargs debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 3362
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 3363
    :cond_0
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    .line 3364
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 3365
    :cond_1
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 3366
    if-nez v3, :cond_2

    goto :goto_1

    .line 3367
    :cond_2
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 3368
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    return-object v3

    .line 3363
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3370
    :cond_4
    return-object v0
.end method

.method private defaultFraming()V
    .locals 1

    .line 3220
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->defaultView(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->loadView(Lcom/like/rear/PresetStore$View;)V

    .line 3221
    const-string v0, "\u5df2\u6062\u590d\u9ed8\u8ba4\u53d6\u666f"

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->actionFeedback(Ljava/lang/String;)V

    .line 3222
    return-void
.end method

.method private dropPendingBind()V
    .locals 1

    .line 2356
    iget v0, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    .line 2357
    :cond_0
    return-void
.end method

.method private dropUnusedWidgets()V
    .locals 6

    .line 2213
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2214
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2215
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "rearWidgetId"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "carWidget:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2216
    :cond_2
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v1

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->getAppWidgetIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    aget v4, v1, v3

    .line 2217
    iget v5, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    if-eq v4, v5, :cond_3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 2216
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2218
    :cond_4
    return-void
.end method

.method private editPin()V
    .locals 9

    .line 880
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 881
    const-string v1, "\u8bbe\u7f6e\u64cd\u4f5c\u5bc6\u7801"

    invoke-direct {p0, v0, v1}, Lcom/like/rear/Panel;->sheet(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    .line 882
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v3, "4 \u4f4d\u6570\u5b57"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lcom/like/rear/Ui;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 883
    const/16 v3, 0x12

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 884
    const/4 v3, 0x1

    new-array v4, v3, [Landroid/text/InputFilter;

    new-instance v5, Landroid/text/InputFilter$LengthFilter;

    const/4 v6, 0x4

    invoke-direct {v5, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 885
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/16 v5, 0xe

    invoke-virtual {v4, v0, v2, v5}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 886
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v6, 0x41500000    # 13.0f

    const v7, -0x72726e

    const-string v8, "\u5fd8\u8bb0\u5bc6\u7801\u65f6\uff0c\u5728\u8fd9\u91cc\u5173\u6389\u518d\u91cd\u65b0\u8bbe\u7f6e\u3002"

    invoke-virtual {v5, v8, v6, v7}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v4, v0, v5, v6}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 887
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v2, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda8;-><init>(Lcom/like/rear/Panel;Landroid/widget/EditText;Landroid/app/Dialog;)V

    const-string v2, "\u4fdd\u5b58"

    const/4 v7, 0x0

    invoke-virtual {v5, v2, v3, v7, v6}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v4, v0, v2, v3}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 894
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda9;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 895
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 896
    return-void
.end method

.method private endFraming()V
    .locals 3

    .line 3491
    iget-object v0, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    .line 3492
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    .line 3493
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/like/rear/Panel;->tracking:Z

    .line 3494
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/like/rear/FramePicker;->hide()V

    .line 3495
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 3496
    :cond_1
    iput-object v1, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    .line 3497
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->drawCast(Z)V

    .line 3498
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->started()V

    .line 3499
    :cond_2
    return-void
.end method

.method private endPicking()V
    .locals 2

    .line 2078
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    .line 2079
    iget-object v1, p0, Lcom/like/rear/Panel;->pickStart:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/like/rear/Panel;->pickStart:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2080
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pickApply:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->pickApply:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2081
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->pickCancel:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->pickCancel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2082
    :cond_2
    return-void
.end method

.method private enterPicking()V
    .locals 4

    .line 2039
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 2040
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->scale:F

    iput v0, p0, Lcom/like/rear/Panel;->saveScale:F

    iget v0, p0, Lcom/like/rear/Panel;->left:F

    iput v0, p0, Lcom/like/rear/Panel;->saveLeft:F

    iget v0, p0, Lcom/like/rear/Panel;->top:F

    iput v0, p0, Lcom/like/rear/Panel;->saveTop:F

    iget v0, p0, Lcom/like/rear/Panel;->width:I

    iput v0, p0, Lcom/like/rear/Panel;->saveW:I

    iget v0, p0, Lcom/like/rear/Panel;->height:I

    iput v0, p0, Lcom/like/rear/Panel;->saveH:I

    .line 2041
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v0

    const/high16 v1, 0x44620000    # 904.0f

    div-float v0, v1, v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v2

    const/high16 v3, 0x440f0000    # 572.0f

    div-float v2, v3, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->pickFit:F

    .line 2042
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v0

    iget v2, p0, Lcom/like/rear/Panel;->pickFit:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/like/rear/Panel;->pickAppW:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v0

    iget v2, p0, Lcom/like/rear/Panel;->pickFit:F

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/like/rear/Panel;->pickAppH:F

    .line 2043
    iget v0, p0, Lcom/like/rear/Panel;->pickAppW:F

    sub-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    iput v1, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v1, p0, Lcom/like/rear/Panel;->pickAppH:F

    sub-float/2addr v3, v1

    div-float/2addr v3, v0

    iput v3, p0, Lcom/like/rear/Panel;->pickAppY:F

    .line 2044
    const/16 v0, 0x388

    iput v0, p0, Lcom/like/rear/Panel;->width:I

    const/16 v0, 0x23c

    iput v0, p0, Lcom/like/rear/Panel;->height:I

    iget v0, p0, Lcom/like/rear/Panel;->pickFit:F

    iput v0, p0, Lcom/like/rear/Panel;->scale:F

    iget v0, p0, Lcom/like/rear/Panel;->pickAppX:F

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    iget v0, p0, Lcom/like/rear/Panel;->pickAppY:F

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    .line 2045
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/like/rear/Panel;->boxW:F

    iput v0, p0, Lcom/like/rear/Panel;->boxH:F

    .line 2046
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateGpuGeometry()V

    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 2047
    iget-object v0, p0, Lcom/like/rear/Panel;->pickStart:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/like/rear/Panel;->pickApply:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/like/rear/Panel;->pickCancel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2048
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5728\u9884\u89c8\u91cc\u62d6\u51fa\u8981\u663e\u793a\u7684\u533a\u57df\uff0c\u518d\u70b9\u300c\u5e94\u7528\u6846\u9009\u300d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2049
    return-void

    .line 2039
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u7528 3D \u6295\u5c4f\uff0c\u518d\u6846\u9009\u53d6\u666f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private fillApps(Landroid/widget/LinearLayout;Landroid/app/Dialog;)V
    .locals 2

    .line 1384
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1385
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda3;-><init>(Lcom/like/rear/Panel;Landroid/app/Dialog;)V

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda4;-><init>(Lcom/like/rear/Panel;Landroid/widget/LinearLayout;Landroid/app/Dialog;)V

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/like/rear/Panel;->appOptions(Landroid/widget/LinearLayout;ZLjava/util/function/Consumer;Ljava/lang/Runnable;)V

    .line 1386
    return-void
.end method

.method private fillBackgrounds()V
    .locals 9

    .line 1777
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1778
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1779
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1780
    invoke-static {}, Lcom/like/rear/SideBackground;->values()[Lcom/like/rear/SideBackground;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_5

    aget-object v5, v1, v4

    .line 1781
    sget-object v6, Lcom/like/rear/SideBackground;->BACKLIGHT:Lcom/like/rear/SideBackground;

    if-ne v5, v6, :cond_1

    invoke-virtual {v5, p0}, Lcom/like/rear/SideBackground;->available(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    move v6, v3

    .line 1782
    :goto_1
    if-nez v6, :cond_2

    invoke-virtual {v5, p0}, Lcom/like/rear/SideBackground;->available(Landroid/content/Context;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_3

    .line 1783
    :cond_2
    iget-object v7, v5, Lcom/like/rear/SideBackground;->label:Ljava/lang/String;

    if-eqz v6, :cond_3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u00b7 \u6fc0\u6d3b"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_3
    if-eqz v6, :cond_4

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda91;

    invoke-direct {v6, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda91;-><init>(Lcom/like/rear/Panel;)V

    goto :goto_2

    :cond_4
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;

    invoke-direct {v6, p0, v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/SideBackground;)V

    :goto_2
    invoke-direct {p0, v7, v6}, Lcom/like/rear/Panel;->backgroundTile(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/ImageView;

    move-result-object v6

    .line 1784
    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1785
    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1780
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1787
    :cond_5
    sget-boolean v1, Lcom/like/rear/License;->unlocked:Z

    if-eqz v1, :cond_6

    .line 1788
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda93;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda93;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u5bfc\u5165\u56fe\u7247"

    invoke-direct {p0, v2, v1}, Lcom/like/rear/Panel;->backgroundTile(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/ImageView;

    move-result-object v1

    .line 1789
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1790
    const v2, 0x108002b

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1791
    const v2, -0x72726e

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1793
    :cond_6
    invoke-direct {p0}, Lcom/like/rear/Panel;->markBackground()V

    .line 1794
    const/16 v1, 0x68

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    const/16 v2, 0x42

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    .line 1795
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda94;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda94;-><init>(Lcom/like/rear/Panel;Ljava/util/Map;II)V

    const-string v0, "backgrounds"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1800
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 1801
    return-void
.end method

.method private fillUnlock()V
    .locals 9

    .line 719
    iget-object v0, p0, Lcom/like/rear/Panel;->unlockRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 720
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    iget-object v0, v0, Lcom/like/rear/CarWidgetCache;->pkg:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 721
    :goto_0
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, v0, Lcom/like/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    :goto_1
    move-object v4, v1

    .line 722
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 723
    if-eqz v0, :cond_4

    iget-object v1, v0, Lcom/like/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/like/rear/CarWidgetButtons$Button;

    iget-object v3, v2, Lcom/like/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_3

    iget-object v2, v2, Lcom/like/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 724
    :cond_4
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    if-nez v4, :cond_5

    const/4 v2, 0x0

    goto :goto_3

    :cond_5
    invoke-static {v4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "|"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 725
    iget-object v1, p0, Lcom/like/rear/Panel;->unlockShown:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    .line 726
    :cond_6
    iput-object v8, p0, Lcom/like/rear/Panel;->unlockShown:Ljava/lang/String;

    .line 727
    if-eqz v0, :cond_8

    iget-object v1, v0, Lcom/like/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    if-nez v1, :cond_7

    goto :goto_4

    :cond_7
    iget-object v0, v0, Lcom/like/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    const-string v1, "range"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_8
    :goto_4
    const-string v0, ""

    :goto_5
    move-object v5, v0

    .line 728
    iget-object v7, p0, Lcom/like/rear/Panel;->unlockRow:Landroid/widget/LinearLayout;

    .line 729
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda62;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/like/rear/Panel$$ExternalSyntheticLambda62;-><init>(Lcom/like/rear/Panel;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v2, "unlock previews"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 744
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 745
    return-void
.end method

.method private static flush(Landroid/widget/LinearLayout;)V
    .locals 1

    .line 843
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 844
    :cond_0
    return-void
.end method

.method private frame()V
    .locals 11

    .line 3449
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->ended()V

    .line 3450
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->cameraWidth()I

    move-result v0

    rsub-int v0, v0, 0x388

    .line 3451
    new-instance v9, Lcom/like/rear/FramePicker;

    int-to-float v10, v0

    const/high16 v1, 0x440f0000    # 572.0f

    div-float v5, v1, v10

    invoke-direct {p0}, Lcom/like/rear/Panel;->cameraWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v6, v1, v10

    invoke-direct {p0}, Lcom/like/rear/Panel;->rearCorner()I

    move-result v1

    int-to-float v1, v1

    div-float v7, v1, v10

    new-instance v8, Lcom/like/rear/Panel$13;

    invoke-direct {v8, p0, v0}, Lcom/like/rear/Panel$13;-><init>(Lcom/like/rear/Panel;I)V

    const/16 v3, 0x260

    const/16 v4, 0x52c

    move-object v1, v9

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lcom/like/rear/FramePicker;-><init>(Landroid/content/Context;IIFFFLcom/like/rear/FramePicker$Callback;)V

    iput-object v9, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    .line 3473
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v2, "\u6b63\u5728\u624b\u673a\u4e0a\u53d6\u666f"

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, -0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    .line 3474
    iget-object v1, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 3475
    iget-object v1, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 3476
    iget-object v1, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/like/rear/Panel;->cameraWidth()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3477
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/like/rear/Panel;->framingCover:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3478
    iget-object v1, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v1}, Lcom/like/rear/RearClock;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 3479
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v2}, Lcom/like/rear/RearClock;->getWidth()I

    move-result v2

    if-lez v2, :cond_2

    .line 3480
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 3481
    iget-object v2, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v4}, Lcom/like/rear/RearClock;->getLeft()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    iget-object v5, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v5}, Lcom/like/rear/RearClock;->getTop()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    iget-object v6, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v6}, Lcom/like/rear/RearClock;->getRight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v1

    iget-object v7, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    invoke-virtual {v7}, Lcom/like/rear/RearClock;->getBottom()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v1

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    .line 3482
    invoke-virtual {v4}, Lcom/like/rear/RearClock;->getTextSize()F

    move-result v4

    div-float/2addr v4, v1

    .line 3481
    invoke-virtual {v2, v3, v4}, Lcom/like/rear/FramePicker;->clock(Landroid/graphics/RectF;F)V

    .line 3484
    :cond_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v1

    iget-object v2, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    iget v2, v2, Lcom/like/rear/FramePicker;->screenW:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 3486
    iget-object v2, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    iget v3, p0, Lcom/like/rear/Panel;->width:I

    sub-int/2addr v3, v0

    int-to-float v0, v3

    iget v3, p0, Lcom/like/rear/Panel;->left:F

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/like/rear/Panel;->scale:F

    div-float/2addr v0, v3

    div-float v3, v0, v1

    iget v0, p0, Lcom/like/rear/Panel;->height:I

    add-int/lit16 v0, v0, -0x23c

    int-to-float v0, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    iget v4, p0, Lcom/like/rear/Panel;->top:F

    sub-float/2addr v0, v4

    iget v4, p0, Lcom/like/rear/Panel;->scale:F

    div-float/2addr v0, v4

    div-float v4, v0, v1

    iget v0, p0, Lcom/like/rear/Panel;->scale:F

    div-float/2addr v10, v0

    div-float v5, v10, v1

    iget v0, p0, Lcom/like/rear/Panel;->cutY:I

    iget-object v1, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    iget v1, v1, Lcom/like/rear/FramePicker;->screenW:I

    mul-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x44180000    # 608.0f

    div-float v6, v0, v1

    iget v0, p0, Lcom/like/rear/Panel;->cutH:I

    iget-object v7, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    iget v7, v7, Lcom/like/rear/FramePicker;->screenW:I

    mul-int/2addr v0, v7

    int-to-float v0, v0

    div-float v7, v0, v1

    invoke-virtual/range {v2 .. v7}, Lcom/like/rear/FramePicker;->show(FFFFF)V

    .line 3488
    return-void
.end method

.method private givePermissions()V
    .locals 2

    .line 1918
    iget-boolean v0, p0, Lcom/like/rear/Panel;->permissionsAsked:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1919
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->permissionsAsked:Z

    .line 1920
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda73;-><init>(Lcom/like/rear/Panel;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1931
    return-void

    .line 1918
    :cond_1
    :goto_0
    return-void
.end method

.method private homeWidgetKey()Ljava/lang/String;
    .locals 3

    .line 959
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "homeWidget:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private keepCatalog()V
    .locals 6

    .line 1336
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1337
    iget-wide v2, p0, Lcom/like/rear/Panel;->catalogAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    iget-wide v2, p0, Lcom/like/rear/Panel;->catalogAt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 1338
    :cond_0
    iput-wide v0, p0, Lcom/like/rear/Panel;->catalogAt:J

    .line 1339
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->refreshCatalog(Z)V

    .line 1340
    return-void
.end method

.method private keepInCast(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V
    .locals 3

    .line 2931
    iget v0, p1, Lcom/like/rear/ShellDisplay;->id:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2932
    iget-object v1, p0, Lcom/like/rear/Panel;->keeping:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 2933
    :cond_0
    iput-object v0, p0, Lcom/like/rear/Panel;->keeping:Ljava/lang/String;

    .line 2934
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda43;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/ShellDisplay;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "keep-cast"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2954
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2955
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2956
    return-void
.end method

.method static synthetic lambda$appOptions$22()V
    .locals 0

    .line 632
    return-void
.end method

.method static synthetic lambda$backgroundToggle$41(Ljava/util/function/Consumer;Lcom/like/rear/Ui$Toggle;Z)V
    .locals 0

    .line 916
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$backgroundToggle$42(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 918
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void
.end method

.method private synthetic lambda$buildAdvanced$60()V
    .locals 1

    .line 1219
    const-string v0, "settings"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildAdvanced$61()V
    .locals 1

    .line 1219
    const-string v0, "home"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildAdvanced$62()V
    .locals 2

    .line 1226
    invoke-static {p0}, Lcom/like/rear/Shizuku;->requestPermission(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1227
    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const-string v0, "\u5df2\u6388\u6743"

    :cond_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1228
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 1229
    return-void
.end method

.method private synthetic lambda$buildAdvanced$63()V
    .locals 2

    .line 1233
    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    invoke-virtual {v0}, Lcom/like/rear/DebugLink;->show()V

    return-void

    .line 1234
    :cond_0
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u6388\u6743 Shizuku"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1235
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->beginAssistance(Z)V

    .line 1236
    return-void
.end method

.method private synthetic lambda$buildAdvanced$64(Landroid/view/View;)Z
    .locals 0

    .line 1238
    iget-object p1, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    if-nez p1, :cond_0

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->beginAssistance(Z)V

    .line 1239
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$buildHome$6()V
    .locals 1

    .line 368
    const-string v0, "settings"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildSettings$45()V
    .locals 1

    .line 1093
    const-string v0, "home"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildSettings$46()V
    .locals 1

    .line 1093
    const-string v0, "advanced"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildSettings$47()V
    .locals 2

    .line 1130
    invoke-direct {p0}, Lcom/like/rear/Panel;->zoomNow()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->zoomTo(F)V

    return-void
.end method

.method private synthetic lambda$buildSettings$48()V
    .locals 2

    .line 1130
    invoke-direct {p0}, Lcom/like/rear/Panel;->zoomNow()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->zoomTo(F)V

    return-void
.end method

.method private synthetic lambda$buildSettings$49()V
    .locals 2

    .line 1132
    invoke-direct {p0}, Lcom/like/rear/Panel;->zoomNow()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->zoomTo(F)V

    return-void
.end method

.method private synthetic lambda$buildSettings$50()V
    .locals 2

    .line 1132
    invoke-direct {p0}, Lcom/like/rear/Panel;->zoomNow()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->zoomTo(F)V

    return-void
.end method

.method private synthetic lambda$buildSettings$51()V
    .locals 2

    .line 1134
    iget v0, p0, Lcom/like/rear/Panel;->left:F

    const/high16 v1, 0x40a00000    # 5.0f

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    return-void
.end method

.method private synthetic lambda$buildSettings$52()V
    .locals 2

    .line 1135
    iget v0, p0, Lcom/like/rear/Panel;->top:F

    const/high16 v1, 0x40a00000    # 5.0f

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    return-void
.end method

.method private synthetic lambda$buildSettings$53()V
    .locals 2

    .line 1136
    iget v0, p0, Lcom/like/rear/Panel;->top:F

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    return-void
.end method

.method private synthetic lambda$buildSettings$54()V
    .locals 2

    .line 1137
    iget v0, p0, Lcom/like/rear/Panel;->left:F

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    return-void
.end method

.method private synthetic lambda$buildSettings$55(I)V
    .locals 0

    .line 1140
    add-int/lit16 p1, p1, 0xa0

    iput p1, p0, Lcom/like/rear/Panel;->width:I

    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyCrop()V

    return-void
.end method

.method private synthetic lambda$buildSettings$56(I)V
    .locals 0

    .line 1142
    add-int/lit16 p1, p1, 0xa0

    iput p1, p0, Lcom/like/rear/Panel;->height:I

    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyCrop()V

    return-void
.end method

.method private synthetic lambda$buildSettings$57()V
    .locals 3

    .line 1146
    iget v0, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->scale:F

    iget v0, p0, Lcom/like/rear/Panel;->width:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v1

    iget v2, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    return-void
.end method

.method static synthetic lambda$buildSetup$13()V
    .locals 0

    .line 555
    return-void
.end method

.method static synthetic lambda$fillBackgrounds$92(Ljava/util/Map$Entry;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1798
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$gestureBack$126(Lcom/like/rear/ShellDisplay;)V
    .locals 2

    .line 3038
    iget p0, p0, Lcom/like/rear/ShellDisplay;->id:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "back "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/like/rear/Shizuku;->guardCommand(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleDebugCommand$141(JLjava/lang/Boolean;)V
    .locals 2

    .line 3620
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "up "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LinxWaker"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$onActivityResult$137(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 3304
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    .line 3305
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x40a2c00000000000L    # 2400.0

    div-double/2addr v2, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 3306
    int-to-double v2, p2

    mul-double/2addr v2, v0

    double-to-int p2, v2

    const/4 v2, 0x1

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-double v3, p1

    mul-double/2addr v3, v0

    double-to-int p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 3307
    invoke-virtual {p0, v2}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    .line 3308
    return-void
.end method

.method static synthetic lambda$openCarWidgetControls$103(Landroid/widget/TextView;)V
    .locals 1

    .line 2257
    const-string v0, "\u8f66\u63a7\u5df2\u9501\u5b9a\u3002\u8981\u7ee7\u7eed\u64cd\u4f5c\uff0c\u8bf7\u91cd\u65b0\u542f\u7528\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2258
    return-void
.end method

.method static synthetic lambda$pickCastApp$72(Ljava/text/Collator;Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Landroid/content/pm/ResolveInfo;)I
    .locals 0

    .line 1442
    invoke-virtual {p2, p1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$pickCastApp$73(Landroid/widget/EditText;Ljava/util/List;[Ljava/lang/String;Landroid/widget/ArrayAdapter;Landroid/widget/ListView;)V
    .locals 5

    .line 1469
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1470
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1471
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1472
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_2

    .line 1473
    if-nez v2, :cond_0

    aget-object v3, p2, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " com.lynkco.customer"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_0
    aget-object v3, p2, v2

    .line 1474
    :goto_1
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1475
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1476
    aget-object v3, p2, v2

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1472
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1479
    :cond_2
    invoke-virtual {p3, v1}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    .line 1480
    invoke-virtual {p3}, Landroid/widget/ArrayAdapter;->clear()V

    .line 1481
    invoke-virtual {p3, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    .line 1482
    invoke-virtual {p3}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 1483
    invoke-virtual {p4}, Landroid/widget/ListView;->clearChoices()V

    .line 1484
    invoke-virtual {p4, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 1485
    return-void
.end method

.method static synthetic lambda$pickRearWidget$108(Landroid/appwidget/AppWidgetProviderInfo;)I
    .locals 1

    .line 2399
    iget-object p0, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    .line 2400
    const-string v0, "com.lynkco.vehicle.widget.ListWidgetProvider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2401
    :cond_0
    const-string v0, "com.lynkco.vehicle.widget.SmallWidget"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 2402
    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method private synthetic lambda$showPresetPicker$70(Landroid/app/Dialog;)V
    .locals 0

    .line 1404
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1405
    invoke-virtual {p0}, Lcom/like/rear/Panel;->pickCastApp()V

    .line 1406
    return-void
.end method

.method private synthetic lambda$showReportPreset$86(Landroid/widget/TextView;Ljava/lang/String;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 7

    .line 1697
    iget-object p5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v0, 0x0

    invoke-virtual {p5, p1, v0}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 1698
    const-string p5, "\u6b63\u5728\u4e0a\u62a5\u2026"

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1699
    new-instance p5, Ljava/lang/Thread;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda15;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda15;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V

    const-string p1, "preset-report"

    invoke-direct {p5, v6, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1711
    invoke-virtual {p5}, Ljava/lang/Thread;->start()V

    .line 1712
    return-void
.end method

.method private synthetic lambda$showReportPreset$87(Ljava/lang/String;)V
    .locals 2

    .line 1714
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1715
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1714
    const-string v0, "\u5206\u4eab\u9884\u8bbe"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$showSavePreset$82(Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 2

    .line 1663
    :try_start_0
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->currentView()Lcom/like/rear/PresetStore$View;

    move-result-object v1

    invoke-static {p0, v0, p1, v1}, Lcom/like/rear/PresetStore;->saveAs(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Lcom/like/rear/PresetStore$View;)Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    .line 1664
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 1665
    iget-object p2, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5b58\u4e3a\u65b0\u9884\u8bbe\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1666
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1667
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1668
    :goto_0
    return-void
.end method

.method private synthetic lambda$showSavePreset$83(Lcom/like/rear/PresetStore$Preset;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 2

    .line 1670
    :try_start_0
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->currentView()Lcom/like/rear/PresetStore$View;

    move-result-object v1

    invoke-static {p0, v0, p1, p2, v1}, Lcom/like/rear/PresetStore;->saveView(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Lcom/like/rear/PresetStore$View;)Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    .line 1671
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    .line 1672
    iget-object p2, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u4fdd\u5b58\u9884\u8bbe\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1673
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1674
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1675
    :goto_0
    return-void
.end method

.method static synthetic lambda$tile$94(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1816
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$wakeForWidget$111(Ljava/lang/Boolean;)V
    .locals 0

    .line 2622
    return-void
.end method

.method private lockRear()V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-virtual {v0}, Lcom/like/rear/TouchLock;->reset()V

    .line 105
    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v0}, Lcom/like/rear/PinPad;->dismiss()V

    .line 106
    :cond_0
    return-void
.end method

.method private makerId(Landroid/appwidget/AppWidgetManager;Landroid/appwidget/AppWidgetHost;)I
    .locals 5

    .line 1076
    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    .line 1077
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1078
    :cond_0
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Lcom/like/rear/Panel;->homeWidgetKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 1079
    invoke-virtual {p1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v3

    .line 1080
    if-eqz v3, :cond_1

    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v4, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 1081
    :cond_1
    invoke-virtual {p2}, Landroid/appwidget/AppWidgetHost;->getAppWidgetIds()[I

    move-result-object v2

    array-length v3, v2

    :goto_0
    if-ge v1, v3, :cond_2

    aget v4, v2, v1

    invoke-virtual {p2, v4}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1082
    :cond_2
    invoke-virtual {p2}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v1

    .line 1083
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v2

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1087
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-direct {p0}, Lcom/like/rear/Panel;->homeWidgetKey()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1088
    return v1

    .line 1084
    :cond_3
    invoke-virtual {p2, v1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 1085
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "not allowed to bind"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private markBackground()V
    .locals 9

    .line 1823
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1824
    :cond_0
    invoke-static {p0}, Lcom/like/rear/SideBackground;->selected(Landroid/content/Context;)Lcom/like/rear/SideBackground;

    move-result-object v0

    .line 1825
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 1826
    iget-object v3, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 1827
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x1

    if-ne v4, v0, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move v4, v1

    .line 1828
    :goto_1
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1829
    const/4 v7, 0x6

    invoke-virtual {p0, v7}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1830
    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    const v8, -0x121217

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1831
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v7, v6}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1832
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    const v8, -0x72726e

    :goto_3
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1833
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 1825
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1835
    :cond_4
    return-void
.end method

.method private moving(Landroid/widget/ImageView;)Landroid/widget/FrameLayout;
    .locals 5

    .line 747
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 748
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v2, 0x0

    const/high16 v3, 0x40c00000    # 6.0f

    const v4, -0xd9d9d7

    invoke-virtual {v1, v4, v2, v3}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 749
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 750
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    new-instance p1, Lcom/like/rear/LoopVideo;

    const-string v1, "unlock-3d.mp4"

    invoke-direct {p1, p0, v1}, Lcom/like/rear/LoopVideo;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 752
    return-object v0
.end method

.method private onLogoTap()V
    .locals 6

    .line 3342
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 3343
    iget-wide v2, p0, Lcom/like/rear/Panel;->logoFirstTap:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_0

    iput v3, p0, Lcom/like/rear/Panel;->logoTaps:I

    iput-wide v0, p0, Lcom/like/rear/Panel;->logoFirstTap:J

    .line 3344
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->logoTaps:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/like/rear/Panel;->logoTaps:I

    const/4 v2, 0x5

    if-ge v0, v2, :cond_1

    return-void

    .line 3345
    :cond_1
    iput v3, p0, Lcom/like/rear/Panel;->logoTaps:I

    .line 3346
    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    invoke-virtual {v0}, Lcom/like/rear/DebugLink;->show()V

    return-void

    .line 3347
    :cond_2
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "\u8bf7\u5148\u6388\u6743 Shizuku \u518d\u5f00\u542f\u8fdc\u7a0b\u534f\u52a9"

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->actionFeedback(Ljava/lang/String;)V

    return-void

    .line 3348
    :cond_3
    const-string v0, "\u6b63\u5728\u5f00\u542f\u8fdc\u7a0b\u534f\u52a9\u2026"

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->actionFeedback(Ljava/lang/String;)V

    .line 3349
    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->beginAssistance(Z)V

    .line 3350
    return-void
.end method

.method private openCarWidgetControls()V
    .locals 16

    .line 2229
    move-object/from16 v9, p0

    iget-boolean v0, v9, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_6

    iget-boolean v0, v9, Lcom/like/rear/Panel;->shown:Z

    if-eqz v0, :cond_6

    iget-object v0, v9, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 2230
    :cond_0
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {v9, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 2231
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 2232
    :cond_1
    invoke-static/range {p0 .. p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 2233
    iget-object v1, v9, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 2234
    invoke-virtual {v0, v7}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v8

    .line 2235
    invoke-static {v8}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v1

    .line 2236
    if-nez v1, :cond_2

    .line 2237
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->pickCarWidget()V

    .line 2238
    return-void

    .line 2240
    :cond_2
    iget-boolean v2, v9, Lcom/like/rear/Panel;->running:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 2241
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6682\u505c\u80cc\u5c4f\u5e76\u6253\u5f00\u8f66\u63a7\u5361\u7247\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2242
    const-string v1, "\u624b\u673a\u548c\u80cc\u5c4f\u5171\u7528\u8fd9\u5f20\u5b98\u65b9\u5361\u7247\u3002\u505c\u6b62\u80cc\u5c4f\u663e\u793a\u540e\uff0c\u53ef\u5728\u624b\u673a\u7aef\u624b\u52a8\u64cd\u4f5c\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2243
    const-string v1, "\u53d6\u6d88"

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda47;

    invoke-direct {v1, v9}, Lcom/like/rear/Panel$$ExternalSyntheticLambda47;-><init>(Lcom/like/rear/Panel;)V

    .line 2244
    const-string v2, "\u6682\u505c\u5e76\u6253\u5f00"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2245
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2246
    return-void

    .line 2248
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v10

    .line 2250
    :try_start_0
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2251
    const/4 v11, 0x1

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2252
    const/16 v2, 0xc

    invoke-virtual {v9, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {v9, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v12

    invoke-virtual {v9, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-virtual {v9, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    invoke-virtual {v4, v5, v12, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2253
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2254
    const-string v2, "\u9ed8\u8ba4\u53ea\u8bfb\u3002\u8bf7\u6838\u5bf9\u8f66\u8f86\uff0c\u70b9\u4e0b\u65b9\u6309\u94ae\u540e\u518d\u624b\u52a8\u64cd\u4f5c\u5b98\u65b9\u5361\u7247\u3002"

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2255
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2256
    new-instance v13, Lcom/like/rear/CarWidgetControlView;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda48;

    invoke-direct {v2, v12}, Lcom/like/rear/Panel$$ExternalSyntheticLambda48;-><init>(Landroid/widget/TextView;)V

    invoke-direct {v13, v9, v2}, Lcom/like/rear/CarWidgetControlView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 2259
    invoke-virtual {v10, v9, v7, v8}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v2

    .line 2260
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v5, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v5}, Lcom/like/rear/CarWidgetControlView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2261
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget v6, v1, Lcom/like/rear/CarWidgetProfile;->heightDp:I

    invoke-virtual {v9, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    invoke-direct {v5, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2262
    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda49;

    invoke-direct {v5, v9, v2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda49;-><init>(Lcom/like/rear/Panel;Landroid/appwidget/AppWidgetHostView;)V

    invoke-virtual {v13, v5}, Lcom/like/rear/CarWidgetControlView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2272
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, v1, Lcom/like/rear/CarWidgetProfile;->label:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 \u5b98\u65b9\u8f66\u63a7\u5361\u7247"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2273
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2274
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u5173\u95ed"

    .line 2275
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u542f\u7528\u70b9\u6309\uff0830 \u79d2\uff09"

    .line 2276
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2277
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v15

    .line 2278
    iput-object v15, v9, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    .line 2279
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda50;

    move-object v1, v6

    move-object/from16 v2, p0

    move-object v3, v13

    move-object v5, v10

    move-object v11, v6

    move-object v6, v15

    invoke-direct/range {v1 .. v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda50;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/appwidget/AppWidgetHost;Landroid/app/AlertDialog;)V

    invoke-virtual {v15, v11}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 2285
    invoke-virtual {v15}, Landroid/app/AlertDialog;->show()V

    .line 2286
    invoke-virtual {v15}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 2287
    invoke-virtual {v15, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v11

    .line 2288
    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setFilterTouchesWhenObscured(Z)V

    .line 2289
    new-instance v14, Lcom/like/rear/Panel$$ExternalSyntheticLambda51;

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v0

    move v4, v7

    move-object v5, v8

    move-object v6, v15

    move-object v7, v13

    move-object v8, v12

    invoke-direct/range {v1 .. v8}, Lcom/like/rear/Panel$$ExternalSyntheticLambda51;-><init>(Lcom/like/rear/Panel;Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/app/AlertDialog;Lcom/like/rear/CarWidgetControlView;Landroid/widget/TextView;)V

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2298
    invoke-virtual {v10}, Landroid/appwidget/AppWidgetHost;->startListening()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2303
    goto :goto_1

    .line 2299
    :catch_0
    move-exception v0

    .line 2300
    iget-object v0, v9, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_4

    iget-object v0, v9, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    .line 2301
    :cond_4
    invoke-virtual {v10}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 2302
    :goto_0
    iget-object v0, v9, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u65e0\u6cd5\u663e\u793a\u5b98\u65b9\u8f66\u63a7\u5361\u7247\uff0c\u8bf7\u5728\u8f66\u4e3b App \u4e2d\u786e\u8ba4\u5df2\u767b\u5f55\u548c\u7ed1\u5b9a\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2304
    :goto_1
    return-void

    .line 2231
    :cond_5
    :goto_2
    return-void

    .line 2229
    :cond_6
    :goto_3
    return-void
.end method

.method private openShop()V
    .locals 0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->showUnlock()V

    return-void
.end method

.method private openShortcutPermission()V
    .locals 4

    .line 1907
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "miui.intent.action.APP_PERM_EDITOR"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "extra_pkgname"

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1910
    goto :goto_0

    .line 1908
    :catch_0
    move-exception v0

    .line 1909
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->startActivity(Landroid/content/Intent;)V

    .line 1911
    :goto_0
    return-void
.end method

.method private static percent(F)Ljava/lang/String;
    .locals 3

    .line 1163
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.#"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr p0, v1

    float-to-double v1, p0

    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private pickCarWidget()V
    .locals 6

    .line 2307
    invoke-direct {p0}, Lcom/like/rear/Panel;->dropPendingBind()V

    .line 2308
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 2309
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2310
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/appwidget/AppWidgetProviderInfo;

    .line 2311
    iget-object v3, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2312
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2313
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6ca1\u6709\u627e\u5230"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u7684\u5c0f\u7ec4\u4ef6\u3002\u8bf7\u786e\u8ba4 App \u5df2\u5b89\u88c5\u3001\u767b\u5f55\u5e76\u63d0\u4f9b\u684c\u9762\u5c0f\u7ec4\u4ef6\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->widgetNote(Ljava/lang/String;)V

    .line 2314
    return-void

    .line 2316
    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    .line 2317
    iput-boolean v3, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2318
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->bindRearWidget(Landroid/appwidget/AppWidgetProviderInfo;)V

    .line 2319
    return-void

    .line 2321
    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 2322
    nop

    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 2323
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/appwidget/AppWidgetProviderInfo;

    .line 2324
    invoke-static {v3}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v4

    iget-object v4, v4, Lcom/like/rear/CarWidgetProfile;->label:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 2322
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2326
    :cond_4
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u9009\u62e9\u5b98\u65b9\u8f66\u51b5\u5c0f\u7ec4\u4ef6"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda115;

    invoke-direct {v3, p0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda115;-><init>(Lcom/like/rear/Panel;Ljava/util/ArrayList;)V

    .line 2327
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2330
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2331
    return-void
.end method

.method private pickRearWidget()V
    .locals 6

    .line 2394
    invoke-direct {p0}, Lcom/like/rear/Panel;->dropPendingBind()V

    .line 2395
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2396
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    .line 2397
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2398
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda127;

    invoke-direct {v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda127;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 2404
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 2405
    nop

    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 2406
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/appwidget/AppWidgetProviderInfo;

    .line 2407
    iget-object v4, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    .line 2408
    const-string v5, "com.lynkco.vehicle.widget.ListWidgetProvider"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v3, "\u9886\u514b \u00b7 \u6a2a\u6761"

    aput-object v3, v1, v0

    goto :goto_1

    .line 2409
    :cond_0
    const-string v5, "com.lynkco.vehicle.widget.SmallWidget"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v3, "\u9886\u514b \u00b7 \u65b9\u5f62"

    aput-object v3, v1, v0

    goto :goto_1

    .line 2410
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v0

    .line 2405
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2412
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u9009\u62e9\u80cc\u5c4f\u5c0f\u7ec4\u4ef6"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;

    invoke-direct {v3, p0, v2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda128;-><init>(Lcom/like/rear/Panel;Ljava/util/ArrayList;)V

    .line 2413
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2414
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2415
    return-void
.end method

.method private pickTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 4

    .line 2031
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/high16 v1, 0x44620000    # 904.0f

    mul-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v2, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppW:F

    add-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lcom/like/rear/Panel;->clampFloat(FFF)F

    move-result v0

    .line 2032
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    const/high16 v2, 0x440f0000    # 572.0f

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    iget p1, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v2, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppH:F

    add-float/2addr v2, v3

    invoke-static {v1, p1, v2}, Lcom/like/rear/Panel;->clampFloat(FFF)F

    move-result p1

    .line 2033
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-nez p2, :cond_0

    iput v0, p0, Lcom/like/rear/Panel;->pickDownX:F

    iput p1, p0, Lcom/like/rear/Panel;->pickDownY:F

    iput v0, p0, Lcom/like/rear/Panel;->boxX:F

    iput p1, p0, Lcom/like/rear/Panel;->boxY:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/like/rear/Panel;->boxW:F

    iput p1, p0, Lcom/like/rear/Panel;->boxH:F

    goto :goto_0

    .line 2034
    :cond_0
    iget p2, p0, Lcom/like/rear/Panel;->pickDownX:F

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/like/rear/Panel;->boxX:F

    iget p2, p0, Lcom/like/rear/Panel;->pickDownY:F

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/like/rear/Panel;->boxY:F

    iget p2, p0, Lcom/like/rear/Panel;->pickDownX:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iput p2, p0, Lcom/like/rear/Panel;->boxW:F

    iget p2, p0, Lcom/like/rear/Panel;->pickDownY:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->boxH:F

    .line 2035
    :goto_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 2036
    return-void
.end method

.method private pinFeedback(Ljava/lang/String;)V
    .locals 2

    .line 1878
    iput-object p1, p0, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    .line 1879
    const-string v0, "setup"

    iget-object v1, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    goto :goto_0

    .line 1880
    :cond_0
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->actionFeedback(Ljava/lang/String;)V

    .line 1881
    :goto_0
    return-void
.end method

.method private previewOfficialCar(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 2196
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 2197
    :cond_0
    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->shownWidgetPhoto:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    return-void

    .line 2198
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->shownWidgetPhoto:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->shownWidgetPhoto:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 2199
    :cond_2
    iput-object p1, p0, Lcom/like/rear/Panel;->shownWidgetPhoto:Landroid/graphics/Bitmap;

    .line 2200
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2201
    iget-object v0, p0, Lcom/like/rear/Panel;->widgetCarPhoto:Landroid/widget/ImageView;

    if-nez p1, :cond_3

    const/16 p1, 0x8

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2202
    return-void
.end method

.method private publishStaticState()V
    .locals 16

    .line 2571
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-nez v1, :cond_0

    return-void

    .line 2572
    :cond_0
    iget-object v1, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v1

    .line 2574
    :goto_0
    iget-boolean v3, v0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v3, :cond_2

    .line 2573
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    iget-object v3, v1, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    .line 2574
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/like/rear/CarWidgetPhoto;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-static {v3}, Lcom/like/rear/CarWidgetPhoto;->read(Landroid/appwidget/AppWidgetHostView;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    .line 2575
    :goto_1
    nop

    .line 2576
    if-eqz v1, :cond_5

    iget-boolean v4, v0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v4, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 2577
    iget-object v4, v0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    iget-object v4, v4, Lcom/like/rear/CarWidgetCache;->pkg:Ljava/lang/String;

    iget-object v5, v1, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    new-instance v4, Lcom/like/rear/CarWidgetCache;

    iget-object v1, v1, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-direct {v4, v0, v1}, Lcom/like/rear/CarWidgetCache;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v4, v0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    .line 2578
    :cond_4
    iget-object v1, v0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    goto :goto_2

    .line 2581
    :cond_5
    const/4 v1, 0x0

    :goto_2
    const-wide/16 v4, 0x3a98

    if-eqz v1, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/like/rear/Panel;->widgetSince:J

    sub-long/2addr v8, v10

    cmp-long v8, v8, v4

    if-gez v8, :cond_6

    const/4 v8, 0x1

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    .line 2582
    :goto_3
    nop

    .line 2584
    if-nez v3, :cond_7

    if-eqz v1, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->widgetHasPicture()Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v1, Lcom/like/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    goto :goto_4

    .line 2585
    :cond_7
    move-object v9, v3

    :goto_4
    iget-object v10, v0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v10, v9}, Lcom/like/rear/StaticView;->setOfficialPicture(Landroid/graphics/Bitmap;)V

    .line 2586
    iget-boolean v9, v0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v9, :cond_8

    return-void

    .line 2587
    :cond_8
    iget-object v9, v0, Lcom/like/rear/Panel;->widgetButtons:Lcom/like/rear/CarWidgetButtons;

    iget-object v10, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v9, v10}, Lcom/like/rear/CarWidgetButtons;->read(Landroid/appwidget/AppWidgetHostView;)Ljava/util/List;

    move-result-object v9

    .line 2588
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v10

    if-nez v10, :cond_9

    return-void

    .line 2590
    :cond_9
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->widgetData()Lorg/json/JSONObject;

    move-result-object v10

    .line 2591
    if-eqz v1, :cond_15

    .line 2592
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 2593
    iget-object v13, v1, Lcom/like/rear/CarWidgetCache;->buttons:Ljava/util/List;

    invoke-static {v9, v13}, Lcom/like/rear/CarWidgetButtons;->fill(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    .line 2594
    if-ne v13, v9, :cond_b

    if-nez v10, :cond_a

    iget-object v14, v0, Lcom/like/rear/Panel;->widgetLast:Lorg/json/JSONObject;

    if-nez v14, :cond_b

    iget-object v14, v1, Lcom/like/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    if-eqz v14, :cond_a

    goto :goto_5

    :cond_a
    const/4 v14, 0x0

    goto :goto_6

    :cond_b
    :goto_5
    const/4 v14, 0x1

    .line 2596
    :goto_6
    const-wide/16 v6, 0x0

    if-nez v14, :cond_c

    iput-wide v6, v0, Lcom/like/rear/Panel;->widgetGapSince:J

    move-object v15, v3

    goto :goto_7

    .line 2597
    :cond_c
    move-object v15, v3

    iget-wide v2, v0, Lcom/like/rear/Panel;->widgetGapSince:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_d

    iget-object v2, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getWindowVisibility()I

    move-result v2

    if-eqz v2, :cond_e

    :cond_d
    iput-wide v11, v0, Lcom/like/rear/Panel;->widgetGapSince:J

    .line 2598
    :cond_e
    :goto_7
    if-eqz v14, :cond_10

    if-nez v8, :cond_f

    iget-wide v2, v0, Lcom/like/rear/Panel;->widgetGapSince:J

    sub-long/2addr v11, v2

    cmp-long v2, v11, v4

    if-gez v2, :cond_10

    :cond_f
    const/4 v6, 0x1

    goto :goto_8

    :cond_10
    const/4 v6, 0x0

    .line 2599
    :goto_8
    if-eqz v10, :cond_11

    iput-object v10, v0, Lcom/like/rear/Panel;->widgetLast:Lorg/json/JSONObject;

    .line 2600
    :cond_11
    if-eqz v6, :cond_12

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_9

    :cond_12
    move-object v2, v9

    :goto_9
    move-object v3, v15

    invoke-virtual {v1, v3, v10, v2}, Lcom/like/rear/CarWidgetCache;->keep(Landroid/graphics/Bitmap;Lorg/json/JSONObject;Ljava/util/List;)V

    .line 2601
    if-eqz v6, :cond_15

    .line 2602
    if-nez v10, :cond_14

    iget-object v2, v0, Lcom/like/rear/Panel;->widgetLast:Lorg/json/JSONObject;

    if-eqz v2, :cond_13

    iget-object v1, v0, Lcom/like/rear/Panel;->widgetLast:Lorg/json/JSONObject;

    goto :goto_a

    :cond_13
    iget-object v1, v1, Lcom/like/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    :goto_a
    move-object v10, v1

    .line 2603
    :cond_14
    move-object v9, v13

    .line 2606
    :cond_15
    iget-object v1, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-static {v1}, Lcom/like/rear/CarWidgetButtons;->prompt(Landroid/appwidget/AppWidgetHostView;)Lcom/like/rear/CarWidgetButtons$Prompt;

    move-result-object v1

    .line 2607
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v2

    .line 2608
    iget-object v3, v0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-nez v1, :cond_16

    const/4 v1, 0x0

    goto :goto_b

    :cond_16
    iget-object v1, v1, Lcom/like/rear/CarWidgetButtons$Prompt;->title:Ljava/lang/String;

    .line 2609
    :goto_b
    iget-object v4, v0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-nez v4, :cond_17

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8fd8\u6ca1\u6709\u7ed1\u5b9a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u7684\u5c0f\u7ec4\u4ef6\n\u8bf7\u5728\u624b\u673a\u4e0a\u6253\u5f00 DriveDeck \u7ed1\u5b9a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    .line 2610
    :cond_17
    if-nez v10, :cond_18

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u7b49\u5f85"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u5c0f\u7ec4\u4ef6\u66f4\u65b0\n\u8bf7\u786e\u8ba4\u5e94\u7528\u5df2\u767b\u5f55\u5e76\u7ed1\u5b9a\u8f66\u8f86"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_18
    const/4 v2, 0x0

    .line 2608
    :goto_c
    invoke-virtual {v3, v10, v9, v1, v2}, Lcom/like/rear/StaticView;->update(Lorg/json/JSONObject;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 2611
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->renderPreview()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_d

    .line 2612
    :catch_0
    move-exception v0

    :goto_d
    nop

    .line 2613
    return-void
.end method

.method private readWidgetSoon()V
    .locals 7

    .line 2616
    const/4 v0, 0x3

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-wide v3, v1, v2

    iget-object v5, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda5;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v5, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2617
    :cond_0
    return-void

    nop

    :array_0
    .array-data 8
        0x12c
        0x3e8
        0xbb8
    .end array-data
.end method

.method private rearCorner()I
    .locals 3

    .line 3423
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 3424
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v1

    .line 3425
    :goto_0
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 3426
    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 3427
    :cond_1
    if-eqz v1, :cond_3

    iget v0, v2, Landroid/graphics/Point;->x:I

    if-gtz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v0

    mul-int/lit16 v0, v0, 0x388

    int-to-float v0, v0

    iget v1, v2, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v0, 0x0

    :goto_2
    return v0
.end method

.method private rearWidgetHost()Landroid/appwidget/AppWidgetHost;
    .locals 2

    .line 2389
    iget-object v0, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    if-nez v0, :cond_0

    new-instance v0, Landroid/appwidget/AppWidgetHost;

    const/16 v1, 0x4358

    invoke-direct {v0, p0, v1}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    .line 2390
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    return-object v0
.end method

.method private recast()V
    .locals 4

    .line 930
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 931
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 932
    return-void
.end method

.method private refreshCatalog(Z)V
    .locals 2

    .line 1342
    iget-boolean v0, p0, Lcom/like/rear/Panel;->refreshingCatalog:Z

    if-eqz v0, :cond_1

    .line 1343
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->showPresetPicker()V

    .line 1344
    :cond_0
    return-void

    .line 1346
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->refreshingCatalog:Z

    .line 1347
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u5237\u65b0\u5e94\u7528\u5217\u8868\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1348
    :cond_2
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v0

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda114;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda114;-><init>(Lcom/like/rear/Panel;Z)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ForkJoinPool;->execute(Ljava/lang/Runnable;)V

    .line 1382
    return-void
.end method

.method private rejectWidgetBind(I)V
    .locals 1

    .line 2360
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 2361
    const/4 p1, 0x0

    iput p1, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 2362
    iput-boolean p1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2363
    return-void
.end method

.method private renderPickPreview()V
    .locals 10

    .line 2005
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x388

    const/16 v2, 0x23c

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2006
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 2007
    const/high16 v3, -0x1000000

    invoke-virtual {v9, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 2008
    iget-object v3, p0, Lcom/like/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/like/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, 0x0

    invoke-virtual {v9, v3, v2, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 2009
    :cond_0
    new-instance v8, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v8, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 2010
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2011
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2012
    const v2, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2013
    iget v4, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v5, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v2, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppW:F

    add-float v6, v2, v3

    iget v2, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppH:F

    add-float v7, v2, v3

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2014
    iget v2, p0, Lcom/like/rear/Panel;->boxW:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    iget v2, p0, Lcom/like/rear/Panel;->boxH:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 2015
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 2016
    const/high16 v3, 0x66000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2018
    iget v4, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v5, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v6, p0, Lcom/like/rear/Panel;->pickAppW:F

    add-float/2addr v6, v3

    iget v7, p0, Lcom/like/rear/Panel;->boxY:F

    move-object v3, v9

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2019
    iget v4, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v3, p0, Lcom/like/rear/Panel;->boxY:F

    iget v5, p0, Lcom/like/rear/Panel;->boxH:F

    add-float/2addr v5, v3

    iget v3, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v6, p0, Lcom/like/rear/Panel;->pickAppW:F

    add-float/2addr v6, v3

    iget v3, p0, Lcom/like/rear/Panel;->pickAppY:F

    iget v7, p0, Lcom/like/rear/Panel;->pickAppH:F

    add-float/2addr v7, v3

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2020
    iget v4, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v5, p0, Lcom/like/rear/Panel;->boxY:F

    iget v6, p0, Lcom/like/rear/Panel;->boxX:F

    iget v3, p0, Lcom/like/rear/Panel;->boxY:F

    iget v7, p0, Lcom/like/rear/Panel;->boxH:F

    add-float/2addr v7, v3

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2021
    iget v3, p0, Lcom/like/rear/Panel;->boxX:F

    iget v4, p0, Lcom/like/rear/Panel;->boxW:F

    add-float/2addr v4, v3

    iget v5, p0, Lcom/like/rear/Panel;->boxY:F

    iget v3, p0, Lcom/like/rear/Panel;->pickAppX:F

    iget v6, p0, Lcom/like/rear/Panel;->pickAppW:F

    add-float/2addr v6, v3

    iget v3, p0, Lcom/like/rear/Panel;->boxY:F

    iget v7, p0, Lcom/like/rear/Panel;->boxH:F

    add-float/2addr v7, v3

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2022
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 2023
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2024
    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2025
    const v1, -0xff3760

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2026
    iget v4, p0, Lcom/like/rear/Panel;->boxX:F

    iget v5, p0, Lcom/like/rear/Panel;->boxY:F

    iget v1, p0, Lcom/like/rear/Panel;->boxX:F

    iget v2, p0, Lcom/like/rear/Panel;->boxW:F

    add-float v6, v1, v2

    iget v1, p0, Lcom/like/rear/Panel;->boxY:F

    iget v2, p0, Lcom/like/rear/Panel;->boxH:F

    add-float v7, v1, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2028
    :cond_1
    iget-object v1, p0, Lcom/like/rear/Panel;->preview:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2029
    return-void
.end method

.method private repeat(Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 1

    .line 1201
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda72;

    invoke-direct {v0, p0, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda72;-><init>(Lcom/like/rear/Panel;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1209
    return-void
.end method

.method private report(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1719
    return-void
.end method

.method private requestPin(Ljava/lang/String;)V
    .locals 2

    .line 1894
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->pinAsked:Z

    .line 1895
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 1896
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 1897
    :cond_0
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "\u627e\u4e0d\u5230\u5e94\u7528\u7684\u684c\u9762\u5165\u53e3"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->pinFeedback(Ljava/lang/String;)V

    return-void

    .line 1899
    :cond_1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->shortcutLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/like/rear/Panel;->appShortcut(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 1900
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutManager;->updateShortcuts(Ljava/util/List;)Z

    .line 1901
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    move-result p1

    .line 1902
    if-eqz p1, :cond_2

    const-string p1, "\u5df2\u8bf7\u6c42\u6dfb\u52a0\uff0c\u5982\u6709\u7cfb\u7edf\u5f39\u7a97\u8bf7\u786e\u8ba4"

    goto :goto_0

    :cond_2
    const-string p1, "\u684c\u9762\u672a\u63a5\u53d7\u5feb\u6377\u65b9\u5f0f\u8bf7\u6c42\uff0c\u8bf7\u68c0\u67e5\u6743\u9650"

    :goto_0
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->pinFeedback(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1903
    goto :goto_1

    :catch_0
    move-exception p1

    const-string p1, "\u65e0\u6cd5\u6dfb\u52a0\u5feb\u6377\u65b9\u5f0f\uff0c\u8bf7\u68c0\u67e5\u684c\u9762\u6743\u9650"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->pinFeedback(Ljava/lang/String;)V

    .line 1904
    :goto_1
    return-void

    .line 1896
    :cond_3
    :goto_2
    const-string p1, "\u684c\u9762\u4e0d\u652f\u6301\u6dfb\u52a0\u5feb\u6377\u65b9\u5f0f\uff0c\u53ef\u957f\u6309 DriveDeck \u56fe\u6807\u4f7f\u7528"

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->pinFeedback(Ljava/lang/String;)V

    return-void
.end method

.method private restoreAfterHome()V
    .locals 1

    .line 136
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    .line 137
    :cond_0
    return-void
.end method

.method private retryLater()V
    .locals 4

    .line 517
    iget-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/like/rear/Panel;->retrying:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->wanted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->retrying:Z

    .line 519
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda28;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 523
    return-void

    .line 517
    :cond_1
    :goto_0
    return-void
.end method

.method private setSideScale(I)V
    .locals 3

    .line 3251
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sideScale"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3252
    iget-object v0, p0, Lcom/like/rear/Panel;->sideScaleLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8f66\u56fe\u5927\u5c0f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "%"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3253
    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {p1}, Lcom/like/rear/StaticView;->placePicture()V

    .line 3254
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 3255
    return-void
.end method

.method private setupShizuku()V
    .locals 3

    .line 815
    :try_start_0
    invoke-static {p0}, Lcom/like/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://shizuku.rikka.app/zh-hans/download/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 816
    :cond_0
    invoke-static {p0}, Lcom/like/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 817
    :cond_1
    invoke-static {p0}, Lcom/like/rear/Shizuku;->requestPermission(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->setupNote:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 818
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\uff0c\u8bf7\u624b\u52a8\u6253\u5f00 Shizuku"

    iput-object v0, p0, Lcom/like/rear/Panel;->setupNote:Ljava/lang/String;

    .line 819
    :goto_1
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    .line 820
    return-void
.end method

.method private setupStep(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/LinearLayout;
    .locals 7

    .line 804
    iget-object v0, p0, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 805
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 806
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const v3, -0x72726e

    const v4, -0x121217

    if-eqz p4, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v2, p1, v6, v5}, Lcom/like/rear/Ui;->mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1c

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 807
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {p1, p2, v2, v4}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v2}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 808
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-eqz p4, :cond_1

    const-string p2, "\u2713 "

    goto :goto_1

    :cond_1
    const-string p2, ""

    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    if-eqz p4, :cond_2

    move v3, v4

    :cond_2
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {p1, p2, p3, v3}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 809
    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 810
    if-eqz p5, :cond_4

    goto :goto_2

    :cond_4
    const v2, 0x3ee66666    # 0.45f

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 811
    return-object v0
.end method

.method private sheet(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 5

    .line 1591
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1592
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1593
    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1594
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const v2, -0xe1e1df

    const/high16 v3, 0x40c00000    # 6.0f

    const v4, -0xf2f2f2

    invoke-virtual {v1, v4, v2, v3}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1595
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v2, 0x41b00000    # 22.0f

    const v3, -0x121217

    invoke-virtual {v1, p2, v2, v3}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1596
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1597
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1598
    if-eqz p1, :cond_0

    .line 1599
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {p2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1600
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    sub-int/2addr p2, v1

    const/16 v1, 0x168

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, -0x2

    invoke-virtual {p1, p2, v1}, Landroid/view/Window;->setLayout(II)V

    .line 1601
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    .line 1602
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 1604
    :cond_0
    return-object v0
.end method

.method private varargs sheetRow(Landroid/widget/LinearLayout;[Landroid/widget/TextView;)V
    .locals 8

    .line 1607
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1608
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p2, v3

    .line 1609
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-virtual {p0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1610
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-lez v6, :cond_0

    const/4 v6, 0x6

    invoke-virtual {p0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1611
    :cond_0
    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1608
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1613
    :cond_1
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1614
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1615
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1616
    return-void
.end method

.method private static shortcutId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1867
    const-string v0, "com.lynkco.customer"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "open-lynk"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "open-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private showCar()V
    .locals 11

    .line 466
    iget-object v0, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 467
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 468
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    .line 469
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v4

    if-lez v4, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .line 470
    :goto_1
    iget-object v4, p0, Lcom/like/rear/Panel;->carBox:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    if-eqz v1, :cond_3

    move v6, v3

    goto :goto_2

    :cond_3
    move v6, v5

    :goto_2
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 471
    if-nez v1, :cond_4

    return-void

    .line 472
    :cond_4
    if-eqz v2, :cond_6

    iget-object v1, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    iget-object v1, v1, Lcom/like/rear/CarWidgetCache;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    :cond_5
    new-instance v1, Lcom/like/rear/CarWidgetCache;

    invoke-direct {v1, p0, v0}, Lcom/like/rear/CarWidgetCache;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    .line 473
    :cond_6
    const/4 v1, 0x0

    if-eqz v2, :cond_7

    iget-object v4, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    iget-object v4, v4, Lcom/like/rear/CarWidgetCache;->data:Lorg/json/JSONObject;

    goto :goto_3

    :cond_7
    move-object v4, v1

    .line 474
    :goto_3
    if-eqz v2, :cond_8

    iget-object v6, p0, Lcom/like/rear/Panel;->widgetCache:Lcom/like/rear/CarWidgetCache;

    iget-object v6, v6, Lcom/like/rear/CarWidgetCache;->photo:Landroid/graphics/Bitmap;

    goto :goto_4

    :cond_8
    move-object v6, v1

    :goto_4
    invoke-direct {p0, v6}, Lcom/like/rear/Panel;->previewOfficialCar(Landroid/graphics/Bitmap;)V

    .line 475
    invoke-direct {p0}, Lcom/like/rear/Panel;->fillUnlock()V

    .line 476
    if-eqz v4, :cond_9

    const-string v6, "updated"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_9
    if-nez v2, :cond_b

    iget-object v6, p0, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    if-eqz v6, :cond_a

    iget-object v6, p0, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    goto :goto_5

    :cond_a
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u7ed1\u5b9a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\u7684\u684c\u9762\u5c0f\u7ec4\u4ef6\u540e\u663e\u793a\u8f66\u51b5"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    .line 477
    :cond_b
    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v6, :cond_c

    const-string v6, "\u7b49\u5f85\u5c0f\u7ec4\u4ef6\u66f4\u65b0\uff0c\u8bf7\u786e\u8ba4\u5e94\u7528\u5df2\u767b\u5f55\u5e76\u7ed1\u5b9a\u8f66\u8f86"

    goto :goto_5

    :cond_c
    const-string v6, "\u6295\u5c4f\u540e\u663e\u793a\u8f66\u51b5"

    .line 478
    :goto_5
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 479
    iget-object v7, p0, Lcom/like/rear/Panel;->shownCar:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    return-void

    .line 480
    :cond_d
    iput-object v0, p0, Lcom/like/rear/Panel;->shownCar:Ljava/lang/String;

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 482
    if-nez v4, :cond_e

    goto :goto_6

    :cond_e
    const-string v1, "readings"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 483
    :goto_6
    move v7, v3

    :goto_7
    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_12

    .line 484
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 485
    if-nez v8, :cond_f

    goto :goto_9

    .line 486
    :cond_f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_10

    const-string v9, "  \u00b7  "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    :cond_10
    const-string v9, "icon"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "fuel"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    const-string v9, "\u6cb9 "

    goto :goto_8

    :cond_11
    const-string v9, "\u7535 "

    :goto_8
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "text"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    :goto_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 489
    :cond_12
    const-string v1, ""

    if-nez v4, :cond_13

    move-object v7, v1

    goto :goto_a

    :cond_13
    const-string v7, "range"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 490
    :goto_a
    iget-object v8, p0, Lcom/like/rear/Panel;->carRange:Landroid/widget/TextView;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_14

    goto :goto_b

    :cond_14
    const-string v1, "unit"

    const-string v9, "km"

    invoke-virtual {v4, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_b
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 491
    iget-object v1, p0, Lcom/like/rear/Panel;->carRange:Landroid/widget/TextView;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_15

    move v4, v5

    goto :goto_c

    :cond_15
    move v4, v3

    :goto_c
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 492
    iget-object v1, p0, Lcom/like/rear/Panel;->carFacts:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v1, p0, Lcom/like/rear/Panel;->carFacts:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_16

    move v0, v5

    goto :goto_d

    :cond_16
    move v0, v3

    :goto_d
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 494
    iget-object v0, p0, Lcom/like/rear/Panel;->carNote:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 495
    iget-object v0, p0, Lcom/like/rear/Panel;->carNote:Landroid/widget/TextView;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    move v1, v5

    goto :goto_e

    :cond_17
    move v1, v3

    :goto_e
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 496
    iget-object v0, p0, Lcom/like/rear/Panel;->bindButton:Landroid/widget/TextView;

    if-eqz v2, :cond_18

    move v3, v5

    :cond_18
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 497
    return-void
.end method

.method private showCarPage(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V
    .locals 2

    .line 2924
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda79;

    invoke-direct {v1, p0, p1, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda79;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    const-string p1, "car-page"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2925
    return-void
.end method

.method private showPresets()V
    .locals 10

    .line 1623
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1624
    const-string v1, "\u9884\u8bbe"

    invoke-direct {p0, v0, v1}, Lcom/like/rear/Panel;->sheet(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    .line 1625
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v4, "\u957f\u6309\u81ea\u5df1\u5b58\u7684\u9884\u8bbe\u53ef\u4ee5\u5220\u9664"

    invoke-virtual {v3, v4}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x6

    invoke-virtual {v2, v0, v3, v4}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1626
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1627
    iget-object v3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, v3}, Lcom/like/rear/PresetStore;->all(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/like/rear/PresetStore$Preset;

    .line 1628
    iget-object v5, v4, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v6

    iget-object v6, v6, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 1629
    iget-boolean v6, v4, Lcom/like/rear/PresetStore$Preset;->builtIn:Z

    if-eqz v6, :cond_0

    if-nez v5, :cond_0

    goto :goto_0

    .line 1630
    :cond_0
    iget-object v6, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v7, v4, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object v8, v4, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    new-instance v9, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;

    invoke-direct {v9, p0, v1, v4}, Lcom/like/rear/Panel$$ExternalSyntheticLambda63;-><init>(Lcom/like/rear/Panel;Landroid/app/Dialog;Lcom/like/rear/PresetStore$Preset;)V

    invoke-virtual {v6, v7, v8, v5, v9}, Lcom/like/rear/Ui;->option(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1631
    iget-boolean v7, v4, Lcom/like/rear/PresetStore$Preset;->builtIn:Z

    if-nez v7, :cond_1

    if-nez v5, :cond_1

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda64;

    invoke-direct {v5, p0, v4, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda64;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1637
    :cond_1
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/16 v5, 0x8

    invoke-virtual {v4, v2, v6, v5}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1638
    goto :goto_0

    .line 1639
    :cond_2
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1640
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1641
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x140

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1642
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda65;

    invoke-direct {v3, p0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda65;-><init>(Lcom/like/rear/Panel;Landroid/app/Dialog;)V

    const-string v4, "\u5bfc\u5165\u9884\u8bbe"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v6, v3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    .line 1646
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;

    invoke-direct {v4, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;-><init>(Landroid/app/Dialog;)V

    const-string v7, "\u5173\u95ed"

    invoke-virtual {v3, v7, v5, v6, v4}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    filled-new-array {v2, v3}, [Landroid/widget/TextView;

    move-result-object v2

    .line 1642
    invoke-direct {p0, v0, v2}, Lcom/like/rear/Panel;->sheetRow(Landroid/widget/LinearLayout;[Landroid/widget/TextView;)V

    .line 1647
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1648
    return-void
.end method

.method private showRearWidget(I)V
    .locals 0

    .line 2652
    iget-boolean p1, p0, Lcom/like/rear/Panel;->staging:Z

    if-eqz p1, :cond_0

    return-void

    .line 2653
    :cond_0
    iget-boolean p1, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 2654
    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 2655
    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    .line 2656
    return-void
.end method

.method private showUnlockPreview(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 7

    .line 755
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 756
    invoke-direct {p0, v0, p1}, Lcom/like/rear/Panel;->sheet(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    .line 757
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 758
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 759
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v4, 0x40c00000    # 6.0f

    const v5, -0xd9d9d7

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6, v4}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 760
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 761
    invoke-virtual {v2, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 762
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x20

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    sub-int/2addr p2, v4

    const/16 v4, 0x168

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v4, 0x24

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    sub-int/2addr p2, v4

    .line 763
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit16 p2, p2, 0x11e

    div-int/lit16 p2, p2, 0x1c4

    const/4 v5, -0x1

    invoke-direct {v4, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 764
    const/16 p2, 0xe

    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->dp(I)I

    move-result p2

    iput p2, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 765
    const-string p2, "\u539f\u8f66\u6295\u5c4f"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, v2}, Lcom/like/rear/Panel;->moving(Landroid/widget/ImageView;)Landroid/widget/FrameLayout;

    move-result-object v2

    :cond_0
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 766
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;

    invoke-direct {p2, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u5173\u95ed"

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v6, v4, p2}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda109;

    invoke-direct {v2, p0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda109;-><init>(Lcom/like/rear/Panel;Landroid/app/Dialog;)V

    const-string v5, "\u6fc0\u6d3b"

    invoke-virtual {p2, v5, v3, v4, v2}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    filled-new-array {p1, p2}, [Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/like/rear/Panel;->sheetRow(Landroid/widget/LinearLayout;[Landroid/widget/TextView;)V

    .line 767
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 768
    return-void
.end method

.method private shutdown()V
    .locals 2

    .line 3115
    iget-boolean v0, p0, Lcom/like/rear/Panel;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 3116
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->closed:Z

    .line 3117
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/like/rear/Panel;->unlockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3118
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->close()V

    .line 3119
    :cond_1
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/like/rear/Panel;->castDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 3120
    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    invoke-virtual {v0}, Lcom/like/rear/DebugLink;->close()V

    .line 3121
    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/like/rear/Shizuku;->setListener(Lcom/like/rear/Shizuku$Listener;)V

    .line 3122
    sget-object v1, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    if-ne v1, p0, :cond_3

    sput-object v0, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    .line 3123
    :cond_3
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->homePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3124
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 3125
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 3126
    iget-object v0, p0, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 3127
    return-void
.end method

.method private startRearGuard()V
    .locals 3

    .line 3028
    const-class v0, Lcom/like/rear/Shizuku;

    monitor-enter v0

    .line 3029
    :try_start_0
    iget-boolean v1, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/like/rear/Shizuku;->startKeepAlive(Landroid/content/Context;IZ)V

    .line 3030
    :cond_0
    monitor-exit v0

    .line 3031
    return-void

    .line 3030
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private syncMakerCard()V
    .locals 15

    .line 991
    iget-object v0, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 992
    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    iput-object v1, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    .line 993
    :cond_0
    return-void

    .line 995
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v0

    if-lez v0, :cond_2

    iget-boolean v0, p0, Lcom/like/rear/Panel;->makerRefused:Z

    if-nez v0, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v3

    :goto_0
    iget-boolean v4, p0, Lcom/like/rear/Panel;->shown:Z

    if-eqz v4, :cond_3

    if-eqz v0, :cond_3

    iget-boolean v4, p0, Lcom/like/rear/Panel;->makerOpen:Z

    if-eqz v4, :cond_3

    move v4, v2

    goto :goto_1

    :cond_3
    move v4, v3

    .line 996
    :goto_1
    iget-object v5, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    if-eqz v0, :cond_4

    move v7, v3

    goto :goto_2

    :cond_4
    move v7, v6

    :goto_2
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 997
    iget-object v5, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    iget-boolean v7, p0, Lcom/like/rear/Panel;->makerOpen:Z

    if-eqz v7, :cond_5

    move v7, v3

    goto :goto_3

    :cond_5
    move v7, v6

    :goto_3
    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 999
    iget-boolean v5, p0, Lcom/like/rear/Panel;->shown:Z

    const-string v7, "LinxWidget"

    const/16 v8, 0x4359

    if-eqz v5, :cond_6

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/like/rear/Panel;->makerOpen:Z

    if-nez v0, :cond_6

    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v5, Landroid/appwidget/AppWidgetHost;

    invoke-direct {v5, p0, v8}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0, v0, v5}, Lcom/like/rear/Panel;->makerId(Landroid/appwidget/AppWidgetManager;Landroid/appwidget/AppWidgetHost;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1000
    goto :goto_4

    :catch_0
    move-exception v0

    const-string v5, "maker\'s card in advance"

    invoke-static {v7, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1001
    :cond_6
    :goto_4
    if-nez v4, :cond_8

    .line 1002
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/like/rear/Panel;->makerAgain:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1003
    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    iput-object v1, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    .line 1004
    :cond_7
    iget-object v0, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1005
    iput-object v1, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    .line 1006
    return-void

    .line 1008
    :cond_8
    iget-object v0, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_9

    return-void

    .line 1009
    :cond_9
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 1010
    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    .line 1011
    if-nez v4, :cond_a

    return-void

    .line 1012
    :cond_a
    iget-object v5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0x72726e

    const-string v11, "\u6b63\u5728\u52a0\u8f7d\u2026"

    invoke-virtual {v5, v11, v9, v10}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 1013
    const/16 v9, 0x11

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1014
    iput-boolean v3, p0, Lcom/like/rear/Panel;->makerFilled:Z

    .line 1015
    new-instance v9, Lcom/like/rear/Panel$5;

    invoke-direct {v9, p0, p0, v8, v5}, Lcom/like/rear/Panel$5;-><init>(Lcom/like/rear/Panel;Landroid/content/Context;ILandroid/widget/TextView;)V

    iput-object v9, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    .line 1029
    :try_start_1
    iget-object v8, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-direct {p0, v0, v8}, Lcom/like/rear/Panel;->makerId(Landroid/appwidget/AppWidgetManager;Landroid/appwidget/AppWidgetHost;)I

    move-result v0

    .line 1030
    iget-object v8, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v8, p0, v0, v4}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    .line 1031
    iget-boolean v8, p0, Lcom/like/rear/Panel;->makerFilled:Z

    if-eqz v8, :cond_b

    move v8, v3

    goto :goto_5

    :cond_b
    const/4 v8, 0x4

    :goto_5
    invoke-virtual {v0, v8}, Landroid/appwidget/AppWidgetHostView;->setVisibility(I)V

    .line 1032
    iget-object v8, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1033
    iget-object v8, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1035
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->screenWidthDp:I

    add-int/lit8 v5, v5, -0x48

    .line 1036
    const-string v8, "com.lynkco.customer"

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    move-object v4, v1

    goto :goto_6

    :cond_c
    invoke-static {v4}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v4

    .line 1037
    :goto_6
    if-nez v4, :cond_d

    const/16 v8, 0x180

    goto :goto_7

    :cond_d
    iget v8, v4, Lcom/like/rear/CarWidgetProfile;->widthDp:I

    :goto_7
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v13

    if-nez v4, :cond_e

    const/16 v4, 0xa4

    :goto_8
    move v14, v4

    goto :goto_9

    :cond_e
    iget v4, v4, Lcom/like/rear/CarWidgetProfile;->heightDp:I

    const/16 v8, 0xaa

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_8

    .line 1038
    :goto_9
    int-to-float v4, v5

    int-to-float v5, v13

    div-float/2addr v4, v5

    .line 1039
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    .line 1040
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetHostView;->setPivotX(F)V

    .line 1041
    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetHostView;->setPivotY(F)V

    .line 1042
    invoke-virtual {v0, v4}, Landroid/appwidget/AppWidgetHostView;->setScaleX(F)V

    .line 1043
    invoke-virtual {v0, v4}, Landroid/appwidget/AppWidgetHostView;->setScaleY(F)V

    .line 1044
    iget-object v5, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v13}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    invoke-virtual {p0, v14}, Lcom/like/rear/Panel;->dp(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1045
    iget-object v5, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    int-to-float v8, v14

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    iput v4, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1046
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    move-object v9, v0

    move v11, v13

    move v12, v14

    invoke-virtual/range {v9 .. v14}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 1047
    iget-object v4, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v4}, Landroid/appwidget/AppWidgetHost;->startListening()V

    .line 1048
    iput-object v0, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    .line 1049
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/like/rear/Panel;->makerAgain:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1050
    iget-boolean v0, p0, Lcom/like/rear/Panel;->makerFilled:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/like/rear/Panel;->makerAgain:Ljava/lang/Runnable;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a

    .line 1051
    :cond_f
    iput v3, p0, Lcom/like/rear/Panel;->makerTries:I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1058
    :goto_a
    goto :goto_b

    .line 1052
    :catch_1
    move-exception v0

    .line 1053
    const-string v3, "maker\'s card on the home page"

    invoke-static {v7, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1054
    iput-boolean v2, p0, Lcom/like/rear/Panel;->makerRefused:Z

    .line 1055
    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 1056
    iput-object v1, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    .line 1057
    iget-object v0, p0, Lcom/like/rear/Panel;->makerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1059
    :goto_b
    return-void
.end method

.method private syncStaticWidget()V
    .locals 13

    .line 2511
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->widgetStatePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2512
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->autoBindCarWidget()V

    .line 2513
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result v0

    .line 2514
    iget-boolean v1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_1

    if-lez v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 2515
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/like/rear/Panel;->workAsked:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2516
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/like/rear/Panel;->workAsked:Ljava/lang/String;

    .line 2517
    iget-object v4, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda71;

    invoke-direct {v5, p0, v3}, Lcom/like/rear/Panel$$ExternalSyntheticLambda71;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2519
    :cond_2
    const/4 v3, 0x0

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    if-nez v1, :cond_3

    goto/16 :goto_1

    .line 2528
    :cond_3
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    if-ne v1, v0, :cond_4

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v4, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    if-eq v1, v4, :cond_7

    .line 2529
    :cond_4
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_5

    .line 2530
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v4, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 2531
    :cond_5
    iput-object v3, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    .line 2532
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 2533
    if-eqz v1, :cond_7

    .line 2534
    invoke-direct {p0}, Lcom/like/rear/Panel;->rearWidgetHost()Landroid/appwidget/AppWidgetHost;

    move-result-object v4

    .line 2535
    iget-object v5, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v5, v0, v1}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    .line 2536
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetHostView;->setAlpha(F)V

    .line 2537
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetHostView;->setImportantForAccessibility(I)V

    .line 2538
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x366

    const/16 v8, 0x12c

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2539
    invoke-static {v1}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v0

    .line 2540
    if-eqz v0, :cond_6

    .line 2541
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 2542
    iget-object v2, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v0, Lcom/like/rear/CarWidgetProfile;->widthDp:I

    int-to-float v6, v6

    mul-float/2addr v6, v1

    .line 2543
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v7, v0, Lcom/like/rear/CarWidgetProfile;->heightDp:I

    int-to-float v7, v7

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v5, v6, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2542
    invoke-virtual {v2, v5}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2544
    iget-object v7, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    iget v9, v0, Lcom/like/rear/CarWidgetProfile;->widthDp:I

    iget v10, v0, Lcom/like/rear/CarWidgetProfile;->heightDp:I

    iget v11, v0, Lcom/like/rear/CarWidgetProfile;->widthDp:I

    iget v12, v0, Lcom/like/rear/CarWidgetProfile;->heightDp:I

    invoke-virtual/range {v7 .. v12}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 2546
    :cond_6
    invoke-virtual {v4}, Landroid/appwidget/AppWidgetHost;->startListening()V

    .line 2547
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/like/rear/Panel;->widgetSince:J

    .line 2548
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/like/rear/Panel;->widgetGapSince:J

    .line 2549
    iput-object v3, p0, Lcom/like/rear/Panel;->widgetLast:Lorg/json/JSONObject;

    .line 2550
    invoke-direct {p0}, Lcom/like/rear/Panel;->readWidgetSoon()V

    .line 2553
    :cond_7
    invoke-direct {p0}, Lcom/like/rear/Panel;->publishStaticState()V

    .line 2554
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/like/rear/Panel;->widgetStatePoll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x708

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2555
    :cond_8
    return-void

    .line 2520
    :cond_9
    :goto_1
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a

    .line 2521
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 2522
    :cond_a
    iput-object v3, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    .line 2523
    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 2524
    :cond_b
    invoke-direct {p0}, Lcom/like/rear/Panel;->publishStaticState()V

    .line 2525
    return-void
.end method

.method private syncTrial()V
    .locals 2

    .line 780
    iget-object v0, p0, Lcom/like/rear/Panel;->trialShown:Ljava/lang/String;

    invoke-direct {p0}, Lcom/like/rear/Panel;->trialState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 781
    :cond_0
    invoke-static {p0}, Lcom/like/rear/Trial;->open(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->chargePreview:Z

    .line 782
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildLook()V

    .line 783
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 784
    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v0}, Lcom/like/rear/StaticView;->chargeSwitched()V

    .line 785
    :cond_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 786
    return-void
.end method

.method private syncUnlock()V
    .locals 2

    .line 789
    invoke-static {}, Lcom/like/rear/License;->ok()Z

    move-result v0

    .line 790
    sget-boolean v1, Lcom/like/rear/License;->unlocked:Z

    if-eq v0, v1, :cond_4

    if-nez v0, :cond_0

    invoke-static {}, Lcom/like/rear/License;->refused()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 791
    :cond_0
    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->endFraming()V

    .line 792
    :cond_1
    if-nez v0, :cond_2

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/like/rear/Panel;->chargePreview:Z

    .line 793
    :cond_2
    sput-boolean v0, Lcom/like/rear/License;->unlocked:Z

    .line 794
    invoke-virtual {p0}, Lcom/like/rear/Panel;->rebuildSettings()V

    .line 795
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 796
    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v0}, Lcom/like/rear/StaticView;->chargeSwitched()V

    .line 797
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 798
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->setupShown:Ljava/lang/String;

    .line 799
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 800
    return-void

    .line 790
    :cond_4
    :goto_0
    return-void
.end method

.method private tile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageView;
    .locals 6

    .line 1804
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1805
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1806
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x40c00000    # 6.0f

    const v4, -0xd9d9d7

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1807
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 1808
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1809
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p0, p5}, Lcom/like/rear/Panel;->dp(I)I

    move-result p5

    invoke-direct {v3, v4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1810
    iget-object p5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x72726e

    invoke-virtual {p5, p3, v3, v4}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p5

    .line 1811
    const/16 v3, 0x11

    invoke-virtual {p5, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1812
    const/4 v3, 0x5

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {p5, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1813
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p4}, Lcom/like/rear/Panel;->dp(I)I

    move-result p4

    const/4 v4, -0x2

    invoke-direct {v3, p4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1814
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1815
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1816
    new-instance p2, Lcom/like/rear/Panel$$ExternalSyntheticLambda106;

    invoke-direct {p2, p6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda106;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1817
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1818
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lez p3, :cond_0

    const/16 p3, 0x8

    invoke-virtual {p0, p3}, Lcom/like/rear/Panel;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1819
    :cond_0
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1820
    return-object v1
.end method

.method private trialState()Ljava/lang/String;
    .locals 4

    .line 777
    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/like/rear/Trial;->running(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/like/rear/Trial;->ends(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    div-long/2addr v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "over"

    :goto_0
    return-object v0
.end method

.method private viewOf(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;
    .locals 1

    .line 3225
    iget-object v0, p1, Lcom/like/rear/PresetStore$Preset;->view:Lcom/like/rear/PresetStore$View;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->view:Lcom/like/rear/PresetStore$View;

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->defaultView(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private watchLicense()V
    .locals 1

    .line 771
    invoke-static {p0}, Lcom/like/rear/License;->maintain(Landroid/content/Context;)V

    .line 772
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncUnlock()V

    .line 773
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda26;-><init>(Lcom/like/rear/Panel;)V

    invoke-static {p0, v0}, Lcom/like/rear/Trial;->maintain(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 774
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncTrial()V

    .line 775
    return-void
.end method

.method private widgetData()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 2502
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v0

    .line 2503
    :goto_0
    if-nez v0, :cond_1

    move-object v2, v1

    goto :goto_1

    :cond_1
    iget-object v2, v0, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/like/rear/CarWidgetButtons;->resources(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    .line 2504
    :goto_1
    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/CarWidgetProfile;->summary(Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/CarWidgetReadings;->page(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 2505
    :goto_2
    if-eqz v1, :cond_4

    iget-object v3, p0, Lcom/like/rear/Panel;->debugCharge:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->debugCharge:Ljava/lang/String;

    goto :goto_3

    :cond_3
    iget-object v3, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v3, v2}, Lcom/like/rear/CarWidgetProfile;->charge(Landroid/view/View;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    const-string v2, "charge"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2506
    :cond_4
    return-object v1
.end method

.method private widgetNote(Ljava/lang/String;)V
    .locals 1

    .line 2221
    iput-object p1, p0, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    .line 2222
    invoke-direct {p0}, Lcom/like/rear/Panel;->showCar()V

    .line 2223
    const-string p1, "setup"

    iget-object v0, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    .line 2224
    :cond_0
    return-void
.end method

.method private zoomNow()F
    .locals 1

    .line 1161
    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/like/rear/Panel;->widgetZoom:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->scale:F

    :goto_0
    return v0
.end method


# virtual methods
.method activePreset()Lcom/like/rear/PresetStore$Preset;
    .locals 1

    .line 2841
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, v0}, Lcom/like/rear/PresetStore;->active(Landroid/content/Context;Landroid/content/SharedPreferences;)Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    return-object v0
.end method

.method answerWidget(Ljava/lang/String;Z)Z
    .locals 1

    .line 2641
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-static {v0, p1, p2}, Lcom/like/rear/CarWidgetButtons;->answer(Landroid/appwidget/AppWidgetHostView;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2642
    :goto_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->readWidgetSoon()V

    .line 2643
    return p1
.end method

.method appShortcut(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ShortcutInfo;
    .locals 4

    .line 1858
    :try_start_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1859
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xc0

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1860
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1861
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1862
    invoke-static {v1}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1863
    goto :goto_0

    :catch_0
    move-exception v0

    const v0, 0x1080093

    invoke-static {p0, v0}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v0

    .line 1864
    :goto_0
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;

    invoke-static {p1}, Lcom/like/rear/Panel;->shortcutId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    .line 1865
    invoke-virtual {p2, v0}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/like/rear/OpenLynk;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "app"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 1864
    return-object p1
.end method

.method apply()V
    .locals 5

    .line 2084
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v0

    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x41f00000    # 30.0f

    sub-float v0, v1, v0

    iget v2, p0, Lcom/like/rear/Panel;->width:I

    add-int/lit8 v2, v2, -0x1e

    int-to-float v2, v2

    iget v3, p0, Lcom/like/rear/Panel;->left:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    .line 2085
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fh()F

    move-result v0

    iget v2, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v0, v2

    sub-float/2addr v1, v0

    iget v0, p0, Lcom/like/rear/Panel;->height:I

    add-int/lit8 v0, v0, -0x1e

    int-to-float v0, v0

    iget v2, p0, Lcom/like/rear/Panel;->top:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    .line 2086
    iget-object v0, p0, Lcom/like/rear/Panel;->zoomValue:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->zoomValue:Landroid/widget/TextView;

    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    invoke-static {v1}, Lcom/like/rear/Panel;->percent(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2087
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->values:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->values:Landroid/widget/TextView;

    iget v1, p0, Lcom/like/rear/Panel;->left:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p0, Lcom/like/rear/Panel;->top:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "X "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "      Y "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2088
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->cropValues:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->cropValues:Landroid/widget/TextView;

    iget v1, p0, Lcom/like/rear/Panel;->width:I

    iget v2, p0, Lcom/like/rear/Panel;->height:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u88c1\u5207 \u5bbd "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00d7 \u9ad8 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08\u80cc\u5c4f 904 \u00d7 572\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2089
    :cond_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 2090
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "left"

    iget v2, p0, Lcom/like/rear/Panel;->left:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "top"

    iget v2, p0, Lcom/like/rear/Panel;->top:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "scale"

    iget v2, p0, Lcom/like/rear/Panel;->scale:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cutY"

    iget v2, p0, Lcom/like/rear/Panel;->cutY:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cutH"

    iget v2, p0, Lcom/like/rear/Panel;->cutH:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2091
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateGpuGeometry()V

    .line 2092
    return-void
.end method

.method applyCrop()V
    .locals 3

    .line 1967
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cropW"

    iget v2, p0, Lcom/like/rear/Panel;->width:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cropH"

    iget v2, p0, Lcom/like/rear/Panel;->height:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1968
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 1969
    return-void
.end method

.method applyMode()V
    .locals 12

    .line 3156
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    .line 3157
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 3158
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3159
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->fillBackgrounds()V

    .line 3161
    :cond_1
    iget-object v1, p0, Lcom/like/rear/Panel;->mode3d:Landroid/widget/TextView;

    if-eqz v1, :cond_6

    .line 3162
    iget-object v1, p0, Lcom/like/rear/Panel;->mode3d:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/like/rear/Panel;->modeStatic:Landroid/widget/TextView;

    filled-new-array {v1, v4}, [Landroid/widget/TextView;

    move-result-object v1

    move v4, v3

    :goto_1
    const/4 v5, 0x2

    if-ge v4, v5, :cond_6

    aget-object v5, v1, v4

    .line 3163
    iget-object v6, p0, Lcom/like/rear/Panel;->modeStatic:Landroid/widget/TextView;

    const/4 v7, 0x1

    if-ne v5, v6, :cond_2

    move v6, v7

    goto :goto_2

    :cond_2
    move v6, v3

    :goto_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v8

    if-ne v6, v8, :cond_3

    goto :goto_3

    :cond_3
    move v7, v3

    .line 3164
    :goto_3
    iget-object v6, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const v8, -0x121217

    const/high16 v9, 0x40800000    # 4.0f

    iget-object v10, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-eqz v7, :cond_4

    invoke-virtual {v10, v8, v3, v9}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    goto :goto_4

    :cond_4
    const v11, -0xd9d9d7

    invoke-virtual {v10, v3, v11, v9}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    :goto_4
    invoke-virtual {v6, v9}, Lcom/like/rear/Ui;->press(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3165
    if-eqz v7, :cond_5

    const v8, -0xf4f4f4

    :cond_5
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3162
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3168
    :cond_6
    iget-object v1, p0, Lcom/like/rear/Panel;->modeStatic:Landroid/widget/TextView;

    if-eqz v1, :cond_a

    .line 3169
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v1

    .line 3170
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v5, p0, Lcom/like/rear/Panel;->modeStatic:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v1}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 3171
    iget-object v4, p0, Lcom/like/rear/Panel;->modeNote:Landroid/widget/TextView;

    if-eqz v1, :cond_7

    const-string v1, ""

    goto :goto_5

    :cond_7
    sget-boolean v1, Lcom/like/rear/License;->unlocked:Z

    if-eqz v1, :cond_8

    const-string v1, "\u8fd8\u4e0d\u652f\u6301\u8fd9\u4e2a\u5e94\u7528\u7684\u5c0f\u7ec4\u4ef6\uff0c\u53ea\u80fd\u7528 3D \u6295\u5c4f\u3002"

    goto :goto_5

    :cond_8
    const-string v1, "\u8fd9\u4e2a\u5e94\u7528\u53ea\u652f\u6301 3D \u6295\u5c4f\uff0c\u9700\u8981\u6fc0\u6d3b\u5b8c\u6574\u7248\u3002"

    :goto_5
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3172
    iget-object v1, p0, Lcom/like/rear/Panel;->modeNote:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/like/rear/Panel;->modeNote:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->length()I

    move-result v4

    if-lez v4, :cond_9

    move v4, v3

    goto :goto_6

    :cond_9
    move v4, v2

    :goto_6
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3174
    :cond_a
    iget-object v1, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_b

    move v4, v3

    goto :goto_7

    :cond_b
    move v4, v2

    :goto_7
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3175
    :cond_c
    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_d

    move v4, v2

    goto :goto_8

    :cond_d
    move v4, v3

    :goto_8
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3176
    :cond_e
    iget-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v1, :cond_10

    iget-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v0, :cond_f

    move v4, v3

    goto :goto_9

    :cond_f
    move v4, v2

    :goto_9
    invoke-virtual {v1, v4}, Lcom/like/rear/StaticView;->setVisibility(I)V

    .line 3177
    :cond_10
    iget-object v1, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    if-eqz v1, :cond_12

    iget-object v1, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    if-eqz v0, :cond_11

    move v4, v2

    goto :goto_a

    :cond_11
    move v4, v3

    :goto_a
    invoke-virtual {v1, v4}, Lcom/like/rear/RearClock;->setVisibility(I)V

    .line 3178
    :cond_12
    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v1, :cond_13

    invoke-direct {p0}, Lcom/like/rear/Panel;->closeCast()V

    .line 3179
    :cond_13
    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/like/rear/Panel;->widgetNeedsApp()Z

    move-result v1

    if-nez v1, :cond_15

    :cond_14
    iget-object v1, p0, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    invoke-virtual {v1}, Lcom/like/rear/WidgetWaker;->close()V

    .line 3180
    :cond_15
    iget-object v1, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-eqz v0, :cond_16

    goto :goto_b

    :cond_16
    move v2, v3

    :goto_b
    invoke-virtual {v1, v2}, Lcom/like/rear/CastGpuView;->setVisibility(I)V

    .line 3181
    :cond_17
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncStaticWidget()V

    .line 3182
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 3183
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 3184
    if-nez v0, :cond_18

    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/like/rear/Panel;->openSurface()V

    .line 3185
    :cond_18
    return-void
.end method

.method applyPreset(Ljava/lang/String;)V
    .locals 5

    .line 1573
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, v0, p1}, Lcom/like/rear/PresetStore;->select(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    .line 1574
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    .line 1575
    iget-boolean v1, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 1576
    :cond_0
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->viewOf(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;

    move-result-object v1

    .line 1578
    iget-object v2, p1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {v2}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "3d"

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "mode"

    const-string v4, "static"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    .line 1580
    invoke-virtual {p0}, Lcom/like/rear/Panel;->rebuildSettings()V

    .line 1581
    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->loadView(Lcom/like/rear/PresetStore$View;)V

    .line 1582
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 1583
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 1584
    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/like/rear/Panel;->appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5207\u6362\u5230\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1585
    iget-boolean p1, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    goto :goto_1

    .line 1586
    :cond_2
    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1587
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 1588
    return-void
.end method

.method askZoom()V
    .locals 9

    .line 1179
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1180
    const-string v1, "\u7f29\u653e\uff0815\u2013200%\uff09"

    invoke-direct {p0, v0, v1}, Lcom/like/rear/Panel;->sheet(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    .line 1181
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-direct {p0}, Lcom/like/rear/Panel;->zoomNow()F

    move-result v3

    invoke-static {v3}, Lcom/like/rear/Panel;->percent(F)Ljava/lang/String;

    move-result-object v3

    const-string v4, "%"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u4f8b\u5982 44.5"

    invoke-virtual {v2, v4, v3}, Lcom/like/rear/Ui;->field(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 1182
    const/16 v3, 0x2002

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 1183
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1184
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1185
    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1186
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1187
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;

    invoke-direct {v5, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;-><init>(Landroid/app/Dialog;)V

    const-string v6, "\u53d6\u6d88"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v7, v8, v5}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iget-object v5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda53;

    invoke-direct {v6, p0, v2, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda53;-><init>(Lcom/like/rear/Panel;Landroid/widget/EditText;Landroid/app/Dialog;)V

    const-string v7, "\u786e\u5b9a"

    invoke-virtual {v5, v7, v3, v8, v6}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    filled-new-array {v4, v3}, [Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/like/rear/Panel;->sheetRow(Landroid/widget/LinearLayout;[Landroid/widget/TextView;)V

    .line 1195
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1196
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1197
    invoke-virtual {v2}, Landroid/widget/EditText;->requestFocus()Z

    .line 1198
    return-void
.end method

.method attach(Lcom/like/rear/Screen;)V
    .locals 7

    .line 2696
    iput-object p1, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    .line 2697
    invoke-virtual {p1}, Lcom/like/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2698
    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 2699
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 2700
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 2701
    const/4 v3, 0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 2702
    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2703
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2704
    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 2705
    iget-boolean v2, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v2, :cond_0

    .line 2706
    invoke-virtual {p1, v0}, Lcom/like/rear/Screen;->setContentView(Landroid/view/View;)V

    .line 2707
    invoke-direct {p0, p1, v0}, Lcom/like/rear/Panel;->attachRearWidget(Lcom/like/rear/Screen;Landroid/widget/FrameLayout;)V

    .line 2708
    return-void

    .line 2710
    :cond_0
    new-instance v2, Lcom/like/rear/CastGpuView;

    new-instance v3, Lcom/like/rear/Panel$11;

    invoke-direct {v3, p0, p1}, Lcom/like/rear/Panel$11;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/Screen;)V

    const/16 v4, 0x260

    const/16 v5, 0x52c

    invoke-direct {v2, p1, v4, v5, v3}, Lcom/like/rear/CastGpuView;-><init>(Landroid/content/Context;IILcom/like/rear/CastGpuView$Listener;)V

    iput-object v2, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    .line 2726
    iget-object v2, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda138;

    invoke-direct {v3, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda138;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v3}, Lcom/like/rear/CastGpuView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2727
    iget-object v2, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda139;

    invoke-direct {v3, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda139;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v3}, Lcom/like/rear/CastGpuView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2728
    iget-object v2, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2729
    iput-object v0, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    .line 2730
    new-instance v2, Lcom/like/rear/StaticView;

    invoke-direct {v2, p1, p0}, Lcom/like/rear/StaticView;-><init>(Landroid/app/Activity;Lcom/like/rear/Panel;)V

    iput-object v2, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    .line 2731
    iget-object v2, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/like/rear/StaticView;->setClickable(Z)V

    .line 2732
    iget-object v2, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2733
    new-instance v2, Lcom/like/rear/RearClock;

    invoke-direct {v2, p1, p0}, Lcom/like/rear/RearClock;-><init>(Landroid/content/Context;Lcom/like/rear/Panel;)V

    iput-object v2, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    .line 2734
    iget-object v2, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v5, 0x800035

    const/4 v6, -0x2

    invoke-direct {v3, v6, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2735
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    .line 2736
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2737
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2738
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/16 v3, 0x22

    const/16 v5, 0x16

    invoke-virtual {v2, v3, v5, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2739
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 2740
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 2741
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2742
    const/high16 v2, -0x27000000

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2743
    const/high16 v2, 0x42300000    # 44.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2744
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2745
    iget-object v1, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2746
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2747
    invoke-direct {p0}, Lcom/like/rear/Panel;->cameraWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 2748
    iget-object v2, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2749
    iget-object v1, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-virtual {v1}, Lcom/like/rear/TouchLock;->reset()V

    .line 2750
    new-instance v1, Lcom/like/rear/PinPad;

    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Lcom/like/rear/Panel;->cameraWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x44620000    # 904.0f

    div-float/2addr v3, v5

    iget-object v5, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda140;

    invoke-direct {v6, v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda140;-><init>(Lcom/like/rear/StaticView;)V

    invoke-direct {v1, p1, v2, v3, v6}, Lcom/like/rear/PinPad;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;FLjava/util/function/Consumer;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    .line 2751
    iget-object v1, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2752
    invoke-virtual {p1, v0}, Lcom/like/rear/Screen;->setContentView(Landroid/view/View;)V

    .line 2753
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 2754
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 2755
    return-void
.end method

.method autoProject()V
    .locals 3

    .line 1933
    iget-boolean v0, p0, Lcom/like/rear/Panel;->autoProjected:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "setupDone"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1934
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->autoProjected:Z

    .line 1935
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1936
    return-void

    .line 1933
    :cond_1
    :goto_0
    return-void
.end method

.method beginAssistance(Z)V
    .locals 1

    .line 3354
    const-string v0, "\u6b63\u5728\u8fde\u63a5\u2026"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->debugButtonText(Ljava/lang/String;)V

    .line 3355
    new-instance v0, Lcom/like/rear/DebugLink;

    invoke-direct {v0, p0}, Lcom/like/rear/DebugLink;-><init>(Lcom/like/rear/Panel;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    .line 3356
    iget-object v0, p0, Lcom/like/rear/Panel;->debug:Lcom/like/rear/DebugLink;

    invoke-virtual {v0, p1}, Lcom/like/rear/DebugLink;->start(Z)V

    .line 3357
    return-void
.end method

.method boundCarWidgetId()I
    .locals 4

    .line 2207
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 2208
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/like/rear/CarWidgetProfile;->forProvider(Landroid/appwidget/AppWidgetProviderInfo;)Lcom/like/rear/CarWidgetProfile;

    move-result-object v1

    .line 2209
    if-eqz v1, :cond_0

    iget-object v1, v1, Lcom/like/rear/CarWidgetProfile;->pkg:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v2, v0

    :cond_0
    return v2
.end method

.method buildAdvanced()V
    .locals 0

    .line 1217
    return-void
.end method

.method buildBackgrounds()V
    .locals 8

    .line 1746
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    const/16 v1, 0xc

    if-eqz v0, :cond_1

    .line 1747
    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1748
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3, v1}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1749
    return-void

    .line 1751
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    .line 1752
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v2, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3, v1}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1753
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1754
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1755
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    .line 1756
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1757
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1758
    invoke-static {p0}, Lcom/like/rear/Trial;->open(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 1759
    :cond_2
    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-nez v0, :cond_3

    .line 1760
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "M\u6708d\u65e5 HH:mm"

    sget-object v5, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    .line 1761
    invoke-static {p0}, Lcom/like/rear/Trial;->ends(Landroid/content/Context;)J

    move-result-wide v6

    invoke-direct {v4, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u300c\u6781\u591c\u9006\u5149\u300d\u548c\u5145\u7535\u6548\u679c\u514d\u8d39\u4f53\u9a8c\u5230 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1760
    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x72726e

    invoke-virtual {v2, v3, v4, v5}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v0, v1, v2, v3}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1763
    :cond_3
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 1764
    const-string v2, "chargeGreen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda41;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda41;-><init>(Lcom/like/rear/Panel;)V

    .line 1763
    const-string v2, "\u5145\u7535\u65f6\u5207\u6362\u80cc\u666f"

    const-string v3, ""

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 1769
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    iget-boolean v4, p0, Lcom/like/rear/Panel;->chargePreview:Z

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda42;

    invoke-direct {v5, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda42;-><init>(Lcom/like/rear/Panel;)V

    const-string v2, "\u9884\u89c8\u5145\u7535\u6548\u679c"

    const-string v3, ""

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 1775
    return-void
.end method

.method buildHome()V
    .locals 16

    .line 354
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 355
    iget-object v1, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 356
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 357
    const/4 v5, 0x6

    invoke-virtual {v0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 358
    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 359
    iget-object v5, v0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    new-instance v2, Lcom/like/rear/Dots$Text;

    const v5, 0x40833333    # 4.1f

    invoke-direct {v2, v0, v5}, Lcom/like/rear/Dots$Text;-><init>(Landroid/content/Context;F)V

    .line 361
    const-string v5, "DRIVEDECK"

    invoke-virtual {v2, v5}, Lcom/like/rear/Dots$Text;->text(Ljava/lang/String;)Lcom/like/rear/Dots$Text;

    move-result-object v5

    const v6, -0x121217

    invoke-virtual {v5, v6}, Lcom/like/rear/Dots$Text;->color(I)Lcom/like/rear/Dots$Text;

    move-result-object v5

    const-string v7, "X"

    invoke-virtual {v5, v7}, Lcom/like/rear/Dots$Text;->red(Ljava/lang/String;)Lcom/like/rear/Dots$Text;

    .line 362
    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    invoke-virtual {v0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    invoke-virtual {v0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v10

    invoke-virtual {v2, v7, v9, v5, v10}, Lcom/like/rear/Dots$Text;->setPadding(IIII)V

    .line 363
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lcom/like/rear/Dots$Text;->setClickable(Z)V

    .line 364
    new-instance v7, Lcom/like/rear/Panel$$ExternalSyntheticLambda130;

    invoke-direct {v7, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda130;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v7}, Lcom/like/rear/Dots$Text;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 366
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2}, Lcom/like/rear/Ui;->spacer()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    iget-object v1, v0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 373
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v7, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v7}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 374
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 375
    iget-object v9, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v10, 0x41b00000    # 22.0f

    const-string v11, ""

    invoke-virtual {v9, v11, v10, v6}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/like/rear/Panel;->homePresetName:Landroid/widget/TextView;

    .line 376
    iget-object v6, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0x72726e

    invoke-virtual {v6, v11, v9, v10}, Lcom/like/rear/Ui;->medium(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/like/rear/Panel;->homeState:Landroid/widget/TextView;

    .line 377
    iget-object v6, v0, Lcom/like/rear/Panel;->homePresetName:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 378
    iget-object v6, v0, Lcom/like/rear/Panel;->homeState:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 379
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda131;

    invoke-direct {v6, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda131;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    iget-object v6, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v6, v12}, Lcom/like/rear/Ui;->weight(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    iget-object v6, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v7, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v13, Lcom/like/rear/Panel$$ExternalSyntheticLambda132;

    invoke-direct {v13, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda132;-><init>(Lcom/like/rear/Panel;)V

    const-string v14, "\u5207\u6362\u5e94\u7528"

    const/4 v15, 0x0

    const/4 v3, 0x0

    invoke-virtual {v7, v14, v15, v3, v13}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/like/rear/Ui;->small(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x2a

    invoke-virtual {v0, v13}, Lcom/like/rear/Panel;->dp(I)I

    move-result v13

    invoke-direct {v7, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    invoke-direct {v0, v1}, Lcom/like/rear/Panel;->buildCar(Landroid/widget/LinearLayout;)V

    .line 383
    iput-object v1, v0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 384
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 385
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0xe

    invoke-virtual {v0, v7}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 386
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda133;

    invoke-direct {v6, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda133;-><init>(Lcom/like/rear/Panel;)V

    const-string v7, "\u539f\u8f66\u6295\u5c4f"

    invoke-virtual {v0, v2, v7, v6}, Lcom/like/rear/Panel;->rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/like/rear/Panel;->mode3d:Landroid/widget/TextView;

    .line 387
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda134;

    invoke-direct {v6, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda134;-><init>(Lcom/like/rear/Panel;)V

    const-string v7, "\u8f66\u63a7\u5361\u7247"

    invoke-virtual {v0, v2, v7, v6}, Lcom/like/rear/Panel;->rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->modeStatic:Landroid/widget/TextView;

    .line 388
    const/16 v2, 0xd

    invoke-virtual {v0, v11, v2}, Lcom/like/rear/Panel;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->modeNote:Landroid/widget/TextView;

    .line 389
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v6, "\u53d6\u666f\u6709\u6539\u52a8\uff0c\u8fd8\u6ca1\u4fdd\u5b58"

    invoke-virtual {v2, v6}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->homePresetDetail:Landroid/widget/TextView;

    .line 390
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v11}, Lcom/like/rear/Ui;->sub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->homeDetail:Landroid/widget/TextView;

    .line 391
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2, v11, v9, v10}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    .line 392
    iget-object v2, v0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const/4 v6, 0x0

    const v7, 0x3f933333    # 1.15f

    invoke-virtual {v2, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 393
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v6, v0, Lcom/like/rear/Panel;->homePresetDetail:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v6, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 394
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v6, v0, Lcom/like/rear/Panel;->homeDetail:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v6, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 395
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v6, v0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v6, v8}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 396
    iget-object v2, v0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 398
    iget-object v2, v0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    new-instance v6, Lcom/like/rear/Panel$3;

    invoke-direct {v6, v0}, Lcom/like/rear/Panel$3;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 414
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda135;

    invoke-direct {v6, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda135;-><init>(Lcom/like/rear/Panel;)V

    const-string v7, "\u5f00\u59cb\u6295\u5c4f"

    invoke-virtual {v2, v7, v5, v3, v6}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    .line 415
    iget-object v2, v0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    const/16 v6, 0x38

    invoke-virtual {v0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 416
    iget-object v2, v0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 417
    iget-object v2, v0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    new-instance v7, Lcom/like/rear/Panel$$ExternalSyntheticLambda136;

    invoke-direct {v7, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda136;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 424
    iget-object v2, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 425
    iget-object v7, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    new-instance v9, Lcom/like/rear/Panel$$ExternalSyntheticLambda137;

    invoke-direct {v9, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda137;-><init>(Lcom/like/rear/Panel;)V

    const-string v10, "\u505c\u6b62\u6295\u5c4f"

    invoke-virtual {v7, v10, v15, v3, v9}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/like/rear/Panel;->stopButton:Landroid/widget/TextView;

    .line 426
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    invoke-direct {v3, v15, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 427
    invoke-virtual {v0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 428
    iget-object v7, v0, Lcom/like/rear/Panel;->stopButton:Landroid/widget/TextView;

    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    iget-object v3, v0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v6}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    invoke-direct {v7, v15, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    iget-object v3, v0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/16 v6, 0x10

    invoke-virtual {v3, v1, v2, v6}, Lcom/like/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 431
    iget-object v1, v0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    iput-object v1, v0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 432
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    .line 433
    iget-object v1, v0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 434
    iget-object v1, v0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->buildLook()V

    .line 436
    iget v1, v0, Lcom/like/rear/Panel;->pendingWidgetId:I

    if-gtz v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->dropUnusedWidgets()V

    .line 437
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->buildBackground()V

    .line 438
    iget-object v1, v0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, v0, Lcom/like/rear/Panel;->homePoll:Ljava/lang/Runnable;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 439
    invoke-static/range {p0 .. p0}, Lcom/like/rear/DriveDeckUi;->home(Landroid/app/Activity;)V

    return-void
.end method

.method buildLook()V
    .locals 3

    .line 936
    iget-object v0, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 937
    iget-object v0, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 938
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->castBox:Landroid/widget/LinearLayout;

    .line 939
    iput-object v0, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    .line 940
    iput-object v0, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    .line 941
    iput-object v0, p0, Lcom/like/rear/Panel;->unlockRow:Landroid/widget/LinearLayout;

    .line 942
    iget-boolean v1, p0, Lcom/like/rear/Panel;->backgroundsUnlocked:Z

    sget-boolean v2, Lcom/like/rear/License;->unlocked:Z

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/like/rear/Panel;->trialShown:Ljava/lang/String;

    invoke-direct {p0}, Lcom/like/rear/Panel;->trialState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 943
    :cond_0
    sget-boolean v1, Lcom/like/rear/License;->unlocked:Z

    iput-boolean v1, p0, Lcom/like/rear/Panel;->backgroundsUnlocked:Z

    .line 944
    invoke-direct {p0}, Lcom/like/rear/Panel;->trialState()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->trialShown:Ljava/lang/String;

    .line 945
    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 946
    :cond_1
    iput-object v0, p0, Lcom/like/rear/Panel;->backgroundCard:Landroid/widget/LinearLayout;

    .line 948
    :cond_2
    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-eqz v0, :cond_4

    .line 949
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildStaticBox()V

    .line 950
    :cond_3
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildCastBox()V

    goto :goto_0

    .line 952
    :cond_4
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildFreeBackgrounds()V

    .line 953
    :cond_5
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildUnlockCard()V

    .line 955
    :goto_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildMakerCard()V

    .line 956
    return-void
.end method

.method buildSettings()V
    .locals 0

    .line 1091
    return-void
.end method

.method buildStaticBox()V
    .locals 9

    .line 3229
    iget-object v0, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3230
    iget-object v1, p0, Lcom/like/rear/Panel;->lookBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    .line 3231
    iget-object v1, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3232
    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildBackgrounds()V

    .line 3233
    iget-object v1, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/like/rear/Panel;->flush(Landroid/widget/LinearLayout;)V

    .line 3234
    iget-object v3, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sideMirror"

    const/4 v8, 0x0

    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lcom/like/rear/Panel$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda10;-><init>(Lcom/like/rear/Panel;)V

    const-string v4, "\u8f66\u5934\u7ffb\u8f6c"

    const-string v5, ""

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/like/rear/Panel;->backgroundToggle(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 3238
    const-string v1, ""

    const/16 v2, 0x10

    invoke-virtual {p0, v1, v2}, Lcom/like/rear/Panel;->label(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->sideScaleLabel:Landroid/widget/TextView;

    .line 3239
    iget-object v1, p0, Lcom/like/rear/Panel;->sideScaleLabel:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3240
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda11;-><init>(Lcom/like/rear/Panel;)V

    const/16 v2, 0x2d

    invoke-virtual {p0, v2, v1}, Lcom/like/rear/Panel;->slider(ILcom/like/rear/Panel$IntChange;)Landroid/widget/SeekBar;

    move-result-object v1

    .line 3241
    iget-object v2, p0, Lcom/like/rear/Panel;->sideScaleLabel:Landroid/widget/TextView;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda12;-><init>(Lcom/like/rear/Panel;Landroid/widget/SeekBar;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3242
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "sideScale"

    const/16 v4, 0x64

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 3243
    add-int/lit8 v3, v2, -0x50

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3244
    iget-object v1, p0, Lcom/like/rear/Panel;->sideScaleLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8f66\u56fe\u5927\u5c0f "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3245
    invoke-virtual {p0}, Lcom/like/rear/Panel;->widgetHasPicture()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda13;-><init>(Lcom/like/rear/Panel;)V

    const-string v3, "\u5bfc\u5165\u8f66\u56fe"

    invoke-virtual {p0, v1, v3, v2}, Lcom/like/rear/Panel;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 3246
    :cond_0
    iput-object v0, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    .line 3247
    iget-object v0, p0, Lcom/like/rear/Panel;->staticBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v8, 0x8

    :goto_0
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3248
    return-void
.end method

.method button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 200
    invoke-virtual {p0, p1, p2, p3}, Lcom/like/rear/Panel;->rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 201
    return-void
.end method

.method carFile()Ljava/io/File;
    .locals 5

    .line 153
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "car-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 5

    .line 203
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 204
    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 207
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    return-object v0
.end method

.method castAppName()Ljava/lang/String;
    .locals 1

    .line 2848
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 2849
    if-nez v0, :cond_0

    const-string v0, "\u9886\u514b"

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/like/rear/Panel;->appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method castDraws()Z
    .locals 1

    .line 119
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method castForShortcut(Ljava/lang/String;)Lcom/like/rear/ShellDisplay;
    .locals 1

    .line 1843
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method castPackage()Ljava/lang/String;
    .locals 1

    .line 2844
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 2845
    if-nez v0, :cond_0

    const-string v0, "com.lynkco.customer"

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method clickWidget(Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    .locals 2

    .line 2636
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->widgetButtons:Lcom/like/rear/CarWidgetButtons;

    iget-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v1, p1, p2}, Lcom/like/rear/CarWidgetButtons;->click(Landroid/appwidget/AppWidgetHostView;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2637
    :goto_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->readWidgetSoon()V

    .line 2638
    return p1
.end method

.method clockHome()V
    .locals 2

    .line 3023
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    .line 3024
    invoke-static {}, Lcom/like/rear/Shizuku;->stopKeepAlive()V

    .line 3025
    iget-object v1, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    invoke-virtual {v1, v0}, Lcom/like/rear/Screen;->moveTaskToBack(Z)Z

    .line 3026
    :cond_0
    return-void
.end method

.method closePipe()V
    .locals 1

    .line 3019
    iget-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3020
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    .line 3021
    return-void
.end method

.method currentView()Lcom/like/rear/PresetStore$View;
    .locals 10

    .line 1543
    new-instance v9, Lcom/like/rear/PresetStore$View;

    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    iget v2, p0, Lcom/like/rear/Panel;->left:F

    iget v3, p0, Lcom/like/rear/Panel;->top:F

    iget v4, p0, Lcom/like/rear/Panel;->width:I

    iget v5, p0, Lcom/like/rear/Panel;->height:I

    iget v6, p0, Lcom/like/rear/Panel;->cutY:I

    iget v7, p0, Lcom/like/rear/Panel;->cutH:I

    iget-object v8, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/like/rear/PresetStore$View;-><init>(FFFIIIILjava/lang/String;)V

    return-object v9
.end method

.method debugButtonText(Ljava/lang/String;)V
    .locals 1

    .line 3352
    iget-object v0, p0, Lcom/like/rear/Panel;->debugButton:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->debugButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method defaultView(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;
    .locals 8

    .line 1548
    iget-object v0, p1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "static"

    goto :goto_0

    :cond_0
    const-string v0, "3d"

    :goto_0
    move-object v7, v0

    .line 1549
    const-string v0, "com.lynkco.customer"

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/like/rear/PresetStore$View;

    const/16 v5, 0x37c

    const/16 v6, 0x23c

    const v2, 0x3f051eb8    # 0.52f

    const/high16 v3, 0x438b0000    # 278.0f

    const/high16 v4, -0x3c9d0000    # -227.0f

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Lcom/like/rear/PresetStore$View;-><init>(FFFIILjava/lang/String;)V

    return-object p1

    .line 1550
    :cond_1
    new-instance p1, Lcom/like/rear/PresetStore$View;

    const/16 v5, 0x260

    const/16 v6, 0x23c

    const v2, 0x3eff2921

    const/4 v3, 0x0

    const/high16 v4, -0x3d800000    # -64.0f

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Lcom/like/rear/PresetStore$View;-><init>(FFFIILjava/lang/String;)V

    return-object p1
.end method

.method displayCodes()Lcom/like/rear/ShellDisplay$Codes;
    .locals 1

    .line 2620
    iget-object v0, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->loadCodes()Lcom/like/rear/ShellDisplay$Codes;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method dp(I)I
    .locals 1

    .line 156
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method drawCast(Z)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/like/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 122
    :cond_1
    return-void
.end method

.method fh()F
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v0

    const v1, 0x44a58000    # 1324.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44180000    # 608.0f

    div-float/2addr v0, v1

    return v0
.end method

.method fit(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 4

    .line 182
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 183
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 184
    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 185
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 186
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 187
    const/16 v1, 0xf

    const/4 v2, 0x2

    const/16 v3, 0xa

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 188
    return-object p1
.end method

.method fw()F
    .locals 1

    .line 49
    const v0, 0x44988000    # 1220.0f

    return v0
.end method

.method gestureBack()V
    .locals 3

    .line 3033
    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v0}, Lcom/like/rear/PinPad;->asking()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v0}, Lcom/like/rear/PinPad;->dismiss()V

    return-void

    .line 3034
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    .line 3035
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->castLocks()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-virtual {v1}, Lcom/like/rear/TouchLock;->open()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "\u957f\u6309\u89e3\u9501\u540e\u518d\u64cd\u4f5c"

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->castHint(Ljava/lang/String;)V

    return-void

    .line 3036
    :cond_1
    iget-object v1, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v1}, Lcom/like/rear/CastSaver;->touched()Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    .line 3037
    :cond_2
    if-eqz v0, :cond_3

    iget v1, v0, Lcom/like/rear/ShellDisplay;->id:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    .line 3038
    iget-object v1, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda96;

    invoke-direct {v2, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda96;-><init>(Lcom/like/rear/ShellDisplay;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3040
    :cond_3
    return-void
.end method

.method handleDebugCommand(Landroid/content/Intent;)Ljava/lang/String;
    .locals 19

    .line 3577
    move-object/from16 v1, p0

    const-string v0, ""

    const-string v2, "text"

    const-string v3, "preset"

    const-string v4, "on"

    const-string v5, "w"

    const-string v6, "cut"

    const-string v7, "mode"

    const-string v8, "ok"

    const-string v9, "setup"

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 3578
    if-nez p1, :cond_0

    const/4 v12, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v12

    .line 3579
    :goto_0
    const-string v13, "action"

    const-string v14, "op"

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 3580
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    const-string v11, "state"

    if-eqz v15, :cond_1

    move-object v13, v11

    .line 3582
    :cond_1
    nop

    .line 3583
    nop

    .line 3584
    :try_start_0
    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    const-string v15, "framing"

    move-object/from16 v17, v14

    if-eqz v16, :cond_2

    .line 3585
    const/4 v2, 0x0

    :try_start_1
    iput-boolean v2, v1, Lcom/like/rear/Panel;->pinAsked:Z

    iput-boolean v2, v1, Lcom/like/rear/Panel;->setupNoShortcut:Z

    iput-boolean v2, v1, Lcom/like/rear/Panel;->setupPicked:Z

    .line 3586
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    .line 3587
    invoke-virtual {v1, v9}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 3588
    const-string v0, "setup page shown"

    move-object/from16 v18, v8

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3589
    :cond_2
    const-string v9, "cast"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    const-string v14, "name"

    if-nez v9, :cond_33

    :try_start_2
    const-string v9, "app"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_33

    const-string v9, "open"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    move-object/from16 v18, v8

    goto/16 :goto_10

    .line 3601
    :cond_3
    const-string v9, "geometry"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_31

    const-string v9, "frame"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_31

    const-string v9, "adjust"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move-object/from16 v18, v8

    goto/16 :goto_e

    .line 3605
    :cond_4
    const-string v9, "resolution"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    const-string v9, "size"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    const-string v9, "dpi"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    .line 3607
    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v18, v8

    const-string v8, "value"

    if-eqz v9, :cond_7

    .line 3608
    :try_start_3
    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3609
    const-string v2, "3d"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "static"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_1

    .line 3610
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "mode \u9700\u8981 3d \u6216 static"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3611
    :cond_6
    :goto_1
    invoke-virtual {v1, v0}, Lcom/like/rear/Panel;->setMode(Ljava/lang/String;)V

    .line 3612
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3613
    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_7
    const-string v7, "background"

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 3614
    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/SideBackground;->valueOf(Ljava/lang/String;)Lcom/like/rear/SideBackground;

    move-result-object v0

    .line 3615
    invoke-virtual {v0, v1}, Lcom/like/rear/SideBackground;->available(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 3616
    invoke-virtual {v1, v0}, Lcom/like/rear/Panel;->selectBackground(Lcom/like/rear/SideBackground;)V

    .line 3617
    invoke-virtual {v0}, Lcom/like/rear/SideBackground;->name()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "background "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3618
    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3615
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u8fd8\u6ca1\u6709\u5bfc\u5165\u81ea\u5b9a\u4e49\u80cc\u666f"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3618
    :cond_9
    const-string v7, "wake"

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 3619
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 3620
    iget-object v0, v1, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda21;

    invoke-direct {v5, v2, v3}, Lcom/like/rear/Panel$$ExternalSyntheticLambda21;-><init>(J)V

    invoke-virtual {v0, v4, v5}, Lcom/like/rear/WidgetWaker;->wake(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 3621
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wake "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3622
    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_a
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    const-string v9, "step"

    if-eqz v7, :cond_f

    .line 3623
    :try_start_4
    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3624
    iget-object v2, v1, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-nez v2, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->startFraming()V

    goto :goto_2

    .line 3625
    :cond_b
    const-string v2, "done"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, v1, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    invoke-virtual {v2}, Lcom/like/rear/FramePicker;->finish()V

    goto :goto_2

    .line 3626
    :cond_c
    invoke-virtual {v12, v6}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    iget-object v2, v1, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    const-string v3, "at"

    invoke-virtual {v12, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v12, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Lcom/like/rear/FramePicker;->cut(FF)V

    goto :goto_2

    .line 3627
    :cond_d
    invoke-virtual {v12, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v1, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    const-string v3, "x"

    invoke-virtual {v12, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    const-string v4, "y"

    invoke-virtual {v12, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v12, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v3, v4, v5}, Lcom/like/rear/FramePicker;->set(FFF)V

    .line 3628
    :cond_e
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "framing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3629
    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_f
    const-string v5, "trial"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 3630
    invoke-virtual {v12, v8}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/like/rear/Trial;->set(Landroid/content/Context;J)V

    .line 3631
    :cond_10
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->syncTrial()V

    .line 3632
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->trialState()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "trial "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3633
    :cond_11
    const-string v5, "license"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    const-string v6, " "

    if-eqz v5, :cond_14

    .line 3634
    :try_start_5
    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3635
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    .line 3636
    iget-object v2, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "licenseTest"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3637
    const-string v2, "locked"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    sput-boolean v2, Lcom/like/rear/License;->locked:Z

    .line 3638
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v1, v0}, Lcom/like/rear/License;->resume(Landroid/content/Context;Z)V

    .line 3639
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->syncUnlock()V

    .line 3641
    :cond_12
    invoke-static {}, Lcom/like/rear/License;->ok()Z

    move-result v0

    invoke-static {}, Lcom/like/rear/License;->busy()Z

    move-result v2

    invoke-static/range {p0 .. p0}, Lcom/like/rear/License;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_13

    const/4 v3, 0x1

    goto :goto_3

    :cond_13
    const/4 v3, 0x0

    :goto_3
    sget-object v4, Lcom/like/rear/License;->problem:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ok="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " busy="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " code="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3642
    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_14
    const-string v4, "pin"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 3643
    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 3645
    const-string v3, "pinSalt"

    const-string v4, "pinKept"

    if-eqz v2, :cond_16

    :try_start_6
    const-string v5, "[0-9]{4}"

    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 3646
    iget-object v5, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_15

    iget-object v5, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    iget-object v7, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v7, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v7, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "pinHash"

    invoke-interface {v7, v8, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3647
    :cond_15
    iget-object v0, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v2}, Lcom/like/rear/PinPad;->set(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_4

    .line 3648
    :cond_16
    iget-object v0, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 3649
    iget-object v0, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 3650
    iget-object v2, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const/4 v5, 0x0

    invoke-static {v2, v5}, Lcom/like/rear/PinPad;->set(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 3651
    iget-object v2, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 3652
    array-length v4, v0

    const/4 v5, 0x2

    if-ne v4, v5, :cond_17

    const/4 v4, 0x0

    aget-object v5, v0, v4

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "pinHash"

    const/4 v5, 0x1

    aget-object v0, v0, v5

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3653
    :cond_17
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 3655
    :cond_18
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->lockRear()V

    .line 3656
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->buildPin()V

    .line 3657
    iget-object v0, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/like/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pin "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3658
    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_19
    const/4 v5, 0x0

    const-string v0, "refresh"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 3659
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->refreshWidget()Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "refresh "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3660
    :cond_1a
    const-string v0, "saver"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 3661
    const-string v0, "rest"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->restNow()V

    .line 3662
    :cond_1b
    iget-object v0, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->resting()Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "resting"

    goto :goto_5

    :cond_1c
    const-string v0, "drawing"

    :goto_5
    iget-object v2, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-nez v2, :cond_1d

    const-wide/16 v2, -0x1

    goto :goto_6

    :cond_1d
    iget-object v2, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    iget-wide v2, v2, Lcom/like/rear/CastGpuView;->frames:J

    :goto_6
    iget-object v4, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    iget-wide v4, v4, Lcom/like/rear/CastSaver;->lastWakeMs:J

    iget-object v6, v1, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-virtual {v6}, Lcom/like/rear/TouchLock;->open()Z

    move-result v6

    iget-object v7, v1, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    if-eqz v7, :cond_1e

    iget-object v7, v1, Lcom/like/rear/Panel;->pinPad:Lcom/like/rear/PinPad;

    invoke-virtual {v7}, Lcom/like/rear/PinPad;->asking()Z

    move-result v7

    if-eqz v7, :cond_1e

    const/4 v7, 0x1

    goto :goto_7

    :cond_1e
    const/4 v7, 0x0

    :goto_7
    iget-object v8, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v8}, Lcom/like/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " frames="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " lastWake="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms open="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pad="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pin="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3663
    :cond_1f
    const-string v0, "charge"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 3664
    if-eqz v12, :cond_20

    invoke-virtual {v12, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {v12, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_20
    move-object v0, v5

    :goto_8
    iput-object v0, v1, Lcom/like/rear/Panel;->debugCharge:Ljava/lang/String;

    .line 3665
    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->publishStaticState()V

    .line 3666
    iget-object v0, v1, Lcom/like/rear/Panel;->debugCharge:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "charge "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3667
    :cond_21
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    const-string v2, "start"

    if-eqz v0, :cond_29

    .line 3668
    :try_start_7
    const-string v0, "id"

    filled-new-array {v0, v3, v14}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3669
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_28

    .line 3670
    nop

    .line 3671
    iget-object v3, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1, v3}, Lcom/like/rear/PresetStore;->all(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/like/rear/PresetStore$Preset;

    .line 3672
    iget-object v6, v4, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    iget-object v6, v4, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23

    iget-object v6, v4, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    goto :goto_a

    .line 3676
    :cond_22
    goto :goto_9

    .line 3673
    :cond_23
    :goto_a
    nop

    .line 3674
    goto :goto_b

    .line 3671
    :cond_24
    move-object v4, v5

    .line 3677
    :goto_b
    if-eqz v4, :cond_27

    .line 3678
    iget-object v0, v4, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    .line 3679
    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda22;

    invoke-direct {v3, v1, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda22;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/like/rear/Panel;->keepChanges(Ljava/lang/Runnable;)V

    .line 3680
    const-string v0, "run"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3681
    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v2, "true"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v2, "yes"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 3682
    :cond_25
    iget-boolean v0, v1, Lcom/like/rear/Panel;->running:Z

    if-nez v0, :cond_26

    iget-boolean v0, v1, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_26

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->start()V

    .line 3684
    :cond_26
    iget-object v0, v4, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "preset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3685
    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3677
    :cond_27
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u627e\u4e0d\u5230\u9884\u8bbe: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3669
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u7f3a\u5c11 id/preset/name"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3685
    :cond_29
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "recast"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_c

    .line 3694
    :cond_2a
    const-string v0, "stop"

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 3695
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->stop()V

    .line 3696
    const-string v0, "stopped"

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3697
    :cond_2b
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 3698
    move-object v0, v11

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3700
    :cond_2c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u672a\u77e5 op: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3686
    :cond_2d
    :goto_c
    iget-boolean v0, v1, Lcom/like/rear/Panel;->running:Z

    if-nez v0, :cond_2f

    iget-boolean v0, v1, Lcom/like/rear/Panel;->staging:Z

    if-eqz v0, :cond_2e

    goto :goto_d

    .line 3691
    :cond_2e
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->start()V

    .line 3692
    const-string v0, "starting"

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3687
    :cond_2f
    :goto_d
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->stop()V

    .line 3688
    iget-object v0, v1, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3689
    const-string v0, "recasting"

    const/4 v2, 0x0

    goto/16 :goto_11

    .line 3605
    :cond_30
    move-object/from16 v18, v8

    .line 3606
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u865a\u62df\u5c4f\u56fa\u5b9a\u4e3a 608 \u00d7 1324\uff0c259 dpi"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3601
    :cond_31
    move-object/from16 v18, v8

    .line 3602
    :goto_e
    nop

    .line 3603
    invoke-direct {v1, v12}, Lcom/like/rear/Panel;->applyDebugGeometry(Landroid/os/Bundle;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "no geometry changes"

    const/4 v2, 0x1

    goto/16 :goto_11

    .line 3604
    :cond_32
    const-string v0, "geometry updated"

    const/4 v2, 0x1

    goto/16 :goto_11

    .line 3704
    :catch_0
    move-exception v0

    move-object/from16 v18, v8

    :goto_f
    move-object/from16 v4, v17

    move-object/from16 v2, v18

    goto/16 :goto_13

    .line 3589
    :cond_33
    move-object/from16 v18, v8

    .line 3590
    :goto_10
    const-string v0, "package"

    const-string v2, "pkg"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3591
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_38

    .line 3592
    const-string v2, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 3594
    const-string v2, "activity"

    const-string v3, "act"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3595
    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/like/rear/Panel;->debugStr(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3596
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-direct {v1, v0}, Lcom/like/rear/Panel;->debugAppLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3597
    :cond_34
    iget-object v4, v1, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1, v4, v3, v0, v2}, Lcom/like/rear/PresetStore;->addApp(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 3598
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    .line 3599
    iget-boolean v2, v1, Lcom/like/rear/Panel;->running:Z

    if-nez v2, :cond_35

    iget-boolean v2, v1, Lcom/like/rear/Panel;->staging:Z

    if-nez v2, :cond_35

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->start()V

    .line 3600
    :cond_35
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cast "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3601
    const/4 v2, 0x0

    .line 3702
    :goto_11
    if-nez v2, :cond_36

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    invoke-direct {v1, v12}, Lcom/like/rear/Panel;->applyDebugGeometry(Landroid/os/Bundle;)Z

    move-result v2

    if-eqz v2, :cond_36

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; geometry updated"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 3703
    :cond_36
    move-object/from16 v2, v18

    const/4 v3, 0x1

    :try_start_8
    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    move-object/from16 v4, v17

    :try_start_9
    invoke-virtual {v3, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "message"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->debugState()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 3708
    goto :goto_15

    .line 3704
    :catch_1
    move-exception v0

    goto :goto_12

    .line 3593
    :cond_37
    move-object/from16 v4, v17

    move-object/from16 v2, v18

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "\u5305\u540d\u65e0\u6548"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3591
    :cond_38
    move-object/from16 v4, v17

    move-object/from16 v2, v18

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "\u7f3a\u5c11 package"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    .line 3704
    :catch_2
    move-exception v0

    goto :goto_13

    :catch_3
    move-exception v0

    goto/16 :goto_f

    :catch_4
    move-exception v0

    move-object v2, v8

    :goto_12
    move-object/from16 v4, v17

    goto :goto_13

    :catch_5
    move-exception v0

    move-object v2, v8

    move-object v4, v14

    .line 3706
    :goto_13
    const/4 v3, 0x0

    :try_start_a
    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "error"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->debugState()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    goto :goto_14

    .line 3707
    :catch_6
    move-exception v0

    :goto_14
    nop

    .line 3709
    :goto_15
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method isStatic()Z
    .locals 2

    .line 3131
    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-eqz v0, :cond_1

    const-string v0, "static"

    iget-object v1, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method keepChanges(Ljava/lang/Runnable;)V
    .locals 0

    .line 1562
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method label(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 5

    .line 158
    const/16 v0, 0xe

    const/16 v1, 0x10

    const/16 v2, 0x14

    if-lt p2, v2, :cond_0

    const/16 v3, 0x18

    goto :goto_0

    :cond_0
    if-lt p2, v1, :cond_1

    const/16 v3, 0x11

    goto :goto_0

    :cond_1
    const/16 v3, 0xf

    if-lt p2, v3, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    if-lt p2, v0, :cond_4

    :cond_3
    goto :goto_0

    :cond_4
    const/16 v3, 0xd

    if-lt p2, v3, :cond_3

    move v3, v0

    .line 159
    :goto_0
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    int-to-float v3, v3

    if-lt p2, v0, :cond_5

    const v0, -0x121217

    goto :goto_1

    :cond_5
    const v0, -0x72726e

    :goto_1
    invoke-virtual {v4, p1, v3, v0}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 160
    if-lt p2, v2, :cond_6

    sget-object v0, Lcom/like/rear/Ui;->BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 161
    :cond_6
    if-lt p2, v2, :cond_7

    goto :goto_2

    :cond_7
    const/16 v1, 0x9

    :goto_2
    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result p2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    iget-object p2, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    return-object p1
.end method

.method synthetic lambda$appOptions$20$com-like-rear-Panel(ZLjava/util/function/Consumer;Lcom/like/rear/PresetStore$Preset;)V
    .locals 0

    .line 619
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->showUnlock()V

    goto :goto_0

    .line 620
    :cond_0
    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 621
    :goto_0
    return-void
.end method

.method synthetic lambda$appOptions$21$com-like-rear-Panel(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 628
    iget-boolean p2, p0, Lcom/like/rear/Panel;->allApps:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Lcom/like/rear/Panel;->allApps:Z

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$askZoom$58$com-like-rear-Panel(Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 1

    .line 1189
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    .line 1190
    const/high16 v0, 0x41700000    # 15.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x43480000    # 200.0f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    .line 1191
    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->zoomTo(F)V

    .line 1192
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 1193
    goto :goto_0

    .line 1190
    :cond_0
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1193
    :catch_0
    move-exception p1

    const-string p1, "\u8bf7\u8f93\u5165 15 \u5230 200 \u4e4b\u95f4\u7684\u6570\u5b57"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1194
    :goto_0
    return-void
.end method

.method synthetic lambda$attach$114$com-like-rear-Panel(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 2726
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateGpuGeometry()V

    return-void
.end method

.method synthetic lambda$attachRearWidget$113$com-like-rear-Panel(Lcom/like/rear/Screen;Landroid/appwidget/AppWidgetProviderInfo;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHostView;)V
    .locals 10

    .line 2674
    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-ne v0, p1, :cond_6

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2675
    :cond_0
    invoke-virtual {p1}, Lcom/like/rear/Screen;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 2676
    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 2677
    iget-object v1, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.lynkco.vehicle.widget.SmallWidget"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 2678
    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v2, v3

    if-eqz v1, :cond_1

    const/high16 v3, 0x430c0000    # 140.0f

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2679
    :cond_1
    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    mul-int/lit8 v4, v0, 0x2

    sub-int/2addr v3, v4

    if-eqz v1, :cond_2

    const/16 v1, 0x8c

    goto :goto_0

    :cond_2
    const/16 v1, 0x5e

    :goto_0
    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2680
    iget-object p2, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p2

    const-string v3, "com.lynkco.vehicle.widget.ListWidgetProvider"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 2681
    const/high16 p2, 0x43f50000    # 490.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 2682
    const/high16 p2, 0x43380000    # 184.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 2684
    :cond_3
    if-lez v2, :cond_5

    if-lez v1, :cond_5

    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p2

    if-le p2, v4, :cond_5

    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p2

    if-gt p2, v4, :cond_4

    goto :goto_1

    .line 2685
    :cond_4
    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p2

    int-to-float p2, p2

    const/high16 v3, 0x40000000    # 2.0f

    int-to-float v0, v0

    mul-float/2addr v0, v3

    sub-float/2addr p2, v0

    int-to-float v3, v2

    div-float/2addr p2, v3

    invoke-virtual {p3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p3, v0

    int-to-float v0, v1

    div-float/2addr p3, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/like/rear/Panel;->widgetFit:F

    .line 2686
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x11

    invoke-direct {p2, v2, v1, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p4, p2}, Landroid/appwidget/AppWidgetHostView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2687
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 2688
    const-string p2, "appWidgetCategory"

    const/4 p3, 0x1

    invoke-virtual {v5, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2689
    div-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v9

    move-object v4, p4

    invoke-virtual/range {v4 .. v9}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 2690
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->applyWidgetPlacement(Z)V

    .line 2691
    return-void

    .line 2684
    :cond_5
    :goto_1
    return-void

    .line 2674
    :cond_6
    :goto_2
    return-void
.end method

.method synthetic lambda$awaitFraming$140$com-like-rear-Panel(I)V
    .locals 0

    .line 3445
    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->awaitFraming(I)V

    return-void
.end method

.method synthetic lambda$backgroundToggles$38$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 1

    .line 902
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p1}, Lcom/like/rear/KeepAlive;->allow(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$backgroundToggles$39$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 3

    .line 899
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "keepAlive"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 900
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->stop(Landroid/content/Context;)V

    goto :goto_0

    .line 901
    :cond_0
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->start(Landroid/content/Context;)V

    .line 902
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda78;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda78;-><init>(Lcom/like/rear/Panel;Ljava/lang/Boolean;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 903
    return-void
.end method

.method synthetic lambda$backgroundToggles$40$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 905
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hideRecents"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 906
    invoke-static {p0}, Lcom/like/rear/KeepAlive;->applyHidden(Landroid/content/Context;)V

    .line 907
    return-void
.end method

.method synthetic lambda$buildBackgrounds$88$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 1765
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "chargeGreen"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1766
    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {p1}, Lcom/like/rear/StaticView;->chargeSwitched()V

    .line 1767
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 1768
    return-void
.end method

.method synthetic lambda$buildBackgrounds$89$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 1

    .line 1770
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->chargePreview:Z

    .line 1771
    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {p1}, Lcom/like/rear/StaticView;->chargeSwitched()V

    goto :goto_0

    .line 1772
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u5f00\u59cb\u6295\u5c4f\u540e\u5c31\u80fd\u770b\u5230\u5145\u7535\u6548\u679c"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1773
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 1774
    return-void
.end method

.method synthetic lambda$buildCastBox$128$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 3202
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touchLock"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3203
    iget-object p1, p0, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    invoke-virtual {p1}, Lcom/like/rear/TouchLock;->reset()V

    .line 3204
    return-void
.end method

.method synthetic lambda$buildCastBox$129$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 3206
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saverRest"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3207
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {p1}, Lcom/like/rear/CastSaver;->active()V

    .line 3208
    :cond_0
    return-void
.end method

.method synthetic lambda$buildCastBox$130$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 3210
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saver30"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3211
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->recast()V

    .line 3212
    :cond_0
    return-void
.end method

.method synthetic lambda$buildCastBox$131$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 3214
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saverLow"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildHome$10$com-like-rear-Panel(Landroid/view/View;)Z
    .locals 0

    .line 418
    iget-boolean p1, p0, Lcom/like/rear/Panel;->running:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/like/rear/Panel;->staging:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 422
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 419
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->userStop()V

    .line 420
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildHome$5$com-like-rear-Panel(Landroid/view/View;)V
    .locals 0

    .line 364
    invoke-direct {p0}, Lcom/like/rear/Panel;->onLogoTap()V

    return-void
.end method

.method synthetic lambda$buildHome$7$com-like-rear-Panel(Landroid/view/View;)V
    .locals 0

    .line 379
    invoke-virtual {p0}, Lcom/like/rear/Panel;->showPresetPicker()V

    return-void
.end method

.method synthetic lambda$buildHome$8$com-like-rear-Panel()V
    .locals 1

    .line 386
    const-string v0, "3d"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->setMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildHome$9$com-like-rear-Panel()V
    .locals 1

    .line 387
    const-string v0, "static"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->setMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMakerCard$43$com-like-rear-Panel(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 978
    iget-boolean p2, p0, Lcom/like/rear/Panel;->makerOpen:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Lcom/like/rear/Panel;->makerOpen:Z

    .line 979
    iget-boolean p2, p0, Lcom/like/rear/Panel;->makerOpen:Z

    if-eqz p2, :cond_0

    const-string p2, "\u6536\u8d77"

    goto :goto_0

    :cond_0
    const-string p2, "\u5c55\u5f00"

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 980
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 981
    return-void
.end method

.method synthetic lambda$buildPin$33$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 1

    .line 851
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->editPin()V

    goto :goto_0

    .line 852
    :cond_0
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/like/rear/PinPad;->set(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/like/rear/Panel;->lockRear()V

    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda20;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 853
    :goto_0
    return-void
.end method

.method synthetic lambda$buildPin$34$com-like-rear-Panel(Landroid/view/View;)V
    .locals 0

    .line 860
    invoke-direct {p0}, Lcom/like/rear/Panel;->editPin()V

    return-void
.end method

.method synthetic lambda$buildPin$35$com-like-rear-Panel(I)V
    .locals 2

    .line 868
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pinKeep"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 869
    invoke-static {}, Lcom/like/rear/PinPad;->forget()V

    .line 870
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildPin()V

    .line 871
    return-void
.end method

.method synthetic lambda$buildSetup$14$com-like-rear-Panel(Landroid/view/View;)V
    .locals 0

    .line 558
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/like/rear/Panel;->setupPicked:Z

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    return-void
.end method

.method synthetic lambda$buildSetup$15$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;)V
    .locals 2

    .line 561
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->setupPicked:Z

    .line 562
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->pinAsked:Z

    iput-boolean v0, p0, Lcom/like/rear/Panel;->setupNoShortcut:Z

    .line 563
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->pinNote:Ljava/lang/String;

    .line 564
    iget-object v0, p0, Lcom/like/rear/Panel;->autoBound:Ljava/util/Set;

    iget-object v1, p1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 565
    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    .line 566
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    .line 567
    return-void
.end method

.method synthetic lambda$buildSetup$16$com-like-rear-Panel()V
    .locals 1

    .line 567
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/like/rear/Panel;->setupShown:Ljava/lang/String;

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    return-void
.end method

.method synthetic lambda$buildSetup$17$com-like-rear-Panel()V
    .locals 1

    .line 579
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->setupNoShortcut:Z

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    return-void
.end method

.method synthetic lambda$buildSetup$18$com-like-rear-Panel()V
    .locals 1

    .line 589
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->setupNoShortcut:Z

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    return-void
.end method

.method synthetic lambda$buildSetup$19$com-like-rear-Panel()V
    .locals 3

    .line 597
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "setupDone"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 598
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildBackground()V

    .line 599
    const-string v0, "home"

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 600
    invoke-virtual {p0}, Lcom/like/rear/Panel;->autoProject()V

    .line 601
    return-void
.end method

.method synthetic lambda$buildStaticBox$132$com-like-rear-Panel(Ljava/lang/Boolean;)V
    .locals 2

    .line 3235
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sideMirror"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3236
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 3237
    return-void
.end method

.method synthetic lambda$buildStaticBox$133$com-like-rear-Panel(I)V
    .locals 0

    .line 3240
    add-int/lit8 p1, p1, 0x50

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->setSideScale(I)V

    return-void
.end method

.method synthetic lambda$buildStaticBox$134$com-like-rear-Panel(Landroid/widget/SeekBar;Landroid/view/View;)V
    .locals 0

    .line 3241
    const/16 p2, 0x64

    invoke-direct {p0, p2}, Lcom/like/rear/Panel;->setSideScale(I)V

    const/16 p2, 0x14

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method synthetic lambda$buildStaticBox$135$com-like-rear-Panel()V
    .locals 1

    .line 3245
    const/16 v0, 0x29

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->pick(I)V

    return-void
.end method

.method synthetic lambda$editPin$36$com-like-rear-Panel(Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 2

    .line 888
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 889
    const-string v1, "[0-9]{4}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string p2, "\u8bf7\u8f93\u5165 4 \u4f4d\u6570\u5b57"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 890
    :cond_0
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, v0}, Lcom/like/rear/PinPad;->set(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 891
    invoke-direct {p0}, Lcom/like/rear/Panel;->lockRear()V

    .line 892
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 893
    return-void
.end method

.method synthetic lambda$editPin$37$com-like-rear-Panel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 894
    invoke-direct {p0}, Lcom/like/rear/Panel;->buildPin()V

    return-void
.end method

.method synthetic lambda$fillApps$68$com-like-rear-Panel(Landroid/app/Dialog;Lcom/like/rear/PresetStore$Preset;)V
    .locals 0

    .line 1385
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->switchPreset(Lcom/like/rear/PresetStore$Preset;)V

    return-void
.end method

.method synthetic lambda$fillApps$69$com-like-rear-Panel(Landroid/widget/LinearLayout;Landroid/app/Dialog;)V
    .locals 0

    .line 1385
    invoke-direct {p0, p1, p2}, Lcom/like/rear/Panel;->fillApps(Landroid/widget/LinearLayout;Landroid/app/Dialog;)V

    return-void
.end method

.method synthetic lambda$fillBackgrounds$90$com-like-rear-Panel(Lcom/like/rear/SideBackground;)V
    .locals 0

    .line 1783
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->selectBackground(Lcom/like/rear/SideBackground;)V

    return-void
.end method

.method synthetic lambda$fillBackgrounds$91$com-like-rear-Panel()V
    .locals 1

    .line 1788
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->pick(I)V

    return-void
.end method

.method synthetic lambda$fillBackgrounds$93$com-like-rear-Panel(Ljava/util/Map;II)V
    .locals 4

    .line 1796
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1797
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/like/rear/SideBackground;

    const/4 v2, 0x1

    invoke-virtual {v1, p0, p2, p3, v2}, Lcom/like/rear/SideBackground;->cover(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1798
    iget-object v2, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda16;

    invoke-direct {v3, v0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda16;-><init>(Ljava/util/Map$Entry;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1799
    goto :goto_0

    .line 1800
    :cond_0
    return-void
.end method

.method synthetic lambda$fillUnlock$27$com-like-rear-Panel(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 735
    invoke-direct {p0, p1, p2}, Lcom/like/rear/Panel;->showUnlockPreview(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method synthetic lambda$fillUnlock$28$com-like-rear-Panel(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 7

    .line 735
    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda61;

    invoke-direct {v6, p0, p2, p3}, Lcom/like/rear/Panel$$ExternalSyntheticLambda61;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    const-string v2, "\u9884\u89c8\uff1a"

    const/16 v4, 0x7c

    const/16 v5, 0x4e

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v6}, Lcom/like/rear/Panel;->tile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageView;

    move-result-object p1

    .line 736
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 737
    const-string p3, "\u539f\u8f66\u6295\u5c4f"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 738
    :cond_0
    invoke-virtual {p1}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 739
    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 740
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 741
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->moving(Landroid/widget/ImageView;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 742
    return-void
.end method

.method synthetic lambda$fillUnlock$29$com-like-rear-Panel(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1

    .line 732
    iget-object v0, p0, Lcom/like/rear/Panel;->unlockRow:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->unlockShown:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 733
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 734
    new-instance p2, Lcom/like/rear/Panel$$ExternalSyntheticLambda107;

    invoke-direct {p2, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda107;-><init>(Lcom/like/rear/Panel;Landroid/widget/LinearLayout;)V

    invoke-interface {p3, p2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 743
    return-void

    .line 732
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$fillUnlock$30$com-like-rear-Panel(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 730
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/like/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_0
    invoke-static {p0, p1, p2, p3}, Lcom/like/rear/UnlockPreviews;->draw(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    .line 731
    iget-object p2, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/like/rear/Panel$$ExternalSyntheticLambda111;

    invoke-direct {p3, p0, p4, p5, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda111;-><init>(Lcom/like/rear/Panel;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 744
    return-void
.end method

.method synthetic lambda$givePermissions$97$com-like-rear-Panel()V
    .locals 1

    .line 1925
    iget-boolean v0, p0, Lcom/like/rear/Panel;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->autoBound:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-direct {p0}, Lcom/like/rear/Panel;->syncStaticWidget()V

    :cond_0
    return-void
.end method

.method synthetic lambda$givePermissions$98$com-like-rear-Panel()V
    .locals 7

    .line 1921
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/KeepAlive;->permissions(Landroid/content/Context;)V

    .line 1923
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "--user"

    const-string v6, "0"

    const-string v1, "appwidget"

    const-string v2, "grantbind"

    const-string v3, "--package"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v0

    .line 1924
    iget v1, v0, Lcom/like/rear/Shizuku$Result;->code:I

    iget-object v0, v0, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "grantbind "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LinxWidget"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1925
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda95;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda95;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1926
    iget-boolean v0, p0, Lcom/like/rear/Panel;->backgroundAllowed:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1927
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/like/rear/KeepAlive;->allow(Landroid/content/Context;Z)V

    .line 1928
    iput-boolean v1, p0, Lcom/like/rear/Panel;->backgroundAllowed:Z

    .line 1930
    :cond_0
    return-void
.end method

.method synthetic lambda$handleDebugCommand$142$com-like-rear-Panel(Ljava/lang/String;)V
    .locals 0

    .line 3679
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$keepInCast$122$com-like-rear-Panel(Ljava/lang/String;Ljava/lang/String;Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V
    .locals 2

    .line 2937
    iget-object v0, p0, Lcom/like/rear/Panel;->keeping:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 2938
    :cond_0
    const-string p1, ""

    iput-object p1, p0, Lcom/like/rear/Panel;->keeping:Ljava/lang/String;

    .line 2939
    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne p3, p1, :cond_6

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 2940
    :cond_1
    const-string p1, "OK:closed"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2942
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    .line 2943
    iget-wide p3, p0, Lcom/like/rear/Panel;->restartsSince:J

    sub-long p3, p1, p3

    const-wide/32 v0, 0x1d4c0

    cmp-long p3, p3, v0

    if-lez p3, :cond_2

    iput-wide p1, p0, Lcom/like/rear/Panel;->restartsSince:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/like/rear/Panel;->restarts:I

    .line 2944
    :cond_2
    iget p1, p0, Lcom/like/rear/Panel;->restarts:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/like/rear/Panel;->restarts:I

    const/4 p2, 0x4

    if-gt p1, p2, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    goto :goto_0

    .line 2945
    :cond_3
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\u53cd\u590d\u9000\u51fa\uff0c\u8bf7\u70b9\u300c\u91cd\u65b0\u6295\u5c4f\u300d\u518d\u8bd5"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2946
    :goto_0
    return-void

    .line 2949
    :cond_4
    invoke-virtual {p0}, Lcom/like/rear/Panel;->lynkDefault()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    return-void

    .line 2950
    :cond_5
    invoke-direct {p0, p3, p4}, Lcom/like/rear/Panel;->keepInCast(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    .line 2951
    invoke-direct {p0, p3, p4}, Lcom/like/rear/Panel;->showCarPage(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    .line 2952
    return-void

    .line 2939
    :cond_6
    :goto_1
    return-void
.end method

.method synthetic lambda$keepInCast$123$com-like-rear-Panel(Lcom/like/rear/ShellDisplay;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    .line 2935
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lcom/like/rear/ShellDisplay;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "keep"

    filled-new-array {v2, v1, p2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "OK:"

    const-wide v3, 0x7fffffffffffffffL

    invoke-static {v0, v2, v3, v4, v1}, Lcom/like/rear/Shizuku;->helperLine(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2936
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda32;

    move-object v5, v1

    move-object v6, p0

    move-object v7, p3

    move-object v9, p1

    move-object v10, p2

    invoke-direct/range {v5 .. v10}, Lcom/like/rear/Panel$$ExternalSyntheticLambda32;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Ljava/lang/String;Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2953
    return-void
.end method

.method synthetic lambda$launch$119$com-like-rear-Panel(Lcom/like/rear/ShellDisplay;Ljava/lang/String;Lcom/like/rear/Shizuku$Result;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2913
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne p1, v0, :cond_5

    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_2

    .line 2914
    :cond_0
    iget p2, p3, Lcom/like/rear/Shizuku$Result;->code:I

    if-nez p2, :cond_1

    iget-object p2, p3, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v0, "Error:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 2915
    :goto_0
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " \u00b7 \u865a\u62df\u5c4f "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_2
    iget-object p3, p3, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2916
    if-eqz p2, :cond_3

    invoke-direct {p0, p1, p6}, Lcom/like/rear/Panel;->keepInCast(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    .line 2917
    :cond_3
    if-eqz p2, :cond_4

    invoke-direct {p0, p1, p6}, Lcom/like/rear/Panel;->showCarPage(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V

    .line 2918
    :cond_4
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 2919
    return-void

    .line 2913
    :cond_5
    :goto_2
    return-void
.end method

.method synthetic lambda$launch$120$com-like-rear-Panel(Lcom/like/rear/ShellDisplay;Ljava/lang/String;ZLjava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V
    .locals 17

    .line 2892
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p4

    move-object/from16 v15, p6

    iget-object v3, v1, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne v2, v3, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v3

    iget-object v3, v3, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    move-object/from16 v14, p2

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 2894
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/like/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "0x18800000"

    goto :goto_0

    :cond_1
    const-string v3, "0x18000000"

    :goto_0
    move-object v9, v3

    .line 2895
    if-eqz p3, :cond_4

    .line 2896
    const-string v3, "restore"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v3

    .line 2897
    iget v4, v3, Lcom/like/rear/Shizuku$Result;->code:I

    if-eqz v4, :cond_3

    iget-object v4, v1, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne v2, v4, :cond_3

    invoke-static/range {p0 .. p0}, Lcom/like/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "hide"

    goto :goto_1

    :cond_2
    const-string v3, "show"

    :goto_1
    const-string v4, "vehicle"

    filled-new-array {v4, v0, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v3

    move-object v4, v3

    goto :goto_2

    .line 2911
    :cond_3
    move-object v4, v3

    goto :goto_2

    .line 2898
    :cond_4
    const-string v3, "0"

    const-string v4, "--user"

    const-string v5, "force-stop"

    const-string v6, "am"

    if-eqz p5, :cond_5

    .line 2901
    filled-new-array {v6, v5, v4, v3, v15}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    .line 2904
    nop

    .line 2905
    invoke-virtual/range {p5 .. p5}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v11

    const-string v3, "am"

    const-string v4, "start"

    const-string v5, "-W"

    const-string v6, "--display"

    const-string v8, "-f"

    const-string v10, "-n"

    move-object/from16 v7, p4

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v3

    .line 2904
    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v3

    move-object v4, v3

    goto :goto_2

    .line 2907
    :cond_5
    filled-new-array {v6, v5, v4, v3, v15}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    .line 2908
    const-string v13, "android.intent.category.LAUNCHER"

    const-string v16, "-p"

    const-string v3, "am"

    const-string v4, "start"

    const-string v5, "-W"

    const-string v6, "--display"

    const-string v8, "-f"

    const-string v10, "-a"

    const-string v11, "android.intent.action.MAIN"

    const-string v12, "-c"

    move-object/from16 v7, p4

    move-object/from16 v14, v16

    move-object/from16 v15, p6

    filled-new-array/range {v3 .. v15}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v3

    move-object v4, v3

    .line 2911
    :goto_2
    nop

    .line 2912
    iget-object v8, v1, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v9, Lcom/like/rear/Panel$$ExternalSyntheticLambda25;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p7

    move-object/from16 v6, p4

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/like/rear/Panel$$ExternalSyntheticLambda25;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/ShellDisplay;Ljava/lang/String;Lcom/like/rear/Shizuku$Result;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2920
    return-void

    .line 2892
    :cond_6
    :goto_3
    return-void
.end method

.method synthetic lambda$new$0$com-like-rear-Panel()Z
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->fresh()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method synthetic lambda$new$1$com-like-rear-Panel()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->castHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$11$com-like-rear-Panel()V
    .locals 2

    .line 440
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$new$44$com-like-rear-Panel()V
    .locals 4

    .line 1064
    iget-object v0, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/like/rear/Panel;->makerFilled:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1065
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->makerTries:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/like/rear/Panel;->makerTries:I

    const/16 v2, 0xa

    if-le v0, v2, :cond_1

    .line 1066
    iput v1, p0, Lcom/like/rear/Panel;->makerTries:I

    .line 1067
    iget-object v0, p0, Lcom/like/rear/Panel;->makerSlot:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ca1\u6709\u52a0\u8f7d\u51fa\u6765\uff0c\u8bf7\u6253\u5f00\u4e00\u6b21"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u518d\u8bd5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1068
    return-void

    .line 1070
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    iput-object v1, p0, Lcom/like/rear/Panel;->makerHost:Landroid/appwidget/AppWidgetHost;

    .line 1071
    :cond_2
    iput-object v1, p0, Lcom/like/rear/Panel;->makerCard:Landroid/appwidget/AppWidgetHostView;

    .line 1072
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 1073
    return-void

    .line 1064
    :cond_3
    :goto_0
    iput v1, p0, Lcom/like/rear/Panel;->makerTries:I

    return-void
.end method

.method synthetic lambda$onActivityResult$136$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;)V
    .locals 3

    .line 3294
    iget-object v0, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    .line 3295
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5bfc\u5165\u9884\u8bbe\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3296
    return-void
.end method

.method synthetic lambda$onActivityResult$138$com-like-rear-Panel(Ljava/lang/String;I)V
    .locals 1

    .line 3318
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3319
    const/16 p1, 0x2a

    if-ne p2, p1, :cond_0

    invoke-direct {p0}, Lcom/like/rear/Panel;->fillBackgrounds()V

    .line 3320
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 3321
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 3322
    return-void
.end method

.method synthetic lambda$onActivityResult$139$com-like-rear-Panel(ILandroid/net/Uri;Ljava/io/File;)V
    .locals 2

    .line 3288
    nop

    .line 3290
    const/16 v0, 0x2d

    if-ne p1, v0, :cond_0

    .line 3291
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->readImport(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 3292
    iget-object p3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, p3, p2}, Lcom/like/rear/PresetStore;->importJson(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Lcom/like/rear/PresetStore$Preset;

    move-result-object p2

    .line 3293
    iget-object p3, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda103;

    invoke-direct {v0, p0, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda103;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/PresetStore$Preset;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3297
    return-void

    .line 3315
    :catch_0
    move-exception p2

    goto :goto_3

    .line 3298
    :cond_0
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_1

    .line 3299
    invoke-static {p0, p2}, Lcom/like/rear/SideBackground;->importImage(Landroid/content/Context;Landroid/net/Uri;)V

    .line 3300
    sget-object p2, Lcom/like/rear/SideBackground;->CUSTOM:Lcom/like/rear/SideBackground;

    invoke-static {p0, p2}, Lcom/like/rear/SideBackground;->select(Landroid/content/Context;Lcom/like/rear/SideBackground;)V

    .line 3301
    const-string p2, "\u5df2\u6362\u6210\u81ea\u5b9a\u4e49\u80cc\u666f"

    goto :goto_1

    .line 3303
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p2

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda104;

    invoke-direct {v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda104;-><init>()V

    invoke-static {p2, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 3309
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3310
    :try_start_1
    sget-object p3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p2, p3, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3311
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 3312
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "\u5df2\u5bfc\u5165\u8f66\u56fe"

    goto :goto_0

    :cond_2
    const-string p2, "\u5df2\u5bfc\u5165\u8f66\u56fe\uff0c\u4f46\u8fd9\u5f20\u56fe\u6ca1\u6709\u900f\u660e\u80cc\u666f\uff0c\u4f1a\u663e\u793a\u6210\u65b9\u5757"

    .line 3313
    :goto_0
    iget-object p3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "sideMirror"

    const/4 v1, 0x0

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 3315
    :goto_1
    goto :goto_4

    .line 3309
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p3

    :try_start_4
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 3315
    :goto_3
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3316
    :goto_4
    nop

    .line 3317
    iget-object p3, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda105;

    invoke-direct {v0, p0, p2, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda105;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;I)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3323
    return-void
.end method

.method synthetic lambda$onCreate$2$com-like-rear-Panel(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 8

    .line 313
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 314
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 316
    iget-object p1, p0, Lcom/like/rear/Panel;->setupScroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/like/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/like/rear/Panel;->settingsScroll:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/like/rear/Panel;->advancedScroll:Landroid/widget/ScrollView;

    filled-new-array {p1, v1, v2, v3}, [Landroid/widget/ScrollView;

    move-result-object p1

    move v1, v4

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    aget-object v2, p1, v1

    .line 317
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 318
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v5

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getPaddingRight()I

    move-result v6

    iget v7, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 316
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 320
    :cond_0
    return-object p2
.end method

.method synthetic lambda$onCreate$3$com-like-rear-Panel()V
    .locals 2

    .line 329
    invoke-static {}, Lcom/like/rear/Shizuku;->alive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->shizukuLost:Z

    goto :goto_0

    .line 330
    :cond_0
    iget-boolean v0, p0, Lcom/like/rear/Panel;->shizukuLost:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 331
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->shizukuLost:Z

    .line 332
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->recast()V

    .line 334
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Shizuku \u5df2\u6388\u6743"

    goto :goto_1

    :cond_2
    const-string v1, "\u8bf7\u68c0\u67e5 Shizuku \u6388\u6743"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    invoke-virtual {p0}, Lcom/like/rear/Panel;->autoProject()V

    .line 336
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 337
    return-void
.end method

.method synthetic lambda$onCreate$4$com-like-rear-Panel()V
    .locals 1

    .line 348
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->updateRequired:Z

    .line 349
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 350
    return-void
.end method

.method synthetic lambda$openCarWidgetControls$102$com-like-rear-Panel(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2244
    invoke-virtual {p0}, Lcom/like/rear/Panel;->userStop()V

    invoke-direct {p0}, Lcom/like/rear/Panel;->openCarWidgetControls()V

    return-void
.end method

.method synthetic lambda$openCarWidgetControls$104$com-like-rear-Panel(Landroid/appwidget/AppWidgetHostView;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 2263
    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-ne p5, p9, :cond_0

    sub-int p2, p6, p4

    sub-int/2addr p10, p8

    if-ne p2, p10, :cond_0

    return-void

    .line 2264
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 2265
    int-to-float p3, p5

    div-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p8

    sub-int/2addr p6, p4

    int-to-float p3, p6

    div-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p9

    .line 2266
    if-lez p8, :cond_1

    if-lez p9, :cond_1

    .line 2267
    new-instance p5, Landroid/os/Bundle;

    invoke-direct {p5}, Landroid/os/Bundle;-><init>()V

    .line 2268
    const-string p2, "appWidgetCategory"

    const/4 p3, 0x1

    invoke-virtual {p5, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2269
    move-object p4, p1

    move p6, p8

    move p7, p9

    invoke-virtual/range {p4 .. p9}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    .line 2271
    :cond_1
    return-void
.end method

.method synthetic lambda$openCarWidgetControls$105$com-like-rear-Panel(Lcom/like/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/appwidget/AppWidgetHost;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 2280
    invoke-virtual {p1}, Lcom/like/rear/CarWidgetControlView;->disable()V

    .line 2281
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 2282
    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 2283
    iget-object p1, p0, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    if-ne p1, p4, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    .line 2284
    :cond_0
    return-void
.end method

.method synthetic lambda$openCarWidgetControls$106$com-like-rear-Panel(Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/app/AlertDialog;Lcom/like/rear/CarWidgetControlView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 2290
    iget-object p7, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/Panel;->carWidgetKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p7, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p7

    .line 2291
    invoke-virtual {p1, p7}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    .line 2292
    if-ne p7, p2, :cond_2

    if-eqz p1, :cond_2

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object p2, p3, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1, p2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 2296
    :cond_0
    invoke-virtual {p5}, Lcom/like/rear/CarWidgetControlView;->enableTouch()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u70b9\u6309\u5df2\u542f\u7528 30 \u79d2\u3002\u5b98\u65b9\u9a8c\u8bc1\u548c\u5b9e\u9645\u8f66\u51b5\u4ecd\u4ee5\u8f66\u4e3b App \u4e3a\u51c6\u3002"

    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2297
    :cond_1
    return-void

    .line 2293
    :cond_2
    :goto_0
    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    .line 2294
    return-void
.end method

.method synthetic lambda$openSurface$115$com-like-rear-Panel(Lcom/like/rear/ShellDisplay;Lcom/like/rear/Shizuku$Result;)V
    .locals 1

    .line 2817
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne v0, p1, :cond_0

    iget p1, p2, Lcom/like/rear/Shizuku$Result;->code:I

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    .line 2818
    :cond_0
    return-void
.end method

.method synthetic lambda$openSurface$116$com-like-rear-Panel(ILcom/like/rear/ShellDisplay;)V
    .locals 2

    .line 2815
    const-string v0, "restore"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object p1

    .line 2816
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda89;

    invoke-direct {v1, p0, p2, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda89;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/ShellDisplay;Lcom/like/rear/Shizuku$Result;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2819
    return-void
.end method

.method synthetic lambda$openSurface$117$com-like-rear-Panel(Ljava/lang/Exception;)V
    .locals 1

    .line 2833
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$openSurface$118$com-like-rear-Panel(I)V
    .locals 2

    .line 2832
    :try_start_0
    new-instance v0, Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-static {p0, p1}, Lcom/like/rear/Shizuku;->touchPipe(Landroid/content/Context;I)Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2833
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda40;-><init>(Lcom/like/rear/Panel;Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2834
    :goto_0
    return-void
.end method

.method synthetic lambda$pickCarWidget$107$com-like-rear-Panel(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2328
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 2329
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->bindRearWidget(Landroid/appwidget/AppWidgetProviderInfo;)V

    .line 2330
    return-void
.end method

.method synthetic lambda$pickCastApp$74$com-like-rear-Panel(ILjava/util/ArrayList;Landroid/content/pm/PackageManager;)V
    .locals 3

    .line 1509
    if-nez p1, :cond_0

    .line 1510
    :try_start_0
    const-string p1, "lynk"

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    goto :goto_0

    .line 1512
    :cond_0
    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    .line 1513
    iget-object p2, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1514
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1515
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 1516
    invoke-virtual {p1, p3}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p3

    .line 1515
    invoke-static {p0, v1, p1, p2, p3}, Lcom/like/rear/PresetStore;->addApp(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    .line 1517
    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    .line 1519
    :goto_0
    iget-boolean p1, p0, Lcom/like/rear/Panel;->running:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/like/rear/Panel;->staging:Z

    if-nez p1, :cond_1

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/like/rear/Panel;->updateRequired:Z

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1523
    :cond_1
    goto :goto_1

    .line 1520
    :catch_0
    move-exception p1

    .line 1521
    iget-object p2, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5207\u6362\u5e94\u7528\u5931\u8d25\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1522
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 1523
    :goto_1
    return-void
.end method

.method synthetic lambda$pickCastApp$75$com-like-rear-Panel(Ljava/util/List;Landroid/app/Dialog;Ljava/util/ArrayList;Landroid/content/pm/PackageManager;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1506
    invoke-interface {p1, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1507
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 1508
    new-instance p2, Lcom/like/rear/Panel$$ExternalSyntheticLambda90;

    invoke-direct {p2, p0, p1, p3, p4}, Lcom/like/rear/Panel$$ExternalSyntheticLambda90;-><init>(Lcom/like/rear/Panel;ILjava/util/ArrayList;Landroid/content/pm/PackageManager;)V

    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->keepChanges(Ljava/lang/Runnable;)V

    .line 1524
    return-void
.end method

.method synthetic lambda$pickRearWidget$109$com-like-rear-Panel(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2413
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->bindRearWidget(Landroid/appwidget/AppWidgetProviderInfo;)V

    return-void
.end method

.method synthetic lambda$pinShortcut$95$com-like-rear-Panel(Ljava/lang/String;)V
    .locals 1

    .line 1890
    iget-boolean v0, p0, Lcom/like/rear/Panel;->closed:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->requestPin(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$pinShortcut$96$com-like-rear-Panel(Ljava/lang/String;)V
    .locals 7

    .line 1886
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1887
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "10017"

    const-string v6, "allow"

    const-string v1, "cmd"

    const-string v2, "appops"

    const-string v3, "set"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v0

    .line 1888
    iget v1, v0, Lcom/like/rear/Shizuku$Result;->code:I

    iget-object v0, v0, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shortcut permission "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DriveDeck"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1890
    :cond_0
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda122;

    invoke-direct {v0, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda122;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1891
    return-void
.end method

.method synthetic lambda$pressWidget$112$com-like-rear-Panel(Lcom/like/rear/StaticView;Ljava/lang/String;Ljava/util/function/BiConsumer;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/Boolean;)V
    .locals 1

    .line 2629
    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-ne p1, v0, :cond_4

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 2630
    :cond_0
    iget-object p1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-static {p1}, Lcom/like/rear/CarWidgetButtons;->prompt(Landroid/appwidget/AppWidgetHostView;)Lcom/like/rear/CarWidgetButtons$Prompt;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 2631
    :goto_0
    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, "\u6ca1\u80fd\u5728\u540e\u53f0\u6253\u5f00\uff0c\u6ca1\u6709\u6267\u884c"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p4, p5}, Lcom/like/rear/Panel;->clickWidget(Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    const-string p2, "\u5c0f\u7ec4\u4ef6\u6309\u94ae\u6709\u53d8\u5316\uff0c\u8bf7\u91cd\u8bd5"

    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p3, p2, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2632
    return-void

    .line 2629
    :cond_4
    :goto_2
    return-void
.end method

.method synthetic lambda$refreshCatalog$65$com-like-rear-Panel(Ljava/lang/String;Ljava/util/List;Z)V
    .locals 3

    .line 1353
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->refreshingCatalog:Z

    .line 1354
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1355
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    .line 1356
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2, p1, p2}, Lcom/like/rear/PresetStore;->publish(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1357
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    .line 1359
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "setupDone"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1360
    invoke-virtual {p0}, Lcom/like/rear/Panel;->userStop()V

    .line 1361
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1362
    iput-boolean v0, p0, Lcom/like/rear/Panel;->setupPicked:Z

    .line 1363
    const-string p1, "setup"

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 1366
    :cond_1
    if-eqz p3, :cond_2

    .line 1367
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u5237\u65b0 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u4e2a\u5e94\u7528"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1368
    invoke-virtual {p0}, Lcom/like/rear/Panel;->showPresetPicker()V

    .line 1370
    :cond_2
    return-void

    .line 1354
    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshCatalog$66$com-like-rear-Panel(Z)V
    .locals 1

    .line 1374
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->refreshingCatalog:Z

    .line 1375
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1376
    const-string p1, "\u5237\u65b0\u5931\u8d25\uff0c\u7ee7\u7eed\u4f7f\u7528\u73b0\u6709\u5217\u8868"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1377
    invoke-virtual {p0}, Lcom/like/rear/Panel;->showPresetPicker()V

    .line 1379
    :cond_0
    return-void
.end method

.method synthetic lambda$refreshCatalog$67$com-like-rear-Panel(Z)V
    .locals 4

    .line 1350
    :try_start_0
    invoke-static {}, Lcom/like/rear/PublishedPresets;->fetch()Ljava/lang/String;

    move-result-object v0

    .line 1351
    invoke-static {v0}, Lcom/like/rear/PublishedPresets;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1352
    iget-object v2, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, v0, v1, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda18;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1380
    goto :goto_0

    .line 1371
    :catch_0
    move-exception v0

    .line 1372
    const-string v1, "DriveDeck"

    const-string v2, "\u66f4\u65b0\u8f66\u578b\u9884\u8bbe\u5931\u8d25"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1373
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda19;-><init>(Lcom/like/rear/Panel;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1381
    :goto_0
    return-void
.end method

.method synthetic lambda$repeat$59$com-like-rear-Panel(Ljava/lang/Runnable;Landroid/view/View;)Z
    .locals 1

    .line 1202
    new-instance v0, Lcom/like/rear/Panel$7;

    invoke-direct {v0, p0, p2, p1}, Lcom/like/rear/Panel$7;-><init>(Lcom/like/rear/Panel;Landroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1207
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$retryLater$12$com-like-rear-Panel()V
    .locals 1

    .line 520
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->retrying:Z

    .line 521
    iget-boolean v0, p0, Lcom/like/rear/Panel;->closed:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->wanted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    .line 522
    :cond_0
    return-void
.end method

.method synthetic lambda$showCarPage$121$com-like-rear-Panel(Lcom/like/rear/ShellDisplay;Ljava/lang/String;)V
    .locals 1

    .line 2924
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget p1, p1, Lcom/like/rear/ShellDisplay;->id:I

    invoke-static {v0, p2, p1}, Lcom/like/rear/WidgetWaker;->carPage(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showPresetPicker$71$com-like-rear-Panel(Landroid/app/Dialog;)V
    .locals 0

    .line 1411
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->refreshCatalog(Z)V

    return-void
.end method

.method synthetic lambda$showPresets$77$com-like-rear-Panel(Landroid/app/Dialog;Lcom/like/rear/PresetStore$Preset;)V
    .locals 0

    .line 1630
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->switchPreset(Lcom/like/rear/PresetStore$Preset;)V

    return-void
.end method

.method synthetic lambda$showPresets$78$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1633
    iget-object p3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-static {p0, p3, p1}, Lcom/like/rear/PresetStore;->delete(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    invoke-direct {p0}, Lcom/like/rear/Panel;->showPresets()V

    return-void
.end method

.method synthetic lambda$showPresets$79$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/view/View;)Z
    .locals 3

    .line 1632
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664\u9884\u8bbe\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u300d\uff1f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0, p1, p2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda29;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;)V

    .line 1633
    const-string p1, "\u5220\u9664"

    invoke-virtual {p3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1634
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1635
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$showPresets$80$com-like-rear-Panel()V
    .locals 2

    .line 1644
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1645
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1644
    const/16 v1, 0x2d

    invoke-virtual {p0, v0, v1}, Lcom/like/rear/Panel;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$showPresets$81$com-like-rear-Panel(Landroid/app/Dialog;)V
    .locals 0

    .line 1643
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1644
    new-instance p1, Lcom/like/rear/Panel$$ExternalSyntheticLambda120;

    invoke-direct {p1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda120;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->keepChanges(Ljava/lang/Runnable;)V

    .line 1646
    return-void
.end method

.method synthetic lambda$showReportPreset$84$com-like-rear-Panel(Ljava/lang/String;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 4

    .line 1704
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1705
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u4e0a\u62a5\u5931\u8d25\uff1a"

    if-nez p1, :cond_1

    iget-object p2, p2, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u4e0a\u62a5\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    :goto_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1706
    if-nez p1, :cond_2

    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    return-void

    .line 1707
    :cond_2
    invoke-virtual {p3}, Landroid/app/Dialog;->isShowing()Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1708
    :cond_3
    const-string p1, "\u91cd\u8bd5"

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1709
    iget-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p1, p4, p3}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 1710
    return-void
.end method

.method synthetic lambda$showReportPreset$85$com-like-rear-Panel(Ljava/lang/String;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 7

    .line 1700
    nop

    .line 1701
    :try_start_0
    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->report(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    :goto_0
    move-object v2, p1

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1702
    :goto_1
    nop

    .line 1703
    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda116;

    move-object v0, v6

    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda116;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Lcom/like/rear/PresetStore$Preset;Landroid/app/Dialog;Landroid/widget/TextView;)V

    invoke-virtual {p1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1711
    return-void
.end method

.method synthetic lambda$showUnlock$23$com-like-rear-Panel(Landroid/view/View;)V
    .locals 0

    .line 657
    invoke-direct {p0}, Lcom/like/rear/Panel;->openShop()V

    return-void
.end method

.method synthetic lambda$showUnlock$24$com-like-rear-Panel(Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 2

    .line 673
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 674
    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 675
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncUnlock()V

    .line 676
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 677
    const-string p1, "\u5df2\u6fc0\u6d3b\uff0c\u5168\u90e8\u529f\u80fd\u5df2\u89e3\u9501"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 678
    return-void

    .line 680
    :cond_1
    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v1, 0x1

    invoke-virtual {p2, p3, v1}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 681
    const-string p2, "\u6fc0\u6d3b"

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 682
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 683
    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 684
    return-void

    .line 673
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$showUnlock$25$com-like-rear-Panel(Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    .line 671
    invoke-static {p0, p1}, Lcom/like/rear/License;->activate(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 672
    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/like/rear/Panel$$ExternalSyntheticLambda2;

    move-object v0, v6

    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda2;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {p1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 685
    return-void
.end method

.method synthetic lambda$showUnlock$26$com-like-rear-Panel(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 7

    .line 661
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result p5

    const/4 v0, 0x0

    if-nez p5, :cond_0

    .line 662
    const-string p2, "\u8bf7\u5148\u542f\u52a8\u5e76\u6388\u6743 Shizuku"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 663
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 664
    return-void

    .line 666
    :cond_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 667
    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p2, p3, v0}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 668
    const-string p2, "\u6b63\u5728\u6fc0\u6d3b\u2026"

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 669
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 670
    new-instance p2, Ljava/lang/Thread;

    new-instance p5, Lcom/like/rear/Panel$$ExternalSyntheticLambda70;

    move-object v1, p5

    move-object v2, p0

    move-object v4, p4

    move-object v5, p3

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda70;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/TextView;)V

    const-string p1, "activate"

    invoke-direct {p2, p5, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 685
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 686
    return-void
.end method

.method synthetic lambda$showUnlockPreview$31$com-like-rear-Panel(Landroid/app/Dialog;)V
    .locals 0

    .line 766
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0}, Lcom/like/rear/Panel;->showUnlock()V

    return-void
.end method

.method synthetic lambda$start$100$com-like-rear-Panel(Lcom/like/rear/Shizuku$Result;)V
    .locals 2

    .line 2164
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    .line 2165
    iget v0, p1, Lcom/like/rear/Shizuku$Result;->code:I

    if-nez v0, :cond_0

    .line 2166
    invoke-virtual {p0}, Lcom/like/rear/Panel;->openSurface()V

    .line 2167
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/like/rear/KeepAlive;->wanted(Landroid/content/Context;Z)V

    goto :goto_0

    .line 2169
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LinxKeep"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/like/rear/Panel;->retryLater()V

    .line 2170
    :goto_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 2171
    return-void
.end method

.method synthetic lambda$start$101$com-like-rear-Panel(Z)V
    .locals 7

    .line 2139
    iget-boolean v0, p0, Lcom/like/rear/Panel;->backgroundAllowed:Z

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2140
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/like/rear/KeepAlive;->allow(Landroid/content/Context;Z)V

    .line 2141
    iput-boolean v1, p0, Lcom/like/rear/Panel;->backgroundAllowed:Z

    .line 2143
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->loadCodes()Lcom/like/rear/ShellDisplay$Codes;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    .line 2145
    :cond_1
    const-string v0, "0"

    const-string v1, "com.like.linx.dev"

    const-string v2, "am"

    const-string v3, "force-stop"

    const-string v4, "--user"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    .line 2146
    const-string v0, "\\."

    const-string v1, "com.like.linx"

    const-string v2, "."

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dumpsys activity activities | sed -n \'s/.*Task{[^ ]* #\\([0-9]*\\).*A=[^ ]*:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\\.screen .*/\\1/p\' | head -1"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2147
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "old=$("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "); if [ -n \"$old\" ]; then am stack remove \"$old\"; sleep 0.6; fi; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2148
    nop

    .line 2149
    nop

    .line 2150
    const-string v4, "[.]"

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dumpsys activity activities | awk \'/^Display #/{rear=($2==\"#1\")} rear && /"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\\/com[.]like[.]rear[.]Screen/{found=1} END{exit !found}\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2154
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "am start -W --display 0"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " -f 0x10010000 -n com.like.linx/com.like.rear.Screen"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2155
    const-string v4, "; "

    const-string v5, "input -d 1 keyevent KEYCODE_WAKEUP"

    if-eqz p1, :cond_2

    .line 2157
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " && am start -W --display 0 -f 0x00010000 -n com.like.linx/com.like.rear.Panel --activity-reorder-to-front && sleep 0.7 && task=$("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") && test -n \"$task\" && cmd activity display move-stack \"$task\" 1 && "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 2159
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "for n in 1 2 3; do "

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "; task=$("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "); [ -n \"$task\" ] && cmd activity display move-stack \"$task\" 1 && sleep 0.6 && "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " && "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " && exit 0; sleep 2; done; echo \u80cc\u5c4f\u9875\u9762\u6ca1\u6709\u8d77\u6765; exit 1"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "sh"

    const-string v1, "-c"

    filled-new-array {v0, v1, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 2155
    invoke-static {p0, p1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object p1

    .line 2162
    iget v0, p1, Lcom/like/rear/Shizuku$Result;->code:I

    if-nez v0, :cond_3

    invoke-static {}, Lcom/like/rear/Shizuku;->keepAliveRunning()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/like/rear/Panel;->startRearGuard()V

    .line 2163
    :cond_3
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda68;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/Shizuku$Result;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2172
    return-void
.end method

.method synthetic lambda$start$99$com-like-rear-Panel(Z)V
    .locals 5

    .line 2112
    const-string v0, "keyevent"

    const-string v1, "KEYCODE_WAKEUP"

    const-string v2, "input"

    const-string v3, "-d"

    const-string v4, "1"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    .line 2113
    if-eqz p1, :cond_0

    .line 2114
    const-string p1, "front"

    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    .line 2115
    invoke-direct {p0}, Lcom/like/rear/Panel;->startRearGuard()V

    .line 2117
    :cond_0
    return-void
.end method

.method synthetic lambda$stop$127$com-like-rear-Panel()V
    .locals 1

    .line 3085
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/like/rear/Panel;->retrying:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    if-eq v0, p0, :cond_0

    sget-object v0, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/KeepAlive;->stop(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$switchPreset$76$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;)V
    .locals 0

    .line 1570
    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->applyPreset(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$syncStaticWidget$110$com-like-rear-Panel(Ljava/lang/String;)V
    .locals 1

    .line 2517
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/like/rear/KeepAlive;->letWork(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$touch$124$com-like-rear-Panel()V
    .locals 2

    .line 3013
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u89e6\u6478\u8fde\u63a5\u4e2d\u65ad\uff0c\u8bf7\u505c\u6b62\u540e\u91cd\u65b0\u6295\u5c4f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$touch$125$com-like-rear-Panel(IJFF)V
    .locals 1

    .line 3004
    iget-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    if-nez v0, :cond_0

    return-void

    .line 3006
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 3007
    iget-object p1, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {p1, p2, p3}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 3008
    iget-object p1, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {p1, p4}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 3009
    iget-object p1, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {p1, p5}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 3010
    iget-object p1, p0, Lcom/like/rear/Panel;->pipe:Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3014
    goto :goto_0

    .line 3011
    :catch_0
    move-exception p1

    .line 3012
    invoke-virtual {p0}, Lcom/like/rear/Panel;->closePipe()V

    .line 3013
    iget-object p1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/like/rear/Panel$$ExternalSyntheticLambda110;

    invoke-direct {p2, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda110;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3015
    :goto_0
    return-void
.end method

.method synthetic lambda$watchLicense$32$com-like-rear-Panel()V
    .locals 2

    .line 773
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda129;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda129;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method launch()V
    .locals 11

    .line 2883
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u6295\u5c4f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2884
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->active()V

    .line 2885
    :cond_1
    iget-object v3, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    .line 2886
    iget v0, v3, Lcom/like/rear/ShellDisplay;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 2887
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 2888
    iget-object v4, v0, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object v8, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/like/rear/Panel;->appName(Lcom/like/rear/PresetStore$Preset;)Ljava/lang/String;

    move-result-object v9

    .line 2889
    invoke-virtual {p0}, Lcom/like/rear/Panel;->lynkDefault()Z

    move-result v5

    .line 2890
    invoke-direct {p0}, Lcom/like/rear/Panel;->castComponent()Landroid/content/ComponentName;

    move-result-object v7

    .line 2891
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lcom/like/rear/Panel$$ExternalSyntheticLambda31;

    move-object v1, v10

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/like/rear/Panel$$ExternalSyntheticLambda31;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/ShellDisplay;Ljava/lang/String;ZLjava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2921
    return-void
.end method

.method loadCodes()Lcom/like/rear/ShellDisplay$Codes;
    .locals 5

    .line 2177
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "codes:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2178
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2179
    if-nez v1, :cond_1

    .line 2180
    const-string v1, "codes"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/like/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/like/rear/Shizuku$Result;

    move-result-object v1

    .line 2181
    invoke-virtual {v1}, Lcom/like/rear/Shizuku$Result;->ok()Z

    move-result v3

    if-nez v3, :cond_0

    return-object v2

    .line 2182
    :cond_0
    iget-object v2, v1, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    iget-object v1, v1, Lcom/like/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v3, "OK:codes:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x9

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2183
    iget-object v2, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2185
    :cond_1
    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2186
    new-instance v1, Lcom/like/rear/ShellDisplay$Codes;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lcom/like/rear/ShellDisplay$Codes;-><init>(III)V

    return-object v1
.end method

.method loadView(Lcom/like/rear/PresetStore$View;)V
    .locals 1

    .line 1553
    iget v0, p1, Lcom/like/rear/PresetStore$View;->scale:F

    iput v0, p0, Lcom/like/rear/Panel;->scale:F

    iget v0, p1, Lcom/like/rear/PresetStore$View;->left:F

    iput v0, p0, Lcom/like/rear/Panel;->left:F

    iget v0, p1, Lcom/like/rear/PresetStore$View;->top:F

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    .line 1554
    iget v0, p1, Lcom/like/rear/PresetStore$View;->cropW:I

    iput v0, p0, Lcom/like/rear/Panel;->width:I

    iget v0, p1, Lcom/like/rear/PresetStore$View;->cropH:I

    iput v0, p0, Lcom/like/rear/Panel;->height:I

    .line 1555
    iget v0, p1, Lcom/like/rear/PresetStore$View;->cutY:I

    iput v0, p0, Lcom/like/rear/Panel;->cutY:I

    iget p1, p1, Lcom/like/rear/PresetStore$View;->cutH:I

    iput p1, p0, Lcom/like/rear/Panel;->cutH:I

    .line 1556
    iget-object p1, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->cropW:Landroid/widget/SeekBar;

    iget v0, p0, Lcom/like/rear/Panel;->width:I

    add-int/lit16 v0, v0, -0xa0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1557
    :cond_0
    iget-object p1, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/like/rear/Panel;->cropH:Landroid/widget/SeekBar;

    iget v0, p0, Lcom/like/rear/Panel;->height:I

    add-int/lit16 v0, v0, -0xa0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1558
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyCrop()V

    .line 1559
    return-void
.end method

.method lynkDefault()Z
    .locals 3

    .line 2857
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 2858
    if-eqz v0, :cond_0

    const-string v1, "com.lynkco.customer"

    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 3273
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 3274
    const/4 v0, -0x1

    const/16 v1, 0x2c

    if-eq p1, v1, :cond_4

    const/16 v2, 0x2d

    if-ne p1, v2, :cond_0

    goto :goto_1

    .line 3283
    :cond_0
    const/16 v1, 0x29

    if-eq p1, v1, :cond_1

    const/16 v1, 0x2a

    if-eq p1, v1, :cond_1

    if-eq p1, v2, :cond_1

    return-void

    .line 3284
    :cond_1
    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_0

    .line 3285
    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 3286
    invoke-virtual {p0}, Lcom/like/rear/Panel;->carFile()Ljava/io/File;

    move-result-object p3

    .line 3287
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/like/rear/Panel$$ExternalSyntheticLambda0;-><init>(Lcom/like/rear/Panel;ILandroid/net/Uri;Ljava/io/File;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3324
    return-void

    .line 3284
    :cond_3
    :goto_0
    return-void

    .line 3275
    :cond_4
    :goto_1
    iget p3, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 3276
    if-lez p3, :cond_7

    .line 3277
    if-eq p2, v0, :cond_5

    invoke-direct {p0, p3}, Lcom/like/rear/Panel;->rejectWidgetBind(I)V

    goto :goto_2

    .line 3278
    :cond_5
    if-ne p1, v1, :cond_6

    invoke-direct {p0, p3}, Lcom/like/rear/Panel;->acceptWidgetBind(I)V

    goto :goto_2

    .line 3279
    :cond_6
    invoke-direct {p0, p3}, Lcom/like/rear/Panel;->completeRearWidgetBind(I)V

    .line 3281
    :cond_7
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 253
    iget-object v0, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    const-string v1, "settings"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "advanced"

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 258
    return-void

    .line 254
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "home"

    :goto_1
    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 255
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 260
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 261
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 262
    const-string v1, "pendingWidgetId"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    .line 263
    const-string v1, "bindingCarWidget"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    .line 265
    :cond_0
    sget-object p1, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    .line 266
    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    invoke-direct {p1}, Lcom/like/rear/Panel;->shutdown()V

    .line 267
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "quiet"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    .line 268
    iput-boolean v2, p0, Lcom/like/rear/Panel;->quiet:Z

    .line 269
    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->moveTaskToBack(Z)Z

    .line 270
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 272
    :cond_2
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/like/rear/Panel;->unlockReceiver:Landroid/content/BroadcastReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.USER_PRESENT"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 273
    iget-object p1, p0, Lcom/like/rear/Panel;->castDisplayStates:[I

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->castDisplayState(I)I

    move-result v1

    aput v1, p1, v0

    .line 274
    iget-object p1, p0, Lcom/like/rear/Panel;->castDisplayStates:[I

    invoke-direct {p0, v2}, Lcom/like/rear/Panel;->castDisplayState(I)I

    move-result v1

    aput v1, p1, v2

    .line 275
    const-class p1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/like/rear/Panel;->castDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    iget-object v3, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v1, v3}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 276
    new-instance p1, Lcom/like/rear/CastSaver;

    invoke-direct {p1, p0}, Lcom/like/rear/CastSaver;-><init>(Lcom/like/rear/Panel;)V

    iput-object p1, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    .line 277
    sput-object p0, Lcom/like/rear/Panel;->active:Lcom/like/rear/Panel;

    .line 278
    const-string p1, "published"

    invoke-virtual {p0, p1, v0}, Lcom/like/rear/Panel;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 279
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "licenseTest"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/like/rear/License;->resume(Landroid/content/Context;Z)V

    .line 280
    invoke-static {}, Lcom/like/rear/License;->ok()Z

    move-result p1

    sput-boolean p1, Lcom/like/rear/License;->unlocked:Z

    .line 281
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, p1}, Lcom/like/rear/PresetStore;->active(Landroid/content/Context;Landroid/content/SharedPreferences;)Lcom/like/rear/PresetStore$Preset;

    .line 282
    invoke-static {p0}, Lcom/like/rear/KeepAlive;->applyHidden(Landroid/content/Context;)V

    .line 283
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cropW"

    const/16 v3, 0x260

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->width:I

    .line 284
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cropH"

    const/16 v3, 0x23c

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->height:I

    .line 285
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "left"

    const/4 v3, 0x0

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->left:F

    .line 286
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "top"

    const/high16 v3, -0x3d800000    # -64.0f

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->top:F

    .line 287
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "scale"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 288
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const v3, 0x3eff2921

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->scale:F

    .line 289
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cutY"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->cutY:I

    .line 290
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cutH"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/like/rear/Panel;->cutH:I

    .line 291
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-static {p1}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mode"

    const-string v3, "static"

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-string p1, "3d"

    :goto_0
    iput-object p1, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    .line 292
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->viewOf(Lcom/like/rear/PresetStore$Preset;)Lcom/like/rear/PresetStore$View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->loadView(Lcom/like/rear/PresetStore$View;)V

    .line 293
    new-instance p1, Lcom/like/rear/Ui;

    invoke-direct {p1, p0}, Lcom/like/rear/Ui;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    .line 294
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 295
    const/high16 v1, -0x1000000

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 296
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    .line 297
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->settingsBody:Landroid/widget/LinearLayout;

    .line 298
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->advancedBody:Landroid/widget/LinearLayout;

    .line 299
    iget-object v1, p0, Lcom/like/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->pageScroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    .line 300
    iget-object v1, p0, Lcom/like/rear/Panel;->settingsBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->pageScroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->settingsScroll:Landroid/widget/ScrollView;

    .line 301
    iget-object v1, p0, Lcom/like/rear/Panel;->advancedBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->pageScroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->advancedScroll:Landroid/widget/ScrollView;

    .line 302
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    .line 303
    iget-object v1, p0, Lcom/like/rear/Panel;->setupBody:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->pageScroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    iput-object v1, p0, Lcom/like/rear/Panel;->setupScroll:Landroid/widget/ScrollView;

    .line 304
    iget-object v1, p0, Lcom/like/rear/Panel;->setupScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    iget-object v1, p0, Lcom/like/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    iget-object v1, p0, Lcom/like/rear/Panel;->settingsScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    iget-object v1, p0, Lcom/like/rear/Panel;->advancedScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->setContentView(Landroid/view/View;)V

    .line 309
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 310
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 311
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 312
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda44;-><init>(Lcom/like/rear/Panel;)V

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 322
    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildHome()V

    .line 327
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "setupDone"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "home"

    goto :goto_1

    :cond_4
    const-string p1, "setup"

    :goto_1
    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 328
    new-instance p1, Lcom/like/rear/Panel$$ExternalSyntheticLambda45;

    invoke-direct {p1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda45;-><init>(Lcom/like/rear/Panel;)V

    invoke-static {p1}, Lcom/like/rear/Shizuku;->setListener(Lcom/like/rear/Shizuku$Listener;)V

    .line 338
    invoke-static {p0}, Lcom/like/rear/Shizuku;->connect(Landroid/content/Context;)Z

    .line 339
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 340
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "lastDisplay"

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 341
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    if-le p1, v2, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Shizuku \u5df2\u6388\u6743 \u00b7 \u4e0a\u6b21\u865a\u62df\u5c4f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_5
    const-string p1, "Shizuku \u5df2\u6388\u6743"

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 343
    :cond_6
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 344
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 345
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 347
    new-instance p1, Lcom/like/rear/Ui;

    invoke-direct {p1, p0}, Lcom/like/rear/Ui;-><init>(Landroid/content/Context;)V

    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v0

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda46;-><init>(Lcom/like/rear/Panel;)V

    invoke-static {p0, p1, v0, v1}, Lcom/like/rear/Updater;->check(Landroid/app/Activity;Lcom/like/rear/Ui;Ljava/util/concurrent/ExecutorService;Ljava/lang/Runnable;)V

    .line 351
    invoke-virtual {p0}, Lcom/like/rear/Panel;->autoProject()V

    .line 352
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 3104
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    .line 3109
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/like/rear/KeepAlive;->hidden(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3110
    :cond_0
    const-string v0, "LinxKeep"

    const-string v1, "panel closed, cast goes on"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 3111
    :cond_1
    invoke-direct {p0}, Lcom/like/rear/Panel;->shutdown()V

    .line 3112
    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 3113
    return-void
.end method

.method onPrimaryAction()V
    .locals 4

    .line 1308
    iget-boolean v0, p0, Lcom/like/rear/Panel;->updateRequired:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u66f4\u65b0\u5e94\u7528"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1309
    :cond_0
    iget-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    if-eqz v0, :cond_1

    return-void

    .line 1310
    :cond_1
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1311
    invoke-static {p0}, Lcom/like/rear/Shizuku;->requestPermission(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1312
    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const-string v0, "\u5df2\u6388\u6743\uff0c\u6b63\u5728\u51c6\u5907\u6295\u5c4f"

    :cond_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1313
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->autoProject()V

    .line 1314
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 1315
    return-void

    .line 1317
    :cond_4
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    if-eqz v0, :cond_5

    .line 1318
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u56de\u5230\u80cc\u5c4f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1319
    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    goto :goto_1

    .line 1320
    :cond_5
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 1321
    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 1322
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 1323
    if-eqz v0, :cond_6

    iput-boolean v1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 1324
    :cond_6
    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    const-string v0, "\u6b63\u5728\u5207\u56de\u8f66\u63a7"

    goto :goto_0

    :cond_7
    const-string v0, "\u6b63\u5728\u91cd\u65b0\u6295\u5c4f"

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1325
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda1;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1326
    goto :goto_1

    .line 1327
    :cond_8
    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v0, :cond_9

    iput-boolean v1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 1328
    :cond_9
    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    .line 1330
    :goto_1
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda30;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1331
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 3267
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 3268
    const-string v0, "pendingWidgetId"

    iget v1, p0, Lcom/like/rear/Panel;->pendingWidgetId:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3269
    const-string v0, "bindingCarWidget"

    iget-boolean v1, p0, Lcom/like/rear/Panel;->bindingCarWidget:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3270
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 3088
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 3089
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    .line 3090
    invoke-direct {p0}, Lcom/like/rear/Panel;->keepCatalog()V

    .line 3091
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 3092
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncStaticWidget()V

    .line 3094
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/like/rear/Shizuku;->keepAliveRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3095
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda17;-><init>(Lcom/like/rear/Panel;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3096
    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 3098
    iget-object v0, p0, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->officialControlDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 3099
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->quiet:Z

    iput-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    .line 3100
    invoke-direct {p0}, Lcom/like/rear/Panel;->syncMakerCard()V

    .line 3101
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 3102
    return-void
.end method

.method openSurface()V
    .locals 10

    .line 2801
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/like/rear/Panel;->staging:Z

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    invoke-virtual {v0}, Lcom/like/rear/Screen;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    .line 2803
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->validSession()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->release()V

    .line 2804
    :cond_1
    iget-object v0, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    iget-object v2, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    if-ne v0, v2, :cond_2

    goto/16 :goto_2

    .line 2805
    :cond_2
    iget-object v0, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    iput-object v0, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    .line 2806
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2807
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/like/rear/Panel;->refreshPreview:Ljava/lang/Runnable;

    const-wide/16 v3, 0x15e

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2808
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-eqz v0, :cond_3

    return-void

    .line 2809
    :cond_3
    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v0}, Lcom/like/rear/CastSaver;->started()V

    .line 2810
    :cond_4
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_6

    .line 2811
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget-object v1, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Lcom/like/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 2812
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    .line 2813
    iget v1, v0, Lcom/like/rear/ShellDisplay;->id:I

    .line 2814
    invoke-virtual {p0}, Lcom/like/rear/Panel;->lynkDefault()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;

    invoke-direct {v3, p0, v1, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;-><init>(Lcom/like/rear/Panel;ILcom/like/rear/ShellDisplay;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2820
    :goto_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 2821
    const-string v0, "LynkSurface"

    iget-object v1, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v1, v1, Lcom/like/rear/ShellDisplay;->id:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attached "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2822
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 2823
    return-void

    .line 2825
    :cond_6
    iget-object v0, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    if-eqz v0, :cond_9

    .line 2826
    invoke-static {}, Lcom/like/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v2

    iget-object v3, p0, Lcom/like/rear/Panel;->codes:Lcom/like/rear/ShellDisplay$Codes;

    const-string v4, "LynkPortrait"

    iget-object v8, p0, Lcom/like/rear/Panel;->surface:Landroid/view/Surface;

    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "saver30"

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1e

    goto :goto_1

    :cond_7
    const/4 v0, 0x0

    :goto_1
    move v9, v0

    const/16 v5, 0x260

    const/16 v6, 0x52c

    const/16 v7, 0x103

    invoke-static/range {v2 .. v9}, Lcom/like/rear/ShellDisplay;->create(Landroid/os/IBinder;Lcom/like/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;I)Lcom/like/rear/ShellDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    .line 2827
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v0, :cond_8

    .line 2828
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v0, v0, Lcom/like/rear/ShellDisplay;->id:I

    .line 2829
    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->rememberDisplay(I)V

    .line 2830
    iget-object v1, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda17;-><init>(Lcom/like/rear/Panel;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2831
    iget-object v1, p0, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda34;-><init>(Lcom/like/rear/Panel;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2835
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 2836
    invoke-virtual {p0}, Lcom/like/rear/Panel;->launch()V

    .line 2837
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 2838
    goto :goto_3

    .line 2827
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u865a\u62df\u5c4f\u521b\u5efa\u5931\u8d25"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2825
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u8bfb\u53d6\u7cfb\u7edf\u63a5\u53e3\u5931\u8d25"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2804
    :cond_a
    :goto_2
    return-void

    .line 2838
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2839
    :goto_3
    return-void

    .line 2801
    :cond_b
    :goto_4
    return-void
.end method

.method pageHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 8

    .line 221
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 222
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 223
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 224
    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 225
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v5, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v5, p3, v6, v7, p4}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/like/rear/Ui;->small(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p3

    .line 227
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x2a

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    invoke-direct {p4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object p3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p3}, Lcom/like/rear/Ui;->spacer()Landroid/view/View;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    if-eqz p5, :cond_0

    .line 230
    iget-object p3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object p4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p4, p5, v6, v7, p6}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/like/rear/Ui;->small(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p3

    .line 231
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result p5

    invoke-direct {p4, v3, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    :cond_0
    iget-object p3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 p4, 0x41c00000    # 24.0f

    const p5, -0x121217

    invoke-virtual {p3, p2, p4, p5}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 234
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 235
    const/4 p4, 0x2

    invoke-virtual {p0, p4}, Lcom/like/rear/Panel;->dp(I)I

    move-result p4

    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 236
    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result p4

    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 237
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    iget-object p2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {p2}, Lcom/like/rear/Ui;->hline()Landroid/view/View;

    move-result-object p2

    .line 239
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, 0x1

    invoke-virtual {p0, p4}, Lcom/like/rear/Panel;->dp(I)I

    move-result p4

    invoke-direct {p3, v2, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    return-void
.end method

.method pageScroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
    .locals 5

    .line 211
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 212
    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    const/16 v4, 0x28

    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 214
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 215
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 216
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    const/16 p1, 0x8

    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 218
    return-object v1
.end method

.method pick(I)V
    .locals 2

    .line 3262
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3263
    const/16 v1, 0x29

    if-ne p1, v1, :cond_0

    const-string v1, "\u9009\u62e9\u8f66\u8f86\u4fa7\u9762\u56fe"

    goto :goto_0

    :cond_0
    const-string v1, "\u9009\u62e9\u80cc\u666f\u56fe"

    :goto_0
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/like/rear/Panel;->startActivityForResult(Landroid/content/Intent;I)V

    .line 3264
    return-void
.end method

.method pickCastApp()V
    .locals 18

    .line 1433
    move-object/from16 v6, p0

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 1434
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1435
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1436
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v5, v1, v7}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 1437
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1438
    if-eqz v3, :cond_0

    iget-boolean v8, v3, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v8, :cond_0

    iget-object v8, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v8, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1439
    const-string v9, "com.lynkco.customer"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1440
    :cond_0
    goto :goto_0

    .line 1441
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    .line 1442
    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda124;

    invoke-direct {v1, v0, v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda124;-><init>(Ljava/text/Collator;Landroid/content/pm/PackageManager;)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 1443
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v11, v0, [Ljava/lang/String;

    .line 1444
    const-string v0, "\u9886\u514b \u00b7 \u9ed8\u8ba4\u8f66\u578b"

    aput-object v0, v11, v7

    .line 1445
    move v0, v7

    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 1446
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 1447
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v5}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u00b7 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v11, v0

    .line 1445
    goto :goto_1

    .line 1449
    :cond_2
    iget-object v0, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1450
    const/16 v2, 0xe

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v7, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1451
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1452
    const-string v3, "\u641c\u7d22\u5e94\u7528\u540d\u6216\u5305\u540d"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1453
    const v3, -0xa7a7a3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1454
    const v3, -0x121217

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1455
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1456
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v8, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1457
    new-instance v13, Landroid/widget/ListView;

    invoke-direct {v13, v6}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 1458
    invoke-virtual {v13, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 1459
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x140

    invoke-virtual {v6, v9}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    invoke-direct {v8, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1460
    iget-object v8, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0x72726e

    const-string v12, "\u6ca1\u6709\u5339\u914d\u7684\u5e94\u7528"

    invoke-virtual {v8, v12, v9, v10}, Lcom/like/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 1461
    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1462
    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1463
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x40

    invoke-virtual {v6, v10}, Lcom/like/rear/Panel;->dp(I)I

    move-result v10

    invoke-direct {v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1464
    invoke-virtual {v13, v8}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 1465
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    .line 1466
    new-instance v12, Landroid/widget/ArrayAdapter;

    const v8, 0x109000f

    invoke-direct {v12, v6, v8}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 1467
    invoke-virtual {v13, v12}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1468
    new-instance v10, Lcom/like/rear/Panel$$ExternalSyntheticLambda125;

    move-object v8, v10

    move-object v9, v2

    move-object v7, v10

    move-object/from16 v10, v16

    move-object/from16 v17, v13

    invoke-direct/range {v8 .. v13}, Lcom/like/rear/Panel$$ExternalSyntheticLambda125;-><init>(Landroid/widget/EditText;Ljava/util/List;[Ljava/lang/String;Landroid/widget/ArrayAdapter;Landroid/widget/ListView;)V

    .line 1486
    new-instance v8, Lcom/like/rear/Panel$8;

    invoke-direct {v8, v6, v7}, Lcom/like/rear/Panel$8;-><init>(Lcom/like/rear/Panel;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v8}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1491
    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, v6}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1492
    invoke-virtual {v8, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1493
    iget-object v1, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1494
    const/16 v2, 0x12

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v10

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    const/16 v11, 0x10

    invoke-virtual {v6, v11}, Lcom/like/rear/Panel;->dp(I)I

    move-result v11

    invoke-virtual {v1, v9, v10, v2, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1495
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const v9, -0xe1e1df

    const/high16 v10, 0x40c00000    # 6.0f

    const v11, -0xf2f2f2

    invoke-virtual {v2, v11, v9, v10}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1496
    iget-object v2, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const-string v9, "\u9009\u62e9\u5df2\u5b89\u88c5\u5e94\u7528"

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-virtual {v2, v9, v10, v3}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1497
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1498
    const/16 v3, 0xa

    invoke-virtual {v6, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1499
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1500
    iget-object v0, v6, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;

    invoke-direct {v2, v8}, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;-><init>(Landroid/app/Dialog;)V

    const-string v9, "\u53d6\u6d88"

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v0, v9, v11, v10, v2}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 1501
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-virtual {v6, v9}, Lcom/like/rear/Panel;->dp(I)I

    move-result v9

    invoke-direct {v2, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1502
    invoke-virtual {v6, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1503
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1504
    invoke-virtual {v8, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1505
    new-instance v9, Lcom/like/rear/Panel$$ExternalSyntheticLambda126;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, v16

    move-object v3, v8

    invoke-direct/range {v0 .. v5}, Lcom/like/rear/Panel$$ExternalSyntheticLambda126;-><init>(Lcom/like/rear/Panel;Ljava/util/List;Landroid/app/Dialog;Ljava/util/ArrayList;Landroid/content/pm/PackageManager;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v9}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1525
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    .line 1526
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1527
    if-eqz v0, :cond_3

    .line 1528
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1529
    invoke-virtual/range {p0 .. p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1530
    const/16 v2, 0x20

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    sub-int/2addr v1, v2

    const/16 v2, 0x168

    invoke-virtual {v6, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1, v15}, Landroid/view/Window;->setLayout(II)V

    .line 1531
    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1532
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1533
    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1536
    :cond_3
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 1537
    return-void
.end method

.method pinShortcut()V
    .locals 3

    .line 1884
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    .line 1885
    iget-object v1, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda74;

    invoke-direct {v2, p0, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda74;-><init>(Lcom/like/rear/Panel;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1892
    return-void
.end method

.method pressWidget(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/function/BiConsumer;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 2626
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v7

    .line 2627
    iget-object v2, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    .line 2628
    iget-object v8, p0, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    new-instance v9, Lcom/like/rear/Panel$$ExternalSyntheticLambda6;

    move-object v0, v9

    move-object v1, p0

    move-object v3, v7

    move-object v4, p3

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda6;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/StaticView;Ljava/lang/String;Ljava/util/function/BiConsumer;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v8, v7, v9}, Lcom/like/rear/WidgetWaker;->wake(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 2633
    return-void
.end method

.method previewSize()[I
    .locals 5

    .line 1953
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1954
    nop

    .line 1955
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    .line 1956
    const/high16 v2, 0x44620000    # 904.0f

    const/high16 v3, 0x440f0000    # 572.0f

    if-eqz v1, :cond_0

    .line 1957
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1958
    invoke-virtual {v1, v4}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 1959
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    mul-float/2addr v1, v2

    iget v2, v4, Landroid/util/DisplayMetrics;->xdpi:F

    div-float v2, v1, v2

    .line 1960
    iget v1, v0, Landroid/util/DisplayMetrics;->ydpi:F

    mul-float/2addr v1, v3

    iget v3, v4, Landroid/util/DisplayMetrics;->ydpi:F

    div-float v3, v1, v3

    .line 1962
    :cond_0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 1963
    cmpl-float v1, v2, v0

    if-lez v1, :cond_1

    div-float v1, v0, v2

    mul-float/2addr v3, v1

    move v2, v0

    .line 1964
    :cond_1
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method readImport(Landroid/net/Uri;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3326
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3327
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 3328
    if-eqz p1, :cond_4

    .line 3329
    const/16 v1, 0x1000

    :try_start_0
    new-array v1, v1, [B

    .line 3330
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 3331
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const/high16 v4, 0x10000

    if-gt v3, v4, :cond_0

    .line 3332
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 3331
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u914d\u7f6e\u8d85\u8fc7 64 KB"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3334
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 3335
    :cond_2
    const-string p1, "UTF-8"

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3336
    const-string v0, "\ufeff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_3
    return-object p1

    .line 3327
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 3328
    :cond_4
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3327
    :goto_1
    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v0
.end method

.method rearOn()Z
    .locals 3

    .line 117
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/like/rear/Panel;->castDisplayState(I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method rebuildSettings()V
    .locals 1

    .line 1212
    iget-object v0, p0, Lcom/like/rear/Panel;->settingsBody:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1214
    invoke-virtual {p0}, Lcom/like/rear/Panel;->buildLook()V

    .line 1215
    return-void
.end method

.method refreshWidget()Z
    .locals 1

    .line 2646
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    invoke-static {v0}, Lcom/like/rear/CarWidgetButtons;->refresh(Landroid/appwidget/AppWidgetHostView;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2647
    :goto_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->readWidgetSoon()V

    .line 2648
    return v0
.end method

.method release()V
    .locals 0

    .line 3042
    invoke-static {}, Lcom/like/rear/Shizuku;->stopKeepAlive()V

    .line 3043
    invoke-direct {p0}, Lcom/like/rear/Panel;->closeCast()V

    .line 3044
    return-void
.end method

.method reloadStatic()V
    .locals 1

    .line 3257
    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v0}, Lcom/like/rear/StaticView;->reload()V

    .line 3258
    :cond_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 3259
    return-void
.end method

.method rememberDisplay(I)V
    .locals 4

    .line 2768
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    const-string v3, "createdDisplays"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2769
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2770
    iget-object v1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "lastDisplay"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "activeDisplay"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2771
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "created "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " history="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LynkSurface"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2772
    return-void
.end method

.method renderPreview()V
    .locals 10

    .line 1972
    iget-object v0, p0, Lcom/like/rear/Panel;->preview:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 1973
    :cond_0
    iget-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->renderPickPreview()V

    return-void

    .line 1974
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x388

    const/16 v2, 0x23c

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1975
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1976
    iget-boolean v4, p0, Lcom/like/rear/Panel;->widgetMode:Z

    const/high16 v5, 0x440f0000    # 572.0f

    const/high16 v6, 0x44620000    # 904.0f

    if-eqz v4, :cond_3

    .line 1977
    iget-object v1, p0, Lcom/like/rear/Panel;->rearWidgetCanvas:Landroid/widget/FrameLayout;

    .line 1978
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    .line 1979
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v6, v2

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v5, v2

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1980
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1982
    :cond_2
    iget-object v1, p0, Lcom/like/rear/Panel;->preview:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1983
    return-void

    .line 1985
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v4}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v4

    if-lez v4, :cond_4

    .line 1986
    iget-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v1}, Lcom/like/rear/StaticView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v6, v1

    iget-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v1}, Lcom/like/rear/StaticView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v5, v1

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1987
    iget-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {v1, v3}, Lcom/like/rear/StaticView;->draw(Landroid/graphics/Canvas;)V

    .line 1988
    iget-object v1, p0, Lcom/like/rear/Panel;->preview:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1989
    return-void

    .line 1991
    :cond_4
    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1992
    iget v4, p0, Lcom/like/rear/Panel;->width:I

    rsub-int v4, v4, 0x388

    iget v5, p0, Lcom/like/rear/Panel;->height:I

    rsub-int v5, v5, 0x23c

    const/4 v6, 0x2

    div-int/2addr v5, v6

    .line 1993
    iget-object v7, p0, Lcom/like/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    if-eqz v7, :cond_5

    .line 1994
    iget-object v7, p0, Lcom/like/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-direct {v8, v9, v9, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v6}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, 0x0

    invoke-virtual {v3, v7, v2, v8, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1996
    :cond_5
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 1997
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1998
    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1999
    const v1, -0x3fff3760

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2000
    int-to-float v1, v4

    const/high16 v2, 0x3fc00000    # 1.5f

    add-float/2addr v1, v2

    int-to-float v6, v5

    add-float/2addr v6, v2

    iget v7, p0, Lcom/like/rear/Panel;->width:I

    add-int/2addr v4, v7

    int-to-float v4, v4

    sub-float v7, v4, v2

    iget v4, p0, Lcom/like/rear/Panel;->height:I

    add-int/2addr v5, v4

    int-to-float v4, v5

    sub-float v2, v4, v2

    move v4, v1

    move v5, v6

    move v6, v7

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2001
    iget-object v1, p0, Lcom/like/rear/Panel;->preview:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2002
    return-void
.end method

.method resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;
    .locals 3

    .line 2873
    :try_start_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    .line 2874
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 2873
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 2875
    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 2876
    if-eqz v1, :cond_0

    iget-boolean v2, v1, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2877
    new-instance p1, Landroid/content/ComponentName;

    iget-object v0, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 2878
    :cond_0
    goto :goto_0

    .line 2879
    :catchall_0
    move-exception p1

    :cond_1
    nop

    .line 2880
    const/4 p1, 0x0

    return-object p1
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 4

    .line 166
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v0}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 167
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 168
    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 169
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 170
    iget-object v2, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    return-object v0
.end method

.method rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 3

    .line 174
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2, v1, p3}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/like/rear/Panel;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p2

    .line 175
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p3, v2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 176
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->dp(I)I

    move-result v0

    iput v0, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 177
    :cond_0
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    return-object p2
.end method

.method saveByMode(ZI)V
    .locals 2

    .line 125
    if-eqz p1, :cond_2

    .line 126
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castDraws()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->boundCarWidgetId()I

    move-result p1

    if-lez p1, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    const-string p1, "static"

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->setMode(Ljava/lang/String;)V

    .line 128
    iget-object p1, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "saverStatic"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 129
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7535\u91cf "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "%\uff0c\u5df2\u81ea\u52a8\u8f6c\u4e3a\u9759\u6001"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 126
    :cond_1
    :goto_0
    return-void

    .line 131
    :cond_2
    const-string p1, "3d"

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->setMode(Ljava/lang/String;)V

    .line 132
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string p2, "\u5df2\u6062\u590d 3D \u6295\u5c4f"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    :goto_1
    return-void
.end method

.method section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v1, 0x41880000    # 17.0f

    const v2, -0x121217

    invoke-virtual {v0, p1, v1, v2}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 193
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 194
    const/16 v1, 0x16

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/like/rear/Panel;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 196
    iget-object v1, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    return-object p1
.end method

.method selectBackground(Lcom/like/rear/SideBackground;)V
    .locals 0

    .line 1837
    invoke-static {p0, p1}, Lcom/like/rear/SideBackground;->select(Landroid/content/Context;Lcom/like/rear/SideBackground;)V

    .line 1838
    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    invoke-virtual {p1}, Lcom/like/rear/StaticView;->backgroundPicked()V

    .line 1839
    :cond_0
    invoke-direct {p0}, Lcom/like/rear/Panel;->markBackground()V

    .line 1840
    invoke-virtual {p0}, Lcom/like/rear/Panel;->reloadStatic()V

    .line 1841
    return-void
.end method

.method setMode(Ljava/lang/String;)V
    .locals 3

    .line 3139
    const-string v0, "3d"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/like/rear/License;->unlocked:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->showUnlock()V

    return-void

    .line 3140
    :cond_0
    const-string v0, "static"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/CarWidgetProfile;->supports(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3141
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fd8\u4e0d\u652f\u6301"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u7684\u5c0f\u7ec4\u4ef6\uff0c\u53ea\u80fd\u7528 3D \u6295\u5c4f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3142
    return-void

    .line 3144
    :cond_1
    iput-object p1, p0, Lcom/like/rear/Panel;->mode:Ljava/lang/String;

    .line 3145
    iget-object v0, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "saverStatic"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3146
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    move p1, v0

    .line 3147
    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    iput-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    .line 3148
    :cond_3
    invoke-virtual {p0}, Lcom/like/rear/Panel;->applyMode()V

    .line 3149
    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/like/rear/Panel;->start()V

    .line 3150
    :cond_4
    iget-object p1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9759\u6001\uff1a\u8f66\u51b5\u548c\u6309\u94ae\u6765\u81ea"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u7684\u5c0f\u7ec4\u4ef6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 3151
    :cond_5
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "3D\uff1a\u6295\u5c4f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3150
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3152
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 3153
    return-void
.end method

.method shortcutLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1846
    invoke-direct {p0}, Lcom/like/rear/Panel;->castComponent()Landroid/content/ComponentName;

    move-result-object v0

    .line 1847
    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/like/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 1848
    :cond_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1849
    :try_start_0
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 1850
    invoke-virtual {v2, v0, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1851
    :catch_0
    move-exception v0

    .line 1852
    :cond_1
    invoke-static {p0, p1}, Lcom/like/rear/PresetStore;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1853
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object p1

    iget-object p1, p1, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    const-string v0, " \u00b7 "

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    aget-object v0, p1, v1

    :cond_2
    return-object v0
.end method

.method shortcutPinned(Ljava/lang/String;)Z
    .locals 3

    .line 1870
    :try_start_0
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->getPinnedShortcuts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutInfo;

    .line 1871
    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/like/rear/Panel;->shortcutId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1872
    :cond_1
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "DriveDeck"

    const-string v1, "pinned"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1873
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method showPage(Ljava/lang/String;)V
    .locals 7

    .line 242
    const-string v0, "setup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "home"

    if-nez v1, :cond_0

    move-object p1, v2

    .line 243
    :cond_0
    iput-object p1, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    .line 244
    iget-object v1, p0, Lcom/like/rear/Panel;->setupScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v5

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 245
    iget-object v1, p0, Lcom/like/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v5

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 246
    iget-object v1, p0, Lcom/like/rear/Panel;->settingsScroll:Landroid/widget/ScrollView;

    const-string v3, "settings"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v4

    goto :goto_2

    :cond_3
    move v3, v5

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 247
    iget-object v1, p0, Lcom/like/rear/Panel;->advancedScroll:Landroid/widget/ScrollView;

    const-string v3, "advanced"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    move v4, v5

    :goto_3
    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 248
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    goto :goto_4

    .line 249
    :cond_5
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    goto :goto_4

    .line 250
    :cond_6
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 251
    :cond_7
    :goto_4
    return-void
.end method

.method showPresetPicker()V
    .locals 10

    .line 1388
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1389
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1390
    iget-object v1, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v1}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1391
    const/16 v2, 0x12

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    const/16 v5, 0x10

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1392
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const v3, -0xe1e1df

    const/high16 v4, 0x40c00000    # 6.0f

    const v5, -0xf2f2f2

    invoke-virtual {v2, v5, v3, v4}, Lcom/like/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1393
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    const/high16 v3, 0x41b00000    # 22.0f

    const v4, -0x121217

    const-string v5, "\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v2, v5, v3, v4}, Lcom/like/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1394
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1395
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 1396
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v4}, Lcom/like/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1397
    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v6

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    invoke-virtual {v4, v3, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1398
    invoke-direct {p0, v4, v0}, Lcom/like/rear/Panel;->fillApps(Landroid/widget/LinearLayout;Landroid/app/Dialog;)V

    .line 1399
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1400
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x140

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1401
    iget-object v2, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-virtual {v2}, Lcom/like/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1411
    new-instance v4, Lcom/like/rear/Panel$$ExternalSyntheticLambda23;

    invoke-direct {v4, p0, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda23;-><init>(Lcom/like/rear/Panel;Landroid/app/Dialog;)V

    const-string v5, "\u5237\u65b0"

    invoke-virtual {p0, v2, v5, v4}, Lcom/like/rear/Panel;->rowButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 1412
    iget-object v4, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;

    invoke-direct {v5, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda24;-><init>(Landroid/app/Dialog;)V

    const-string v8, "\u5173\u95ed"

    const/4 v9, 0x0

    invoke-virtual {v4, v8, v3, v9, v5}, Lcom/like/rear/Ui;->button(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 1413
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-virtual {p0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1414
    const/4 v8, 0x6

    invoke-virtual {p0, v8}, Lcom/like/rear/Panel;->dp(I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1415
    invoke-virtual {p0, v4}, Lcom/like/rear/Panel;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 1416
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1417
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1418
    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1419
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1420
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1421
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1422
    if-eqz v1, :cond_0

    .line 1423
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1424
    invoke-virtual {p0}, Lcom/like/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1425
    const/16 v3, 0x20

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    sub-int/2addr v2, v3

    const/16 v3, 0x168

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->dp(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, v2, v7}, Landroid/view/Window;->setLayout(II)V

    .line 1426
    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    .line 1427
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 1429
    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 1430
    return-void
.end method

.method showReportPreset()V
    .locals 0

    .line 1679
    return-void
.end method

.method showSavePreset()V
    .locals 0

    .line 1650
    return-void
.end method

.method showUnlock()V
    .locals 2

    const-string v0, "\u5168\u90e8\u529f\u80fd\u6c38\u4e45\u514d\u8d39\uff0c\u65e0\u9700\u6fc0\u6d3b\u7801"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method slider(ILcom/like/rear/Panel$IntChange;)Landroid/widget/SeekBar;
    .locals 4

    .line 1939
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1940
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1941
    const p1, -0x121217

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 1942
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 1943
    iget-object p1, p0, Lcom/like/rear/Panel;->body:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2c

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1944
    new-instance p1, Lcom/like/rear/Panel$9;

    invoke-direct {p1, p0, p2}, Lcom/like/rear/Panel$9;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/Panel$IntChange;)V

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1949
    return-object v0
.end method

.method start()V
    .locals 5

    .line 2106
    iget-boolean v0, p0, Lcom/like/rear/Panel;->updateRequired:Z

    if-eqz v0, :cond_0

    return-void

    .line 2107
    :cond_0
    invoke-static {p0}, Lcom/like/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    .line 2108
    :cond_1
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    invoke-virtual {v0}, Lcom/like/rear/Screen;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    if-eqz v0, :cond_3

    .line 2109
    :cond_2
    iget-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    .line 2110
    iput-boolean v1, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    .line 2111
    iget-object v1, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda38;

    invoke-direct {v2, p0, v0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda38;-><init>(Lcom/like/rear/Panel;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2118
    return-void

    .line 2120
    :cond_3
    iget-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-nez v0, :cond_4

    return-void

    .line 2121
    :cond_4
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 2122
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 2123
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/Display;->isValid()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v0, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 2124
    :cond_5
    iget v0, v3, Landroid/graphics/Point;->y:I

    if-lez v0, :cond_8

    iget v0, v3, Landroid/graphics/Point;->x:I

    iget v4, v3, Landroid/graphics/Point;->y:I

    if-gt v0, v4, :cond_6

    goto :goto_1

    .line 2131
    :cond_6
    :try_start_0
    iput-boolean v1, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    .line 2132
    iput-boolean v2, p0, Lcom/like/rear/Panel;->running:Z

    .line 2133
    iput-boolean v2, p0, Lcom/like/rear/Panel;->staging:Z

    .line 2134
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v3, "\u6b63\u5728\u79fb\u52a8\u753b\u9762\u5230\u80cc\u5c4f"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2135
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 2136
    invoke-static {p0}, Lcom/like/rear/KeepAlive;->start(Landroid/content/Context;)V

    .line 2137
    iget-boolean v0, p0, Lcom/like/rear/Panel;->shown:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/like/rear/Panel;->quiet:Z

    if-nez v0, :cond_7

    move v1, v2

    .line 2138
    :cond_7
    iget-object v0, p0, Lcom/like/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, v1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda39;-><init>(Lcom/like/rear/Panel;Z)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2173
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    iget-object v1, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2174
    :goto_0
    return-void

    .line 2125
    :cond_8
    :goto_1
    iget v0, v3, Landroid/graphics/Point;->y:I

    if-gtz v0, :cond_9

    const-string v0, "\u672a\u68c0\u6d4b\u5230\u80cc\u5c4f"

    goto :goto_2

    :cond_9
    const-string v0, "\u80cc\u5c4f\u672a\u5904\u4e8e\u6a2a\u5c4f\u72b6\u6001"

    .line 2126
    :goto_2
    iget-object v2, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2127
    iget-boolean v2, p0, Lcom/like/rear/Panel;->shown:Z

    if-eqz v2, :cond_a

    iget-boolean v2, p0, Lcom/like/rear/Panel;->quiet:Z

    if-nez v2, :cond_a

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2128
    :cond_a
    return-void

    .line 2107
    :cond_b
    :goto_3
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u542f\u52a8 Shizuku \u5e76\u70b9\u6388\u6743"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method startFraming()V
    .locals 0

    .line 3433
    return-void
.end method

.method stop()V
    .locals 4

    .line 3061
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    .line 3062
    iget-boolean v1, p0, Lcom/like/rear/Panel;->picking:Z

    if-eqz v1, :cond_0

    iput-boolean v0, p0, Lcom/like/rear/Panel;->picking:Z

    .line 3063
    :cond_0
    iget-object v1, p0, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->endFraming()V

    .line 3064
    :cond_1
    iget-object v1, p0, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    invoke-virtual {v1}, Lcom/like/rear/WidgetWaker;->close()V

    .line 3065
    iget-object v1, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/like/rear/Panel;->rearWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    .line 3066
    :cond_2
    iget-object v1, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/like/rear/Panel;->widgetStatePoll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3067
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/like/rear/Panel;->staticWidget:Landroid/appwidget/AppWidgetHostView;

    .line 3068
    iput-object v1, p0, Lcom/like/rear/Panel;->staticWidgetParent:Landroid/widget/FrameLayout;

    .line 3069
    iput-object v1, p0, Lcom/like/rear/Panel;->rearWidgetCanvas:Landroid/widget/FrameLayout;

    .line 3070
    iput-object v1, p0, Lcom/like/rear/Panel;->rearWidgetView:Landroid/appwidget/AppWidgetHostView;

    .line 3071
    iput-object v1, p0, Lcom/like/rear/Panel;->staticView:Lcom/like/rear/StaticView;

    .line 3072
    iput-object v1, p0, Lcom/like/rear/Panel;->castClock:Lcom/like/rear/RearClock;

    .line 3073
    iput-boolean v0, p0, Lcom/like/rear/Panel;->running:Z

    .line 3074
    iput-object v1, p0, Lcom/like/rear/Panel;->pending:Landroid/view/Surface;

    .line 3075
    invoke-virtual {p0}, Lcom/like/rear/Panel;->release()V

    .line 3076
    iput-object v1, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    .line 3077
    iget-object v0, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    .line 3078
    iput-object v1, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    .line 3079
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/like/rear/Screen;->finishAndRemoveTask()V

    .line 3080
    :cond_3
    iput-object v1, p0, Lcom/like/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    .line 3081
    invoke-virtual {p0}, Lcom/like/rear/Panel;->renderPreview()V

    .line 3082
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u505c\u6b62"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3083
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 3085
    iget-object v0, p0, Lcom/like/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/like/rear/Panel$$ExternalSyntheticLambda121;

    invoke-direct {v1, p0}, Lcom/like/rear/Panel$$ExternalSyntheticLambda121;-><init>(Lcom/like/rear/Panel;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3086
    return-void
.end method

.method switchPreset(Lcom/like/rear/PresetStore$Preset;)V
    .locals 2

    .line 1569
    iget-object v0, p1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v1

    iget-object v1, v1, Lcom/like/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1570
    :cond_0
    new-instance v0, Lcom/like/rear/Panel$$ExternalSyntheticLambda108;

    invoke-direct {v0, p0, p1}, Lcom/like/rear/Panel$$ExternalSyntheticLambda108;-><init>(Lcom/like/rear/Panel;Lcom/like/rear/PresetStore$Preset;)V

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->keepChanges(Ljava/lang/Runnable;)V

    .line 1571
    return-void
.end method

.method touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 17

    .line 2962
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    const/4 v7, 0x1

    if-eqz v2, :cond_f

    iget-object v2, v1, Lcom/like/rear/Panel;->framer:Lcom/like/rear/FramePicker;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-ne v0, v2, :cond_0

    goto/16 :goto_0

    .line 2963
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 2964
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 2965
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 2966
    iget-object v8, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-ne v0, v8, :cond_4

    .line 2967
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-direct {v1, v5, v6}, Lcom/like/rear/Panel;->castBounds(II)[F

    move-result-object v5

    .line 2968
    aget v6, v5, v10

    .line 2969
    aget v8, v5, v9

    .line 2970
    const/16 v12, 0x9

    if-nez v2, :cond_2

    const/4 v13, 0x4

    aget v13, v5, v13

    aget v14, v5, v11

    .line 2971
    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    cmpg-float v13, v3, v13

    if-ltz v13, :cond_1

    const/4 v13, 0x6

    aget v13, v5, v13

    aget v14, v5, v11

    add-float/2addr v14, v6

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    cmpl-float v13, v3, v13

    if-gez v13, :cond_1

    const/4 v13, 0x5

    aget v13, v5, v13

    aget v14, v5, v7

    .line 2972
    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    cmpg-float v13, v4, v13

    if-ltz v13, :cond_1

    const/4 v13, 0x7

    aget v13, v5, v13

    aget v14, v5, v7

    const/high16 v15, 0x3f800000    # 1.0f

    aget v16, v5, v12

    sub-float v15, v15, v16

    mul-float/2addr v15, v8

    add-float/2addr v14, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    cmpl-float v13, v4, v13

    if-ltz v13, :cond_2

    :cond_1
    return v7

    .line 2973
    :cond_2
    aget v13, v5, v11

    sub-float/2addr v3, v13

    .line 2974
    aget v13, v5, v7

    sub-float/2addr v4, v13

    .line 2975
    const/16 v13, 0x8

    aget v13, v5, v13

    mul-float/2addr v13, v8

    cmpl-float v13, v4, v13

    if-ltz v13, :cond_3

    aget v5, v5, v12

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    :cond_3
    move v5, v6

    move v6, v8

    .line 2977
    :cond_4
    iget-object v8, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-ne v0, v8, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/like/rear/Panel;->castLocks()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 2978
    if-nez v2, :cond_5

    iget-object v8, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v8, :cond_5

    iget-object v8, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v8}, Lcom/like/rear/CastSaver;->touched()Z

    .line 2979
    :cond_5
    iget-object v8, v1, Lcom/like/rear/Panel;->touchLock:Lcom/like/rear/TouchLock;

    move-object/from16 v12, p2

    invoke-virtual {v8, v0, v12}, Lcom/like/rear/TouchLock;->allows(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v8

    if-nez v8, :cond_7

    iput-boolean v11, v1, Lcom/like/rear/Panel;->tracking:Z

    return v7

    .line 2977
    :cond_6
    move-object/from16 v12, p2

    .line 2981
    :cond_7
    iget-object v8, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-ne v0, v8, :cond_9

    iget-object v8, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    if-eqz v8, :cond_9

    .line 2983
    if-nez v2, :cond_8

    iget-object v8, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v8}, Lcom/like/rear/CastSaver;->touched()Z

    move-result v8

    if-nez v8, :cond_8

    iput-boolean v11, v1, Lcom/like/rear/Panel;->tracking:Z

    return v7

    .line 2984
    :cond_8
    if-ne v2, v7, :cond_9

    iget-object v8, v1, Lcom/like/rear/Panel;->saver:Lcom/like/rear/CastSaver;

    invoke-virtual {v8}, Lcom/like/rear/CastSaver;->active()V

    .line 2986
    :cond_9
    if-nez v2, :cond_a

    .line 2987
    iput-boolean v7, v1, Lcom/like/rear/Panel;->tracking:Z

    .line 2988
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iput v8, v1, Lcom/like/rear/Panel;->touchStartX:F

    .line 2989
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    iput v8, v1, Lcom/like/rear/Panel;->touchStartY:F

    .line 2991
    :cond_a
    iget-object v8, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-ne v0, v8, :cond_b

    iget-boolean v0, v1, Lcom/like/rear/Panel;->tracking:Z

    if-eqz v0, :cond_b

    if-ne v2, v7, :cond_b

    .line 2992
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v8, v1, Lcom/like/rear/Panel;->touchStartX:F

    sub-float/2addr v0, v8

    float-to-double v13, v0

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v8, v1, Lcom/like/rear/Panel;->touchStartY:F

    sub-float/2addr v0, v8

    float-to-double v11, v0

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    const-wide/high16 v13, 0x4038000000000000L    # 24.0

    cmpg-double v0, v11, v13

    if-gez v0, :cond_b

    .line 2993
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v11

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v13

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x190

    cmp-long v0, v11, v13

    if-gez v0, :cond_b

    .line 2994
    iget-object v0, v1, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    invoke-virtual {v0}, Lcom/like/rear/CastGpuView;->holdForPageChange()V

    .line 2996
    :cond_b
    iget-boolean v0, v1, Lcom/like/rear/Panel;->tracking:Z

    if-nez v0, :cond_c

    return v7

    .line 2997
    :cond_c
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-le v0, v7, :cond_d

    move v2, v9

    .line 2998
    :cond_d
    if-eqz v2, :cond_e

    if-eq v2, v10, :cond_e

    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/like/rear/Panel;->tracking:Z

    .line 2999
    :cond_e
    nop

    .line 3000
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    .line 3001
    const/high16 v0, 0x44180000    # 608.0f

    mul-float/2addr v3, v0

    div-float/2addr v3, v5

    const v0, 0x4417c000    # 607.0f

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 3002
    const v0, 0x44a58000    # 1324.0f

    mul-float/2addr v4, v0

    div-float/2addr v4, v6

    const v0, 0x44a56000    # 1323.0f

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 3003
    iget-object v10, v1, Lcom/like/rear/Panel;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/like/rear/Panel$$ExternalSyntheticLambda7;

    move-object v0, v11

    move-object/from16 v1, p0

    move-wide v3, v8

    invoke-direct/range {v0 .. v6}, Lcom/like/rear/Panel$$ExternalSyntheticLambda7;-><init>(Lcom/like/rear/Panel;IJFF)V

    invoke-interface {v10, v11}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3016
    return v7

    .line 2962
    :cond_f
    :goto_0
    return v7
.end method

.method updateGpuGeometry()V
    .locals 3

    .line 2100
    iget-object v0, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    if-nez v0, :cond_0

    return-void

    .line 2101
    :cond_0
    iget-object v0, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    invoke-virtual {v0}, Lcom/like/rear/CastGpuView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    invoke-virtual {v1}, Lcom/like/rear/CastGpuView;->getHeight()I

    move-result v1

    .line 2102
    if-lez v0, :cond_2

    if-gtz v1, :cond_1

    goto :goto_0

    .line 2103
    :cond_1
    iget-object v2, p0, Lcom/like/rear/Panel;->video:Lcom/like/rear/CastGpuView;

    invoke-direct {p0, v0, v1}, Lcom/like/rear/Panel;->castBounds(II)[F

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/like/rear/CastGpuView;->geometry([F)V

    .line 2104
    return-void

    .line 2102
    :cond_2
    :goto_0
    return-void
.end method

.method updateHome()V
    .locals 12

    .line 1246
    invoke-direct {p0}, Lcom/like/rear/Panel;->givePermissions()V

    .line 1247
    iget-object v0, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/like/rear/Panel;->homePresetName:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_c

    .line 1248
    :cond_0
    const-string v0, "setup"

    iget-object v1, p0, Lcom/like/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/like/rear/Panel;->buildSetup()V

    return-void

    .line 1249
    :cond_1
    invoke-virtual {p0}, Lcom/like/rear/Panel;->activePreset()Lcom/like/rear/PresetStore$Preset;

    move-result-object v0

    .line 1250
    iget-object v1, p0, Lcom/like/rear/Panel;->homePresetName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1251
    iget-object v1, p0, Lcom/like/rear/Panel;->homePresetDetail:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1252
    invoke-direct {p0}, Lcom/like/rear/Panel;->showCar()V

    .line 1253
    invoke-static {}, Lcom/like/rear/Shizuku;->granted()Z

    move-result v1

    .line 1255
    nop

    .line 1256
    iget-boolean v3, p0, Lcom/like/rear/Panel;->updateRequired:Z

    const-string v4, "\u672a\u6295\u5c4f"

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    .line 1257
    const-string v3, "\u9700\u8981\u66f4\u65b0\u5e94\u7528"

    const-string v6, "\u8bf7\u5148\u66f4\u65b0"

    const-string v7, "\u5f53\u524d\u7248\u672c\u9700\u8981\u66f4\u65b0\u540e\u624d\u80fd\u7ee7\u7eed\u6295\u5c4f"

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    goto/16 :goto_3

    .line 1258
    :cond_2
    iget-boolean v3, p0, Lcom/like/rear/Panel;->staging:Z

    const-string v7, ""

    if-eqz v3, :cond_3

    .line 1259
    const-string v3, "\u6b63\u5728\u542f\u52a8\u6295\u5c4f\u2026"

    const-string v6, "\u6b63\u5728\u542f\u52a8\u2026"

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    goto/16 :goto_3

    .line 1260
    :cond_3
    const/4 v3, 0x1

    if-nez v1, :cond_6

    .line 1261
    invoke-static {p0}, Lcom/like/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v6

    .line 1262
    if-nez v6, :cond_4

    const-string v6, "\u672a\u5b89\u88c5 Shizuku"

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/like/rear/Shizuku;->alive()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "Shizuku \u672a\u6388\u6743"

    goto :goto_0

    :cond_5
    const-string v6, "Shizuku \u672a\u8fd0\u884c"

    .line 1263
    :goto_0
    nop

    .line 1264
    const-string v7, "\u6388\u6743 Shizuku"

    const-string v8, "\u9996\u6b21\u6388\u6743\u540e\u4f1a\u81ea\u52a8\u6295\u5c4f"

    move-object v10, v6

    move v6, v3

    move-object v3, v10

    goto/16 :goto_3

    :cond_6
    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v6, :cond_7

    iget-boolean v6, p0, Lcom/like/rear/Panel;->rearHomeRequested:Z

    if-eqz v6, :cond_7

    .line 1265
    const-string v6, "\u5df2\u8fd4\u56de\u7cfb\u7edf\u80cc\u5c4f"

    const-string v7, "\u56de\u5230\u6295\u5c4f"

    const-string v8, "\u91cd\u65b0\u4eae\u5c4f\u6216\u89e3\u9501\u65f6\u4e5f\u4f1a\u81ea\u52a8\u56de\u6765"

    move-object v10, v6

    move v6, v3

    move-object v3, v10

    goto :goto_3

    .line 1266
    :cond_7
    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    const-string v8, "\u91cd\u65b0\u6295\u5c4f"

    if-eqz v6, :cond_8

    iget-object v6, p0, Lcom/like/rear/Panel;->rear:Lcom/like/rear/Screen;

    if-nez v6, :cond_8

    .line 1267
    const-string v6, "\u6b63\u5728\u51c6\u5907\u6295\u5c4f"

    move-object v10, v6

    move v6, v3

    move-object v3, v10

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto :goto_3

    .line 1268
    :cond_8
    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v6, :cond_c

    .line 1269
    iget-boolean v6, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v6, :cond_9

    const-string v6, "\u5c0f\u7ec4\u4ef6\u663e\u793a\u4e2d"

    goto :goto_1

    :cond_9
    const-string v6, "\u6295\u5c4f\u4e2d"

    .line 1270
    :goto_1
    iget-boolean v9, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v9, :cond_a

    const-string v8, "\u5207\u56de\u8f66\u63a7"

    .line 1272
    :cond_a
    iget-boolean v9, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v9, :cond_b

    goto :goto_2

    :cond_b
    const-string v7, "\u70b9\u80cc\u5c4f\u53f3\u4e0a\u89d2\u7684\u65f6\u95f4\uff0c\u8fd4\u56de\u7cfb\u7edf\u80cc\u5c4f"

    :goto_2
    move-object v10, v6

    move v6, v3

    move-object v3, v10

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto :goto_3

    .line 1274
    :cond_c
    const-string v6, "\u5f00\u59cb\u6295\u5c4f"

    move-object v8, v7

    move-object v7, v6

    move v6, v3

    move-object v3, v4

    .line 1276
    :goto_3
    iget-object v9, p0, Lcom/like/rear/Panel;->homeState:Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1277
    iget-object v3, p0, Lcom/like/rear/Panel;->homeDetail:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1278
    iget-object v3, p0, Lcom/like/rear/Panel;->homeDetail:Landroid/widget/TextView;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_d

    move v8, v2

    goto :goto_4

    :cond_d
    move v8, v5

    :goto_4
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1279
    iget-object v3, p0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1280
    iget-object v3, p0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1281
    iget-object v3, p0, Lcom/like/rear/Panel;->ui:Lcom/like/rear/Ui;

    iget-object v7, p0, Lcom/like/rear/Panel;->actionButton:Landroid/widget/TextView;

    invoke-virtual {v3, v7, v6}, Lcom/like/rear/Ui;->enable(Landroid/view/View;Z)V

    .line 1282
    iget-object v3, p0, Lcom/like/rear/Panel;->stopButton:Landroid/widget/TextView;

    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    if-eqz v6, :cond_e

    move v2, v5

    :cond_e
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1283
    const-string v2, "com.lynkco.customer"

    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1284
    iget-object v2, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    if-eqz v2, :cond_10

    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v3, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1285
    iget-object v2, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1286
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/like/rear/Panel;->shortcutLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1287
    iget-object v3, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    const-string v5, "\u6dfb\u52a0\u5230\u684c\u9762"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1288
    iget-object v3, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/like/rear/Panel;->shortcutButton:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1289
    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v5, p0, Lcom/like/rear/Panel;->shortcutPackage:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 1291
    :try_start_0
    const-class v3, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v3}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ShortcutManager;

    .line 1292
    iget-object v5, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v5}, Lcom/like/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v5

    if-nez v5, :cond_f

    invoke-virtual {v3}, Landroid/content/pm/ShortcutManager;->removeAllDynamicShortcuts()V

    goto :goto_5

    .line 1293
    :cond_f
    iget-object v5, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v5, v2}, Lcom/like/rear/Panel;->appShortcut(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ShortcutInfo;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z

    .line 1294
    :goto_5
    iget-object v2, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iput-object v2, p0, Lcom/like/rear/Panel;->shortcutPackage:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1295
    goto :goto_6

    :catch_0
    move-exception v2

    const-string v3, "DriveDeck"

    const-string v5, "shortcut"

    invoke-static {v3, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1298
    :cond_10
    :goto_6
    iget-object v2, p0, Lcom/like/rear/Panel;->diagText:Landroid/widget/TextView;

    if-eqz v2, :cond_18

    .line 1299
    iget-object v2, p0, Lcom/like/rear/Panel;->diagText:Landroid/widget/TextView;

    if-eqz v1, :cond_11

    const-string v1, "\u5df2\u6388\u6743"

    goto :goto_7

    :cond_11
    invoke-static {p0}, Lcom/like/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "\u672a\u6388\u6743 / \u672a\u8fd0\u884c"

    goto :goto_7

    :cond_12
    const-string v1, "\u672a\u5b89\u88c5"

    :goto_7
    iget-object v3, v0, Lcom/like/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/like/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    .line 1301
    iget-object v5, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    if-eqz v5, :cond_14

    iget-object v5, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v5, v5, Lcom/like/rear/ShellDisplay;->id:I

    invoke-virtual {p0}, Lcom/like/rear/Panel;->validSession()Z

    move-result v6

    if-eqz v6, :cond_13

    const-string v6, " \u00b7 \u6b63\u5e38"

    goto :goto_8

    :cond_13
    const-string v6, " \u00b7 \u5f85\u786e\u8ba4"

    :goto_8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " (608\u00d71324 \u00b7 259 dpi)"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_9

    :cond_14
    const-string v5, "\u2014"

    .line 1302
    :goto_9
    iget-boolean v6, p0, Lcom/like/rear/Panel;->running:Z

    const-string v7, "\u8f66\u63a7\u5361\u7247"

    const-string v8, "3D"

    if-eqz v6, :cond_16

    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v4

    if-eqz v4, :cond_15

    move-object v4, v7

    goto :goto_a

    :cond_15
    move-object v4, v8

    .line 1303
    :cond_16
    :goto_a
    invoke-virtual {p0}, Lcom/like/rear/Panel;->isStatic()Z

    move-result v6

    if-eqz v6, :cond_17

    goto :goto_b

    :cond_17
    move-object v7, v8

    :goto_b
    iget-object v6, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 1304
    const-string v8, "lastDisplay"

    const/4 v9, -0x1

    invoke-interface {v6, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Shizuku\uff1a"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\n\u5f53\u524d\u9884\u8bbe\uff1a"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u865a\u62df\u5c4f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u6295\u5c4f\u72b6\u6001\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u663e\u793a\u6a21\u5f0f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u4e0a\u6b21\u865a\u62df\u5c4f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1299
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1306
    :cond_18
    return-void

    .line 1247
    :cond_19
    :goto_c
    return-void
.end method

.method userStop()V
    .locals 2

    .line 924
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/like/rear/KeepAlive;->wanted(Landroid/content/Context;Z)V

    .line 925
    invoke-virtual {p0}, Lcom/like/rear/Panel;->stop()V

    .line 926
    iget-object v0, p0, Lcom/like/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u505c\u6b62\u6295\u5c4f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 927
    invoke-virtual {p0}, Lcom/like/rear/Panel;->updateHome()V

    .line 928
    return-void
.end method

.method validSession()Z
    .locals 6

    .line 2757
    iget-object v0, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2758
    :cond_0
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Lcom/like/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iget-object v2, p0, Lcom/like/rear/Panel;->virtual:Lcom/like/rear/ShellDisplay;

    iget v2, v2, Lcom/like/rear/ShellDisplay;->id:I

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 2759
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/Display;->isValid()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    iget-object v3, p0, Lcom/like/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "activeDisplay"

    const/4 v5, -0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v2, v3, :cond_3

    .line 2760
    invoke-virtual {v0}, Landroid/view/Display;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LynkPortrait"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 2761
    :cond_1
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 2762
    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 2763
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2764
    invoke-virtual {v0, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2765
    iget v0, v2, Landroid/graphics/Point;->x:I

    const/16 v4, 0x260

    if-ne v0, v4, :cond_2

    iget v0, v2, Landroid/graphics/Point;->y:I

    const/16 v2, 0x52c

    if-ne v0, v2, :cond_2

    iget v0, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v2, 0x103

    if-ne v0, v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 2760
    :cond_3
    :goto_0
    return v1
.end method

.method wakeForWidget()V
    .locals 3

    .line 2622
    invoke-virtual {p0}, Lcom/like/rear/Panel;->widgetNeedsApp()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/like/rear/Panel;->waker:Lcom/like/rear/WidgetWaker;

    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/like/rear/Panel$$ExternalSyntheticLambda52;

    invoke-direct {v2}, Lcom/like/rear/Panel$$ExternalSyntheticLambda52;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/WidgetWaker;->wake(Ljava/lang/String;Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method widgetHasPicture()Z
    .locals 1

    .line 154
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/CarWidgetPhoto;->rule(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method widgetNeedsApp()Z
    .locals 1

    .line 2623
    invoke-virtual {p0}, Lcom/like/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/like/rear/WidgetWaker;->needs(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method zoomTo(F)V
    .locals 4

    .line 1167
    const v0, 0x3e19999a    # 0.15f

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v0, v1}, Lcom/like/rear/Panel;->clampFloat(FFF)F

    move-result p1

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    .line 1168
    iget-boolean v0, p0, Lcom/like/rear/Panel;->widgetMode:Z

    if-eqz v0, :cond_0

    .line 1169
    iput p1, p0, Lcom/like/rear/Panel;->widgetZoom:F

    .line 1170
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/like/rear/Panel;->applyWidgetPlacement(Z)V

    .line 1171
    return-void

    .line 1173
    :cond_0
    iget v0, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v0, v0

    div-float/2addr v0, v1

    iget v2, p0, Lcom/like/rear/Panel;->top:F

    iget v3, p0, Lcom/like/rear/Panel;->height:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    div-float/2addr v2, v1

    add-float/2addr v0, v2

    iput v0, p0, Lcom/like/rear/Panel;->top:F

    .line 1174
    iput p1, p0, Lcom/like/rear/Panel;->scale:F

    .line 1175
    iget p1, p0, Lcom/like/rear/Panel;->width:I

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/like/rear/Panel;->fw()F

    move-result v0

    iget v1, p0, Lcom/like/rear/Panel;->scale:F

    mul-float/2addr v0, v1

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/like/rear/Panel;->left:F

    .line 1176
    invoke-virtual {p0}, Lcom/like/rear/Panel;->apply()V

    .line 1177
    return-void
.end method
