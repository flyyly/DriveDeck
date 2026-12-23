.class final Lcom/drivedeck/rear/ShellDisplay;
.super Ljava/lang/Object;
.source "ShellDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/ShellDisplay$Codes;,
        Lcom/drivedeck/rear/ShellDisplay$Wrapper;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.IDisplayManager"

.field private static final FLAG_ALWAYS_UNLOCKED:I = 0x1000

.field private static final FLAG_DESTROY_CONTENT_ON_REMOVAL:I = 0x100

.field private static final FLAG_OWN_CONTENT_ONLY:I = 0x8

.field private static final FLAG_OWN_DISPLAY_GROUP:I = 0x800

.field private static final FLAG_OWN_FOCUS:I = 0x4000

.field private static final FLAG_PUBLIC:I = 0x1

.field private static final FLAG_STEAL_TOP_FOCUS_DISABLED:I = 0x10000

.field private static final FLAG_TRUSTED:I = 0x400


# instance fields
.field private final codes:Lcom/drivedeck/rear/ShellDisplay$Codes;

.field final id:I

.field private final manager:Landroid/os/IBinder;

.field private final token:Landroid/os/Binder;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lcom/drivedeck/rear/ShellDisplay$Codes;Landroid/os/Binder;I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/drivedeck/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iput-object p2, p0, Lcom/drivedeck/rear/ShellDisplay;->codes:Lcom/drivedeck/rear/ShellDisplay$Codes;

    iput-object p3, p0, Lcom/drivedeck/rear/ShellDisplay;->token:Landroid/os/Binder;

    iput p4, p0, Lcom/drivedeck/rear/ShellDisplay;->id:I

    .line 43
    return-void
.end method

.method static create(Landroid/os/IBinder;Lcom/drivedeck/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;I)Lcom/drivedeck/rear/ShellDisplay;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "display"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 47
    new-instance v1, Lcom/drivedeck/rear/ShellDisplay$Wrapper;

    invoke-direct {v1, p0, v0}, Lcom/drivedeck/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 48
    new-instance p0, Landroid/os/Binder;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 49
    nop

    .line 51
    new-instance v0, Landroid/hardware/display/VirtualDisplayConfig$Builder;

    invoke-direct {v0, p2, p3, p4, p5}, Landroid/hardware/display/VirtualDisplayConfig$Builder;-><init>(Ljava/lang/String;III)V

    .line 52
    const p2, 0x15d09

    invoke-virtual {v0, p2}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setFlags(I)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 53
    invoke-virtual {p2, p6}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setSurface(Landroid/view/Surface;)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 54
    if-lez p7, :cond_0

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x22

    if-lt p3, p4, :cond_0

    int-to-float p3, p7

    invoke-virtual {p2, p3}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setRequestedRefreshRate(F)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    .line 55
    :cond_0
    invoke-virtual {p2}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->build()Landroid/hardware/display/VirtualDisplayConfig;

    move-result-object p2

    .line 56
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p4

    .line 58
    :try_start_0
    const-string p5, "android.hardware.display.IDisplayManager"

    invoke-virtual {p3, p5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 59
    const/4 p5, 0x0

    invoke-virtual {p3, p2, p5}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 60
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 61
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 62
    const-string p2, "com.android.shell"

    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 63
    iget p2, p1, Lcom/drivedeck/rear/ShellDisplay$Codes;->create:I

    invoke-interface {v1, p2, p3, p4, p5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 64
    invoke-virtual {p4}, Landroid/os/Parcel;->readException()V

    .line 65
    invoke-virtual {p4}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 66
    if-ltz p2, :cond_1

    .line 67
    new-instance p5, Lcom/drivedeck/rear/ShellDisplay;

    invoke-direct {p5, v1, p1, p0, p2}, Lcom/drivedeck/rear/ShellDisplay;-><init>(Landroid/os/IBinder;Lcom/drivedeck/rear/ShellDisplay$Codes;Landroid/os/Binder;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    .line 67
    return-object p5

    .line 66
    :cond_1
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "\u865a\u62df\u5c4f\u521b\u5efa\u5931\u8d25 "

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method


# virtual methods
.method release()V
    .locals 6

    .line 84
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 86
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 87
    iget-object v2, p0, Lcom/drivedeck/rear/ShellDisplay;->token:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 88
    iget-object v2, p0, Lcom/drivedeck/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/drivedeck/rear/ShellDisplay;->codes:Lcom/drivedeck/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/drivedeck/rear/ShellDisplay$Codes;->release:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 89
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 90
    :catchall_0
    move-exception v2

    :try_start_1
    const-string v3, "LynkSurface"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "release "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 92
    :goto_1
    return-void

    .line 91
    :catchall_1
    move-exception v2

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method setSurface(Landroid/view/Surface;)V
    .locals 5

    .line 72
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 74
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 75
    iget-object v2, p0, Lcom/drivedeck/rear/ShellDisplay;->token:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 76
    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 77
    iget-object p1, p0, Lcom/drivedeck/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/drivedeck/rear/ShellDisplay;->codes:Lcom/drivedeck/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/drivedeck/rear/ShellDisplay$Codes;->surface:I

    invoke-interface {p1, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 78
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 79
    :catchall_0
    move-exception p1

    :try_start_1
    const-string v2, "LynkSurface"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSurface "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 81
    :goto_1
    return-void

    .line 80
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method
