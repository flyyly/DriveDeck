.class final Lcom/drivedeck/rear/GestureEdgeLayer;
.super Ljava/lang/Object;
.source "GestureEdgeLayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;,
        Lcom/drivedeck/rear/GestureEdgeLayer$ShellLayer;
    }
.end annotation


# static fields
.field private static final AXIS_SLOP:F = 14.0f

.field private static final CALLBACK_DESCRIPTOR:Ljava/lang/String; = "com.drivedeck.rear.IGestureCallback"

.field private static final CALLBACK_EVENT:I = 0x1

.field private static final CALLBACK_TOUCH:I = 0x2

.field private static final CHANNEL_NAME:Ljava/lang/String; = "DriveDeckRear gesture channel"

.field private static final CONNECTION_DESCRIPTOR:Ljava/lang/String; = "moe.shizuku.server.IShizukuServiceConnection"

.field private static final HOME_START:F = 48.0f

.field private static final HOST_FLAGS:I = 0x118

.field private static final INPUT_FLAGS:I = 0x28

.field private static final SERVICE_DESCRIPTOR:Ljava/lang/String; = "moe.shizuku.server.IShizukuService"

.field private static final TAG:Ljava/lang/String; = "LynkGesture"

.field private static final TOP_LAYER:I = 0x7fffff50

.field private static final TOP_NAME:Ljava/lang/String; = "DriveDeckRear top gesture"

.field private static final TRANSACTION_ADD_USER_SERVICE:I = 0xc

.field private static final TRANSACTION_REMOVE_USER_SERVICE:I = 0xd

.field private static final WINDOW_TYPE_OVERLAY:I = 0x7f6

.field private static swept:Z


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private backend:Landroid/os/IBinder;

.field private final callback:Landroid/os/Binder;

.field private volatile closed:Z

.field private final connection:Landroid/os/Binder;

.field private final displayId:I

.field private final height:I

.field private hostContext:Landroid/content/Context;

.field private hostView:Landroid/view/View;

.field private hostWindowManager:Landroid/view/WindowManager;

.field private final mainHandler:Landroid/os/Handler;

.field private final onBack:Ljava/lang/Runnable;

.field private final onHome:Ljava/lang/Runnable;

.field private final onTouch:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;"
        }
    .end annotation
.end field

.field private startThread:Ljava/lang/Thread;

.field private final width:I


