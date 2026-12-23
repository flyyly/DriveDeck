.class final Lcom/drivedeck/rear/WidgetWaker;
.super Ljava/lang/Object;
.source "WidgetWaker.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "DriveDeckWaker"

.field private static final NEEDED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ZEEKR:Ljava/lang/String; = "com.zeekrlife.mobile"

.field private static final ZEEKR_CAR:Ljava/lang/String; = "am start --display %d -f 0x10000000 -a android.intent.action.VIEW -n com.zeekrlife.mobile/com.zeekrlife.main.SchemeFilterActivity -d \'zeekr://app.zeekrlife.com/main/MainActivity?moduleIndex=2&selectIndex=0\' 2>&1"


# instance fields
.field private busy:Z

.field private display:Lcom/drivedeck/rear/ShellDisplay;

.field private final main:Landroid/os/Handler;

.field private output:Landroid/media/ImageReader;

.field private final panel:Lcom/drivedeck/rear/Panel;

.field private pkg:Ljava/lang/String;

.field private final rest:Ljava/lang/Runnable;

.field private run:I

.field private final waiting:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-string v0, "com.zeekrlife.mobile"

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/WidgetWaker;->NEEDED:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    .line 43
    const-string v0, ""

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 93
    new-instance v0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/WidgetWaker;)V

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    .line 46
    iput-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->panel:Lcom/drivedeck/rear/Panel;

    return-void
.end method

