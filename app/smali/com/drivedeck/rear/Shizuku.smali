.class final Lcom/drivedeck/rear/Shizuku;
.super Ljava/lang/Object;
.source "Shizuku.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Shizuku$Listener;,
        Lcom/drivedeck/rear/Shizuku$Result;
    }
.end annotation


# static fields
.field private static final CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

.field private static final MAIN:Landroid/os/Handler;

.field static final MANAGER_PKG:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field private static final REQUEST_CODE:I = 0x1bbd

.field private static volatile binder:Landroid/os/IBinder;

.field private static volatile granted:Z

.field private static volatile keepAlive:Lmoe/shizuku/server/IRemoteProcess;

.field private static volatile keepAliveIn:Ljava/io/OutputStream;

.field private static volatile listener:Lcom/drivedeck/rear/Shizuku$Listener;

.field private static volatile service:Lmoe/shizuku/server/IShizukuService;


# direct methods
.method static bridge synthetic -$$Nest$sfgetgranted()Z
    .locals 1

    sget-boolean v0, Lcom/drivedeck/rear/Shizuku;->granted:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputgranted(Z)V
    .locals 0

    sput-boolean p0, Lcom/drivedeck/rear/Shizuku;->granted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smchanged()V
    .locals 0

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->changed()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/drivedeck/rear/Shizuku;->MAIN:Landroid/os/Handler;

    .line 40
    new-instance v0, Lcom/drivedeck/rear/Shizuku$1;

    invoke-direct {v0}, Lcom/drivedeck/rear/Shizuku$1;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alive()Z
    .locals 1

    .line 79
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->binder:Landroid/os/IBinder;

    .line 80
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static changed()V
    .locals 2

    .line 70
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 71
    return-void
.end method