# direct methods
.method public static synthetic $r8$lambda$eL4AGukXI-XVeBj_NCykNrr4GsE(Lcom/drivedeck/rear/GestureEdgeLayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->startBackend()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleCallback(Lcom/drivedeck/rear/GestureEdgeLayer;ILandroid/os/Parcel;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/drivedeck/rear/GestureEdgeLayer;->handleCallback(ILandroid/os/Parcel;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleConnection(Lcom/drivedeck/rear/GestureEdgeLayer;ILandroid/os/Parcel;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/drivedeck/rear/GestureEdgeLayer;->handleConnection(ILandroid/os/Parcel;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smapply(Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;)V
    .locals 0

    invoke-static {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->apply(Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdisplayLayerStack(I)I
    .locals 0

    invoke-static {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->displayLayerStack(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/drivedeck/rear/GestureEdgeLayer;->getField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/drivedeck/rear/GestureEdgeLayer;->invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/GestureEdgeLayer;->invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/drivedeck/rear/GestureEdgeLayer;->setField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "III",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;)V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    .line 73
    new-instance v0, Lcom/drivedeck/rear/GestureEdgeLayer$1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/GestureEdgeLayer$1;-><init>(Lcom/drivedeck/rear/GestureEdgeLayer;)V

    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    .line 80
    new-instance v0, Lcom/drivedeck/rear/GestureEdgeLayer$2;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/GestureEdgeLayer$2;-><init>(Lcom/drivedeck/rear/GestureEdgeLayer;)V

    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    .line 97
    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    .line 98
    iput p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->displayId:I

    .line 99
    iput p3, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->width:I

    .line 100
    iput p4, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->height:I

    .line 101
    iput-object p5, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onBack:Ljava/lang/Runnable;

    .line 102
    iput-object p6, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onHome:Ljava/lang/Runnable;

    .line 103
    iput-object p7, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onTouch:Ljava/util/function/Consumer;

    .line 104
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    const-string p2, "moe.shizuku.server.IShizukuServiceConnection"

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 105
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    const-string p2, "com.drivedeck.rear.IGestureCallback"

    invoke-virtual {p1, p3, p2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method private static apply(Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 773
    const-string v0, "close"

    const-string v1, "android.view.SurfaceControl$Transaction"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 774
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 776
    :try_start_0
    invoke-interface {p0, v3}, Lcom/drivedeck/rear/GestureEdgeLayer$TransactionAction;->run(Ljava/lang/Object;)V

    .line 777
    const-string p0, "apply"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 779
    :try_start_1
    new-array p0, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, p0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 780
    nop

    .line 781
    :goto_0
    return-void

    .line 779
    :catchall_1
    move-exception p0

    :try_start_2
    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 780
    :goto_1
    throw p0
.end method

.method private bindBackend(Landroid/os/IBinder;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 206
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 208
    :try_start_0
    const-string v2, "moe.shizuku.server.IShizukuService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 209
    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 210
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 211
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/drivedeck/rear/GestureEdgeLayer;->serviceArgs(Z)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 212
    const/16 v3, 0xc

    invoke-interface {p1, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 213
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 217
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 218
    nop

    .line 219
    return-void

    .line 216
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 217
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 218
    throw p1
.end method

.method private createInputHost(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 133
    const-string v0, "display"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 135
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 136
    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p1, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object p1

    .line 139
    const/16 v0, 0x7f6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    .line 140
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    .line 141
    new-instance p1, Landroid/view/View;

    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 142
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 144
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x118

    const/4 v6, -0x3

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/16 v4, 0x7f6

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 146
    const/16 v0, 0x33

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 147
    const/4 v0, 0x0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 148
    const-string v0, "DriveDeckRear input host"

    invoke-virtual {p1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 149
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    return-void

    .line 136
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u4e3b\u5c4f\u4e0d\u53ef\u7528"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static displayLayerStack(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 761
    const-string v0, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 762
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 763
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getDisplayInfo"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 764
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 765
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "layerStack"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static edgeThickness(I)I
    .locals 1

    .line 757
    int-to-float p0, p0

    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static getField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 794
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 795
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private handleCallback(ILandroid/os/Parcel;)Z
    .locals 3

    .line 329
    const v0, 0x5f4e5446

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 330
    :cond_0
    const-string v0, "com.drivedeck.rear.IGestureCallback"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 331
    const/4 v0, 0x2

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    .line 332
    sget-object p1, Landroid/view/MotionEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/MotionEvent;

    .line 333
    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/GestureEdgeLayer;Landroid/view/MotionEvent;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 340
    return v2

    .line 342
    :cond_1
    if-eq p1, v2, :cond_2

    return v1

    .line 343
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 344
    const-string p2, "back"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onBack:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 345
    :cond_3
    const-string p2, "home"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onHome:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 346
    :cond_4
    :goto_0
    return v2
.end method

.method private handleConnection(ILandroid/os/Parcel;)Z
    .locals 2

    .line 307
    const v0, 0x5f4e5446

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 308
    :cond_0
    const-string v0, "moe.shizuku.server.IShizukuServiceConnection"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 309
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 310
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 311
    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter p2

    .line 312
    :try_start_0
    iput-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 313
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 314
    monitor-exit p2

    .line 315
    return v0

    .line 314
    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 317
    :cond_1
    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    .line 318
    iget-object p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter p1

    .line 319
    const/4 p2, 0x0

    :try_start_1
    iput-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 320
    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 321
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 322
    iget-boolean p1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez p1, :cond_2

    const-string p1, "LynkGesture"

    const-string p2, "gesture backend disconnected"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    :cond_2
    return v0

    .line 321
    :catchall_1
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p2

    .line 325
    :cond_3
    return v1
.end method

.method private hostInputToken()Landroid/os/Parcelable;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 366
    const-class v0, Landroid/view/View;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getRootSurfaceControl"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 367
    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 368
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getInputTransferToken"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 369
    instance-of v1, v0, Landroid/os/Parcelable;

    if-eqz v1, :cond_1

    move-object v2, v0

    check-cast v2, Landroid/os/Parcelable;

    :cond_1
    return-object v2
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 785
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2, p3}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p4, p5}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 786
    return-void
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 790
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 791
    return-void
.end method

.method static prepareHiddenApi()V
    .locals 5

    .line 124
    :try_start_0
    const-string v0, "Landroid/view/"

    const-string v1, "Landroid/window/"

    const-string v2, "Landroid/os/"

    const-string v3, "Landroid/hardware/display/"

    const-string v4, "Landroid/app/"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lsposed/hiddenapibypass/HiddenApiBypass;->addHiddenApiExemptions([Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    goto :goto_0

    .line 127
    :catchall_0
    move-exception v0

    .line 128
    const-string v1, "LynkGesture"

    const-string v2, "hiddenapi bypass"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 130
    :goto_0
    return-void
.end method

.method static recognize(IFFFF)Ljava/lang/String;
    .locals 1

    .line 750
    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    neg-float p0, p2

    const p2, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, p2

    const/high16 p2, 0x42700000    # 60.0f

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    cmpl-float p0, p0, p2

    if-lez p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3ecccccd    # 0.4f

    mul-float/2addr p3, p1

    cmpg-float p0, p0, p3

    if-gez p0, :cond_0

    .line 751
    const-string p0, "home"

    return-object p0

    .line 753
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private serviceArgs(Z)Landroid/os/Bundle;
    .locals 4

    .line 188
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 189
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    const-class v3, Lcom/drivedeck/rear/GestureBackend;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "shizuku:user-service-arg-component"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 191
    const-string v1, "shizuku:user-service-arg-tag"

    const-string v2, "lynk_gesture"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    if-eqz p1, :cond_0

    .line 193
    const-string p1, "shizuku:user-service-remove"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 194
    return-object v0

    .line 196
    :cond_0
    const-string p1, "shizuku:user-service-arg-debuggable"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 197
    const-string p1, "shizuku:user-service-arg-version-code"

    const/16 v2, 0x63

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 198
    const-string p1, "shizuku:user-service-arg-daemon"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 199
    const-string p1, "shizuku:user-service-arg-use-32-bit-app-process"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 200
    const-string p1, "shizuku:user-service-arg-process-name"

    const-string v1, "gesture_bridge"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    return-object v0
.end method

.method private static setField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 800
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 801
    invoke-virtual {p0, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 802
    return-void
.end method

.method static start(Landroid/view/View;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)Lcom/drivedeck/rear/GestureEdgeLayer;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "III",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;)",
            "Lcom/drivedeck/rear/GestureEdgeLayer;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    if-eqz p1, :cond_1

    .line 111
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    new-instance v0, Lcom/drivedeck/rear/GestureEdgeLayer;

    .line 114
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    move-object v1, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/drivedeck/rear/GestureEdgeLayer;-><init>(Landroid/content/Context;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V

    .line 115
    iget-object p0, v0, Lcom/drivedeck/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->createInputHost(Landroid/content/Context;)V

    .line 116
    new-instance p0, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/GestureEdgeLayer;)V

    const-string p2, "lynk-gesture-start"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p0, v0, Lcom/drivedeck/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    .line 117
    iget-object p0, v0, Lcom/drivedeck/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 118
    iget-object p0, v0, Lcom/drivedeck/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 119
    return-object v0

    .line 111
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Shizuku \u672a\u6388\u6743"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 110
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u624b\u52bf\u5c42\u4e0d\u80fd\u6302\u5230\u4e3b\u5c4f"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private startBackend()V
    .locals 6

    .line 154
    const-string v0, "LynkGesture"

    :try_start_0
    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->waitForHost()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 155
    invoke-static {}, Lcom/drivedeck/rear/GestureEdgeLayer;->windowSession()Landroid/os/IBinder;

    move-result-object v1

    .line 156
    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->hostInputToken()Landroid/os/Parcelable;

    move-result-object v2

    .line 157
    if-eqz v2, :cond_1

    .line 160
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 161
    if-eqz v3, :cond_0

    .line 162
    iget-object v4, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/drivedeck/rear/GestureEdgeLayer;->sweep(Landroid/content/Context;)V

    .line 163
    invoke-direct {p0, v3}, Lcom/drivedeck/rear/GestureEdgeLayer;->bindBackend(Landroid/os/IBinder;)V

    .line 164
    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->waitForBackend()V

    .line 165
    invoke-direct {p0, v1, v2}, Lcom/drivedeck/rear/GestureEdgeLayer;->startLayer(Landroid/os/IBinder;Landroid/os/Parcelable;)V

    .line 166
    iget v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->displayId:I

    iget v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->width:I

    iget v3, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->height:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gesture backend ready display="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " size="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    goto :goto_0

    .line 161
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Shizuku \u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 158
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "\u8f93\u5165\u5bbf\u4e3b\u672a\u63d0\u4f9b InputTransferToken"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 154
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "\u8f93\u5165\u5bbf\u4e3b\u672a\u5b8c\u6210\u6302\u8f7d"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    :catchall_0
    move-exception v1

    .line 169
    iget-boolean v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_3

    const-string v2, "gesture bridge failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    :cond_3
    invoke-virtual {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->close()V

    .line 172
    :goto_0
    return-void
.end method

.method private startLayer(Landroid/os/IBinder;Landroid/os/Parcelable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 252
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 253
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 255
    :try_start_0
    const-string v2, "com.drivedeck.rear.IGestureBackend"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 256
    iget v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->displayId:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 257
    iget v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->width:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 258
    iget v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->height:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 259
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 260
    const/4 p1, 0x0

    invoke-virtual {v0, p2, p1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 261
    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 262
    iget-object p2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    const/4 v2, 0x1

    invoke-interface {p2, v2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 263
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 266
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 267
    nop

    .line 268
    return-void

    .line 265
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 266
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 267
    throw p1
.end method

.method private stopLayer()V
    .locals 5

    .line 290
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 291
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 292
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 293
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 295
    :try_start_0
    const-string v3, "com.drivedeck.rear.IGestureBackend"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 296
    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 297
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 302
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 303
    goto :goto_1

    .line 298
    :catchall_0
    move-exception v0

    .line 299
    :try_start_1
    const-string v3, "LynkGesture"

    const-string v4, "stop backend layer"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 304
    :goto_1
    return-void

    .line 301
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 302
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 303
    throw v0

    .line 291
    :cond_1
    :goto_2
    return-void
.end method

.method private static declared-synchronized sweep(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lcom/drivedeck/rear/GestureEdgeLayer;

    monitor-enter v0

    .line 178
    :try_start_0
    sget-boolean v1, Lcom/drivedeck/rear/GestureEdgeLayer;->swept:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 179
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/drivedeck/rear/GestureEdgeLayer;->swept:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    :try_start_2
    const-string v1, "pkill"

    const-string v2, "-f"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "^"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ":gesture_bridge"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->output([Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 184
    goto :goto_0

    .line 182
    :catch_0
    move-exception p0

    .line 183
    :try_start_3
    const-string v1, "LynkGesture"

    const-string v2, "sweep"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 185
    :goto_0
    monitor-exit v0

    return-void

    .line 177
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private unbindBackend()V
    .locals 5

    .line 222
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 223
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 224
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 225
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 227
    :try_start_0
    const-string v3, "moe.shizuku.server.IShizukuService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 228
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 229
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 230
    invoke-direct {p0, v3}, Lcom/drivedeck/rear/GestureEdgeLayer;->serviceArgs(Z)Landroid/os/Bundle;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 231
    const/16 v3, 0xd

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 232
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 233
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 234
    :catchall_0
    move-exception v0

    .line 235
    :try_start_1
    const-string v3, "LynkGesture"

    const-string v4, "unbind backend"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 237
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 238
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 239
    nop

    .line 240
    return-void

    .line 237
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 238
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 239
    throw v0

    .line 223
    :cond_1
    :goto_1
    return-void
.end method

.method private waitForBackend()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter v0

    .line 244
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x12c

    if-ge v1, v2, :cond_0

    :try_start_0
    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_0

    .line 245
    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    const-wide/16 v3, 0x32

    invoke-virtual {v2, v3, v4}, Ljava/lang/Object;->wait(J)V

    .line 244
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 247
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    .line 249
    return-void

    .line 248
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u624b\u52bf\u540e\u7aef\u672a\u542f\u52a8"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 247
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private waitForHost()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 350
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x64

    if-ge v1, v2, :cond_1

    iget-boolean v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_1

    .line 351
    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 352
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v0, 0x1

    return v0

    .line 353
    :cond_0
    const-wide/16 v2, 0x14

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 350
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 355
    :cond_1
    return v0
.end method

.method private static windowSession()Landroid/os/IBinder;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 359
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 360
    const-string v3, "getWindowSession"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 361
    instance-of v1, v0, Landroid/os/IInterface;

    if-eqz v1, :cond_0

    .line 362
    check-cast v0, Landroid/os/IInterface;

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0

    .line 361
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "IWindowSession \u4e0d\u53ef\u7528"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method close()V
    .locals 2

    .line 373
    iget-boolean v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 374
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    .line 375
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter v0

    .line 376
    :try_start_0
    iget-object v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 377
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 378
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 379
    :cond_1
    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->stopLayer()V

    .line 380
    invoke-direct {p0}, Lcom/drivedeck/rear/GestureEdgeLayer;->unbindBackend()V

    .line 381
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 382
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/GestureEdgeLayer$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/GestureEdgeLayer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 390
    return-void

    .line 377
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method cover(Z)V
    .locals 4

    .line 275
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 276
    iget-boolean v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez v1, :cond_2

    if-nez v0, :cond_0

    goto :goto_3

    .line 277
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 279
    :try_start_0
    const-string v2, "com.drivedeck.rear.IGestureBackend"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 280
    const/4 v2, 0x1

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 281
    const/4 p1, 0x3

    const/4 v3, 0x0

    invoke-interface {v0, p1, v1, v3, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 285
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 282
    :catch_0
    move-exception p1

    .line 283
    :try_start_1
    const-string v0, "LynkGesture"

    const-string v2, "cover"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 286
    nop

    .line 287
    return-void

    .line 285
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 286
    throw p1

    .line 276
    :cond_2
    :goto_3
    return-void
.end method

.method synthetic lambda$close$1$com-drivedeck-rear-GestureEdgeLayer()V
    .locals 2

    .line 383
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 384
    :try_start_0
    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 386
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 387
    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    .line 388
    iput-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    .line 389
    return-void
.end method

.method synthetic lambda$handleCallback$0$com-drivedeck-rear-GestureEdgeLayer(Landroid/view/MotionEvent;)V
    .locals 1

    .line 335
    :try_start_0
    iget-boolean v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/GestureEdgeLayer;->onTouch:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 338
    nop

    .line 339
    return-void

    .line 337
    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 338
    throw v0
.end method