.method static carPage(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4

    .line 27
    const-string v0, "com.zeekrlife.mobile"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ": "

    const-string v2, "DriveDeckWaker"

    if-eqz v0, :cond_0

    .line 28
    invoke-static {p1}, Lcom/drivedeck/rear/WidgetWaker;->waitUp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "am start --display %d -f 0x10000000 -a android.intent.action.VIEW -n com.zeekrlife.mobile/com.zeekrlife.main.SchemeFilterActivity -d \'zeekr://app.zeekrlife.com/main/MainActivity?moduleIndex=2&selectIndex=0\' 2>&1"

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "sleep 0.5; "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sh"

    const-string v3, "-c"

    filled-new-array {v0, v3, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p0

    .line 29
    iget p1, p0, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    iget-object p0, p0, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "car page on "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 30
    :cond_0
    const-string v0, "com.lynkco.customer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 31
    const-string v0, "carpage"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v3, p1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/drivedeck/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p0

    .line 32
    iget-object p0, p0, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "car tab of "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " on "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 30
    :cond_1
    :goto_0
    nop

    .line 34
    :goto_1
    return-void
.end method

.method private finish(Z)V
    .locals 3

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/WidgetWaker;->busy:Z

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 88
    iget-object v1, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 89
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 91
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4e20

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 92
    return-void
.end method

.method static synthetic lambda$open$5(Landroid/media/ImageReader;)V
    .locals 0

    .line 100
    :try_start_0
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 101
    :cond_0
    :goto_0
    return-void
.end method

.method static needs(Ljava/lang/String;)Z
    .locals 1
    const-string v0, "com.dssomobile.oneApp"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :original_widget_need
    const/4 v0, 0x1
    return v0
    :original_widget_need

    .line 36
    sget-object v0, Lcom/drivedeck/rear/WidgetWaker;->NEEDED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private open(Lcom/drivedeck/rear/ShellDisplay$Codes;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    if-eqz p1, :cond_1

    .line 97
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    return-void

    .line 98
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x3

    const/16 v2, 0x260

    const/16 v3, 0x52c

    invoke-static {v2, v3, v0, v1}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    .line 99
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    new-instance v1, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda5;-><init>()V

    iget-object v2, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 102
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v3

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v9

    const/16 v10, 0x1e

    const-string v5, "DriveDeckWaker"

    const/16 v6, 0x260

    const/16 v7, 0x52c

    const/16 v8, 0x103

    move-object v4, p1

    invoke-static/range {v3 .. v10}, Lcom/drivedeck/rear/ShellDisplay;->create(Landroid/os/IBinder;Lcom/drivedeck/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;I)Lcom/drivedeck/rear/ShellDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    .line 103
    return-void

    .line 96
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "codes"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private release()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 106
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    invoke-virtual {v0}, Lcom/drivedeck/rear/ShellDisplay;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 107
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 108
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    .line 109
    iput-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    .line 110
    return-void
.end method

.method private static script(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "input -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " keyevent KEYCODE_WAKEUP; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "o=$(am start --display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -f %s -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' 2>&1); case \"$o\" in *Error*|*Exception*) echo \"$o\"; exit 1;; esac; "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 139
    const-string v1, "start"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_1

    const-string p3, "0x18800000"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/drivedeck/rear/WidgetWaker;->waitUp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 140
    const-string v1, "com.zeekrlife.mobile"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "am start --display %d -f 0x10000000 -a android.intent.action.VIEW -n com.zeekrlife.mobile/com.zeekrlife.main.SchemeFilterActivity -d \'zeekr://app.zeekrlife.com/main/MainActivity?moduleIndex=2&selectIndex=0\' 2>&1"

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lcom/drivedeck/rear/WidgetWaker;->waitUp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sleep 0.5; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "; sleep 1; "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "sleep 1"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 139
    return-object p0

    .line 142
    :cond_1
    const-string v1, "move "

    invoke-virtual {p3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x5

    invoke-virtual {p3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cmd activity display move-stack "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "; "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 143
    :cond_2
    invoke-static {p0}, Lcom/drivedeck/rear/WidgetWaker;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "0x10800000"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 144
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/drivedeck/rear/WidgetWaker;->waitUp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "i=0; while [ $i -lt 6 ]; do "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " && { sleep 0.3; exit 0; }; i=$((i+1)); sleep 0.3; done; "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "sleep 0.5"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 142
    return-object p0
.end method

.method private sh(Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sh"

    const-string v2, "-c"

    filled-new-array {v1, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/drivedeck/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p1

    return-object p1
.end method

.method private static task(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumpsys activity activities | awk \'/^Display #/{d=$2} /\\* Hist /{h=index($0,\" u0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/\")?$0:\"\"} /app=ProcessRecord/&&h!=\"\"{if(match(h,/ t[0-9]+/)){print d,substr(h,RSTART+2,RLENGTH-2);exit}}\'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static up(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 128
    const-string v0, "."

    const-string v1, "\\."

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumpsys activity activities | grep \'topResumedActivity=.* u0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/\' | grep -qv Splash"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static waitUp(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 35
    invoke-static {p0}, Lcom/drivedeck/rear/WidgetWaker;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "i=0; until "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "; do i=$((i+1)); [ $i -ge 24 ] && exit 1; sleep 0.4; done; "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method close()V
    .locals 4

    .line 113
    iget v0, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/WidgetWaker;->busy:Z

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 116
    iget-object v2, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 117
    invoke-direct {p0}, Lcom/drivedeck/rear/WidgetWaker;->release()V

    .line 118
    const-string v2, ""

    iput-object v2, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 119
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/function/Consumer;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 120
    :cond_0
    return-void
.end method

.method synthetic lambda$new$4$com-drivedeck-rear-WidgetWaker()V
    .locals 2
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;
    const-string v1, "com.dssomobile.oneApp"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :original_waker_rest
    return-void
    :original_waker_rest

    .line 93
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$wake$0$com-drivedeck-rear-WidgetWaker(ILcom/drivedeck/rear/Shizuku$Result;)V
    .locals 1

    .line 80
    iget v0, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_1

    iget p1, p2, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/WidgetWaker;->finish(Z)V

    :cond_1
    return-void
.end method

.method synthetic lambda$wake$1$com-drivedeck-rear-WidgetWaker(Ljava/lang/String;Landroid/content/ComponentName;ILjava/lang/String;I)V
    .locals 5

    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 77
    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p3, p4}, Lcom/drivedeck/rear/WidgetWaker;->script(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/drivedeck/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p2

    .line 78
    iget v2, p2, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    .line 79
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    iget-object v0, p2, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, " "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " on "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " in "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ms "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 78
    const-string p3, "DriveDeckWaker"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iget-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p5, p2}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/WidgetWaker;ILcom/drivedeck/rear/Shizuku$Result;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    return-void
.end method

.method synthetic lambda$wake$2$com-drivedeck-rear-WidgetWaker(IZ[Ljava/lang/String;Lcom/drivedeck/rear/ShellDisplay$Codes;Ljava/lang/String;)V
    .locals 10

    .line 63
    iget v0, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    if-eq p1, v0, :cond_0

    return-void

    .line 64
    :cond_0
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/WidgetWaker;->finish(Z)V

    return-void

    .line 65
    :cond_1
    array-length p2, p3

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne p2, v1, :cond_2

    move p2, v0

    goto :goto_0

    :cond_2
    move p2, v2

    .line 67
    :goto_0
    if-nez p2, :cond_3

    invoke-direct {p0}, Lcom/drivedeck/rear/WidgetWaker;->release()V

    .line 68
    :cond_3
    :try_start_0
    invoke-direct {p0, p4}, Lcom/drivedeck/rear/WidgetWaker;->open(Lcom/drivedeck/rear/ShellDisplay$Codes;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    nop

    .line 70
    iget-object p4, p0, Lcom/drivedeck/rear/WidgetWaker;->display:Lcom/drivedeck/rear/ShellDisplay;

    iget v7, p4, Lcom/drivedeck/rear/ShellDisplay;->id:I

    .line 72
    iget-object p4, p0, Lcom/drivedeck/rear/WidgetWaker;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p4, p5}, Lcom/drivedeck/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v6

    .line 73
    if-nez v6, :cond_4

    invoke-direct {p0, v2}, Lcom/drivedeck/rear/WidgetWaker;->finish(Z)V

    return-void

    .line 74
    :cond_4
    if-nez p2, :cond_5

    const-string p2, "start"

    :goto_1
    move-object v8, p2

    goto :goto_2

    :cond_5
    aget-object p2, p3, v2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "resume"

    goto :goto_1

    :cond_6
    aget-object p2, p3, v0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "move "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 75
    :goto_2
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda4;

    move-object v3, p3

    move-object v4, p0

    move-object v5, p5

    move v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/WidgetWaker;Ljava/lang/String;Landroid/content/ComponentName;ILjava/lang/String;I)V

    const-string p1, "waker"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 82
    return-void

    .line 69
    :catch_0
    move-exception p1

    const-string p2, "DriveDeckWaker"

    const-string p3, "display"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0, v2}, Lcom/drivedeck/rear/WidgetWaker;->finish(Z)V

    return-void
.end method

.method synthetic lambda$wake$3$com-drivedeck-rear-WidgetWaker(Ljava/lang/String;I)V
    .locals 9

    .line 59
    invoke-static {p1}, Lcom/drivedeck/rear/WidgetWaker;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object v0

    iget v0, v0, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, v1

    .line 60
    :goto_0
    if-eqz v5, :cond_1

    new-array v0, v1, [Ljava/lang/String;

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/drivedeck/rear/WidgetWaker;->task(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object v0

    iget-object v0, v0, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v6, v0

    .line 61
    if-eqz v5, :cond_2

    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->displayCodes()Lcom/drivedeck/rear/ShellDisplay$Codes;

    move-result-object v0

    :goto_2
    move-object v7, v0

    .line 62
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda3;

    move-object v2, v1

    move-object v3, p0

    move v4, p2

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/WidgetWaker;IZ[Ljava/lang/String;Lcom/drivedeck/rear/ShellDisplay$Codes;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 83
    return-void
.end method

.method wake(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 50
    invoke-static {p1}, Lcom/drivedeck/rear/WidgetWaker;->needs(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 51
    :cond_0
    iget-boolean v0, p0, Lcom/drivedeck/rear/WidgetWaker;->busy:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/WidgetWaker;->close()V

    .line 52
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    iget-boolean p2, p0, Lcom/drivedeck/rear/WidgetWaker;->busy:Z

    if-eqz p2, :cond_2

    return-void

    .line 54
    :cond_2
    iput-boolean v1, p0, Lcom/drivedeck/rear/WidgetWaker;->busy:Z

    .line 55
    iget-object p2, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-direct {p0}, Lcom/drivedeck/rear/WidgetWaker;->release()V

    iput-object p1, p0, Lcom/drivedeck/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 56
    :cond_3
    iget p2, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/drivedeck/rear/WidgetWaker;->run:I

    .line 57
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 58
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/WidgetWaker;Ljava/lang/String;I)V

    const-string p1, "waker"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 84
    return-void
.end method