.method static connect(Landroid/content/Context;)Z
    .locals 4

    .line 112
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->alive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 114
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://moe.shizuku.privileged.api.shizuku"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "getBinder"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 115
    if-eqz v0, :cond_1

    .line 116
    const-class v1, Lmoe/shizuku/api/BinderContainer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 117
    const-string v1, "moe.shizuku.privileged.api.intent.extra.BINDER"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lmoe/shizuku/api/BinderContainer;

    .line 118
    if-eqz v0, :cond_1

    iget-object v0, v0, Lmoe/shizuku/api/BinderContainer;->binder:Landroid/os/IBinder;

    invoke-static {p0, v0}, Lcom/drivedeck/rear/Shizuku;->onBinder(Landroid/content/Context;Landroid/os/IBinder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 120
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 121
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->alive()Z

    move-result p0

    return p0
.end method

.method static granted()Z
    .locals 1

    .line 84
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->alive()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 85
    :cond_0
    sget-boolean v0, Lcom/drivedeck/rear/Shizuku;->granted:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    .line 86
    :cond_1
    :try_start_0
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {v0}, Lmoe/shizuku/server/IShizukuService;->checkSelfPermission()Z

    move-result v0

    sput-boolean v0, Lcom/drivedeck/rear/Shizuku;->granted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 87
    :goto_0
    sget-boolean v0, Lcom/drivedeck/rear/Shizuku;->granted:Z

    return v0
.end method

.method static declared-synchronized guardCommand(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/drivedeck/rear/Shizuku;

    monitor-enter v0

    .line 212
    :try_start_0
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/OutputStream;->write([B)V

    sget-object p0, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 213
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 214
    monitor-exit v0

    return-void
.end method

.method static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;
    .locals 3

    .line 154
    nop

    .line 156
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p1}, Lcom/drivedeck/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0, v0, v0}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v0

    .line 157
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->getErrorStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 158
    new-instance p1, Lcom/drivedeck/rear/Shizuku$Result;

    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->waitFor()I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Lcom/drivedeck/rear/Shizuku$Result;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    if-eqz v0, :cond_0

    :try_start_1
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 158
    :cond_0
    :goto_0
    return-object p1

    .line 159
    :catchall_1
    move-exception p0

    .line 160
    :try_start_2
    new-instance p1, Lcom/drivedeck/rear/Shizuku$Result;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, -0x1

    invoke-direct {p1, v1, p0}, Lcom/drivedeck/rear/Shizuku$Result;-><init>(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 162
    if-eqz v0, :cond_1

    :try_start_3
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 160
    :cond_1
    :goto_1
    return-object p1

    .line 162
    :catchall_3
    move-exception p0

    if-eqz v0, :cond_2

    :try_start_4
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p1

    .line 163
    :cond_2
    :goto_2
    throw p0
.end method

.method private static varargs helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 229
    array-length v0, p1

    const/4 v1, 0x5

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 230
    const-string v2, "sh"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 231
    const/4 v2, 0x1

    const-string v4, "-c"

    aput-object v4, v0, v2

    .line 232
    const-class v2, Lcom/drivedeck/rear/RearHelper;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "export CLASSPATH=\"$1\"; shift; exec /system/bin/app_process /system/bin "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \"$@\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    .line 233
    const/4 v2, 0x3

    const-string v4, "_"

    aput-object v4, v0, v2

    .line 234
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/4 v2, 0x4

    aput-object p0, v0, v2

    .line 235
    array-length p0, p1

    invoke-static {p1, v3, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 236
    return-object v0
.end method

.method static varargs helperLine(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 177
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p4}, Lcom/drivedeck/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0, v0, v0}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v7

    .line 178
    new-instance v3, Ljava/io/BufferedReader;

    new-instance p0, Ljava/io/InputStreamReader;

    new-instance p4, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 179
    invoke-interface {v7}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    invoke-direct {p4, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 180
    new-instance p0, Ljava/util/concurrent/CountDownLatch;

    const/4 p4, 0x1

    invoke-direct {p0, p4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 181
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    .line 182
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda0;

    move-object v2, v9

    move-object v4, v1

    move-object v5, p1

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda0;-><init>(Ljava/io/BufferedReader;[Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lmoe/shizuku/server/IRemoteProcess;)V

    const-string p1, "helper-out"

    invoke-direct {v8, v9, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v8, p4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 191
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 192
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, p2, p3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 193
    const/4 p0, 0x0

    aget-object p0, v1, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 194
    :catchall_0
    move-exception p0

    .line 195
    return-object v0
.end method

.method static varargs helperUntil(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Z
    .locals 0

    .line 171
    invoke-static {p0, p1, p2, p3, p4}, Lcom/drivedeck/rear/Shizuku;->helperLine(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static installed(Landroid/content/Context;)Z
    .locals 2

    .line 74
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 75
    :catch_0
    move-exception p0

    return v0
.end method

.method static declared-synchronized keepAliveRunning()Z
    .locals 3

    const-class v0, Lcom/drivedeck/rear/Shizuku;

    monitor-enter v0

    .line 217
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    invoke-interface {v2}, Lmoe/shizuku/server/IRemoteProcess;->alive()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v2

    goto :goto_0
.end method

.method static synthetic lambda$changed$0()V
    .locals 1

    .line 70
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->listener:Lcom/drivedeck/rear/Shizuku$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/drivedeck/rear/Shizuku$Listener;->onShizukuChanged()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$helperLine$2(Ljava/io/BufferedReader;[Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lmoe/shizuku/server/IRemoteProcess;)V
    .locals 3

    .line 184
    nop

    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 185
    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-nez v2, :cond_0

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    aput-object v0, p1, v1

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 186
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 187
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 188
    :try_start_1
    invoke-interface {p4}, Lmoe/shizuku/server/IRemoteProcess;->waitFor()I

    invoke-interface {p4}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 189
    :goto_1
    return-void
.end method

.method static synthetic lambda$onBinder$1()V
    .locals 2

    .line 95
    const/4 v0, 0x0

    sput-object v0, Lcom/drivedeck/rear/Shizuku;->binder:Landroid/os/IBinder;

    sput-object v0, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/drivedeck/rear/Shizuku;->granted:Z

    sput-object v0, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->changed()V

    return-void
.end method

.method static declared-synchronized onBinder(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 3

    const-class v0, Lcom/drivedeck/rear/Shizuku;

    monitor-enter v0

    .line 91
    if-eqz p1, :cond_1

    :try_start_0
    invoke-interface {p1}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 92
    :cond_0
    sput-object p1, Lcom/drivedeck/rear/Shizuku;->binder:Landroid/os/IBinder;

    .line 93
    invoke-static {p1}, Lmoe/shizuku/server/IShizukuService$Stub;->asInterface(Landroid/os/IBinder;)Lmoe/shizuku/server/IShizukuService;

    move-result-object v1

    sput-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 95
    :try_start_1
    new-instance v1, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/drivedeck/rear/Shizuku$$ExternalSyntheticLambda1;-><init>()V

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 96
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 98
    :try_start_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 99
    const-string v1, "shizuku:attach-api-version"

    const/16 v2, 0xd

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 100
    const-string v1, "shizuku:attach-package-name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    sget-object v2, Lcom/drivedeck/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    invoke-interface {v1, v2, p1}, Lmoe/shizuku/server/IShizukuService;->attachApplication(Lmoe/shizuku/server/IShizukuApplication;Landroid/os/Bundle;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 104
    goto :goto_1

    .line 102
    :catchall_1
    move-exception p1

    .line 103
    :try_start_3
    sget-object p1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    sget-object v1, Lcom/drivedeck/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lmoe/shizuku/server/IShizukuService;->attachApplicationV11(Lmoe/shizuku/server/IShizukuApplication;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 105
    :goto_1
    :try_start_4
    sget-object p1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {p1}, Lmoe/shizuku/server/IShizukuService;->checkSelfPermission()Z

    move-result p1

    sput-boolean p1, Lcom/drivedeck/rear/Shizuku;->granted:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    .line 106
    :goto_2
    :try_start_5
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->changed()V

    .line 107
    invoke-static {p0}, Lcom/drivedeck/rear/KeepAlive;->resume(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 108
    monitor-exit v0

    return-void

    .line 90
    :catchall_4
    move-exception p0

    monitor-exit v0

    throw p0

    .line 91
    :cond_1
    :goto_3
    monitor-exit v0

    return-void
.end method

.method static varargs output([Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    nop

    .line 143
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {v1, p0, v0, v0}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v0

    .line 144
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 148
    if-eqz v0, :cond_0

    :try_start_1
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 144
    :cond_0
    :goto_0
    return-object p0

    .line 145
    :catchall_1
    move-exception p0

    .line 146
    :try_start_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Shizuku \u547d\u4ee4\u5931\u8d25"

    invoke-direct {v1, v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 148
    :catchall_2
    move-exception p0

    if-eqz v0, :cond_1

    :try_start_3
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    .line 149
    :cond_1
    :goto_1
    throw p0
.end method

.method private static readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;
    .locals 5

    .line 240
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 241
    :cond_0
    :try_start_0
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v1, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 242
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 243
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 244
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 245
    :cond_1
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 246
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 245
    return-object p0

    .line 241
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 246
    :catchall_2
    move-exception p0

    .line 247
    return-object v0
.end method

.method static requestPermission(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 126
    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u672a\u5b89\u88c5 Shizuku"

    return-object p0

    .line 127
    :cond_0
    invoke-static {p0}, Lcom/drivedeck/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "Shizuku \u672a\u8fd0\u884c\uff0c\u8bf7\u5148\u5728 Shizuku \u4e2d\u542f\u52a8\u670d\u52a1"

    return-object p0

    .line 128
    :cond_1
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_2
    :try_start_0
    sget-object p0, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const/16 v0, 0x1bbd

    invoke-interface {p0, v0}, Lmoe/shizuku/server/IShizukuService;->requestPermission(I)V

    const-string p0, "\u5df2\u53d1\u8d77\u6388\u6743\uff0c\u8bf7\u5728\u5f39\u7a97\u4e2d\u9009\u62e9\u300c\u59cb\u7ec8\u5141\u8bb8\u300d"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 130
    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6388\u6743\u8bf7\u6c42\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static setListener(Lcom/drivedeck/rear/Shizuku$Listener;)V
    .locals 0

    .line 67
    sput-object p0, Lcom/drivedeck/rear/Shizuku;->listener:Lcom/drivedeck/rear/Shizuku$Listener;

    return-void
.end method

.method static shellBinder()Landroid/os/IBinder;
    .locals 1

    .line 60
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->binder:Landroid/os/IBinder;

    return-object v0
.end method

.method static varargs spawn(Landroid/content/Context;[Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p1}, Lcom/drivedeck/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized startKeepAlive(Landroid/content/Context;IZ)V
    .locals 4

    const-class v0, Lcom/drivedeck/rear/Shizuku;

    monitor-enter v0

    .line 202
    :try_start_0
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->stopKeepAlive()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 204
    :try_start_1
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const-string v2, "guard"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    const-string p2, "1"

    goto :goto_0

    :cond_0
    const-string p2, "0"

    :goto_0
    filled-new-array {v2, v3, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v1, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    .line 205
    sput-object p0, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    .line 206
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sput-object p1, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 207
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 208
    monitor-exit v0

    return-void

    .line 201
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized stopKeepAlive()V
    .locals 4

    const-class v0, Lcom/drivedeck/rear/Shizuku;

    monitor-enter v0

    .line 221
    :try_start_0
    sget-object v1, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    .line 222
    const/4 v2, 0x0

    sput-object v2, Lcom/drivedeck/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 223
    :try_start_1
    sget-object v3, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    if-eqz v3, :cond_0

    sget-object v3, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 224
    :cond_0
    :goto_0
    :try_start_2
    sput-object v2, Lcom/drivedeck/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 225
    if-eqz v1, :cond_1

    :try_start_3
    invoke-interface {v1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    .line 226
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 220
    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static touchPipe(Landroid/content/Context;I)Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    sget-object v0, Lcom/drivedeck/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const-string v1, "touch"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/drivedeck/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    .line 57
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    return-object p1
.end method
