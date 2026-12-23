.class final Lcom/drivedeck/rear/DebugLink;
.super Ljava/lang/Object;
.source "DebugLink.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final PORT:I = 0x4a03


# instance fields
.field private volatile client:Ljava/net/Socket;

.field private volatile closed:Z

.field private dialog:Landroid/app/AlertDialog;

.field private volatile hk:Lcom/drivedeck/rear/HkSession;

.field private volatile pairing:Ljava/lang/String;

.field private final panel:Lcom/drivedeck/rear/Panel;

.field private volatile server:Ljava/net/ServerSocket;

.field private volatile token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    return-void
.end method

.method private confirm(Lcom/drivedeck/rear/ShellDisplay;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 224
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/DebugLink;Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 238
    const-wide/16 v1, 0x12

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 239
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "submitted"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private helper(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2}, Lcom/drivedeck/rear/DebugLink;->target(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, v1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/drivedeck/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p1

    .line 218
    iget-object p2, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v0, "FAIL:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 219
    invoke-virtual {p1}, Lcom/drivedeck/rear/Shizuku$Result;->ok()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v0, "OK:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 220
    iget-object p1, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 219
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u624b\u673a\u91c7\u96c6\u8fdb\u7a0b\u672a\u5c31\u7eea\uff0c\u8bf7\u68c0\u67e5\u6388\u6743"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 218
    :cond_1
    new-instance p2, Ljava/io/IOException;

    iget-object p1, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method static synthetic lambda$confirm$10(Ljava/util/concurrent/CompletableFuture;Landroid/content/DialogInterface;)V
    .locals 0

    .line 234
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method private listen()V
    .locals 5

    .line 128
    nop

    .line 130
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/drivedeck/rear/DebugLink;->wifi()Ljava/net/InetAddress;

    move-result-object v1

    .line 131
    invoke-direct {p0, v1}, Lcom/drivedeck/rear/DebugLink;->tls(Ljava/net/InetAddress;)Ljavax/net/ssl/SSLContext;

    move-result-object v2

    .line 132
    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getServerSocketFactory()Ljavax/net/ssl/SSLServerSocketFactory;

    move-result-object v2

    const/16 v3, 0x4a03

    const/4 v4, 0x3

    invoke-virtual {v2, v3, v4, v1}, Ljavax/net/ssl/SSLServerSocketFactory;->createServerSocket(IILjava/net/InetAddress;)Ljava/net/ServerSocket;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/SSLServerSocket;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 133
    :try_start_1
    iput-object v1, p0, Lcom/drivedeck/rear/DebugLink;->server:Ljava/net/ServerSocket;

    .line 134
    iget-boolean v2, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v2, :cond_1

    .line 145
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljavax/net/ssl/SSLServerSocket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 148
    :cond_0
    nop

    .line 149
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 134
    return-void

    .line 135
    :cond_1
    :try_start_3
    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v2, v2, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    :goto_0
    iget-boolean v2, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-nez v2, :cond_7

    .line 137
    :try_start_4
    invoke-virtual {v1}, Ljavax/net/ssl/SSLServerSocket;->accept()Ljava/net/Socket;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/SSLSocket;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 138
    :try_start_5
    iput-object v2, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    .line 139
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 140
    :cond_2
    const/16 v3, 0x1388

    invoke-virtual {v2, v3}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 141
    invoke-direct {p0, v2}, Lcom/drivedeck/rear/DebugLink;->serve(Ljava/net/Socket;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 142
    if-eqz v2, :cond_6

    :try_start_6
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V

    goto :goto_3

    :cond_3
    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 143
    :cond_4
    :try_start_7
    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 139
    goto :goto_0

    .line 137
    :catchall_0
    move-exception v3

    if-eqz v2, :cond_5

    :try_start_8
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_9
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 143
    :catchall_2
    move-exception v2

    goto :goto_4

    .line 142
    :catch_0
    move-exception v2

    :try_start_a
    invoke-virtual {v1}, Ljavax/net/ssl/SSLServerSocket;->isClosed()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    if-eqz v2, :cond_6

    .line 143
    :try_start_b
    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    .line 142
    goto :goto_5

    .line 143
    :cond_6
    :goto_3
    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    goto :goto_0

    :goto_4
    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 145
    :cond_7
    :goto_5
    if-eqz v1, :cond_8

    :try_start_c
    invoke-virtual {v1}, Ljavax/net/ssl/SSLServerSocket;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 148
    :cond_8
    nop

    .line 149
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/lang/String;)V

    goto :goto_8

    .line 132
    :catchall_3
    move-exception v2

    if-eqz v1, :cond_9

    :try_start_d
    invoke-virtual {v1}, Ljavax/net/ssl/SSLServerSocket;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v1

    :try_start_e
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_6
    throw v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 148
    :catchall_5
    move-exception v1

    goto :goto_9

    .line 146
    :catch_1
    move-exception v1

    :try_start_f
    instance-of v2, v1, Ljava/io/IOException;

    if-eqz v2, :cond_a

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_a
    const-string v0, "TLS \u521d\u59cb\u5316\u5931\u8d25"
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 148
    :goto_7
    nop

    .line 149
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/lang/String;)V

    :goto_8
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 150
    nop

    .line 151
    return-void

    .line 149
    :goto_9
    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v2, v2, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 150
    throw v1
.end method

.method private relay()V
    .locals 4

    .line 37
    :try_start_0
    new-instance v0, Lcom/drivedeck/rear/HkSession;

    invoke-direct {v0}, Lcom/drivedeck/rear/HkSession;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    .line 38
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    invoke-virtual {v0}, Lcom/drivedeck/rear/HkSession;->code()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    .line 39
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 40
    const/4 v0, 0x0

    move v1, v0

    .line 41
    :goto_0
    iget-boolean v2, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v2, :cond_3

    .line 42
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v2

    if-nez v2, :cond_0

    const-wide/16 v2, 0x5dc

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 43
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    invoke-virtual {v2, p0}, Lcom/drivedeck/rear/HkSession;->poll(Lcom/drivedeck/rear/DebugLink;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    move v1, v0

    goto :goto_0

    .line 44
    :catch_0
    move-exception v2

    .line 45
    :try_start_2
    iget-boolean v2, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-eqz v2, :cond_1

    goto :goto_1

    .line 46
    :cond_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v2, v2, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda5;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    :cond_2
    const-wide/16 v2, 0x9c4

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 48
    goto :goto_0

    .line 50
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    throw v0

    :catch_1
    move-exception v0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    :goto_2
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 51
    return-void
.end method

.method private static send(Ljava/net/Socket;ILjava/lang/String;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    .line 213
    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    const-string v0, "OK"

    goto :goto_0

    :cond_0
    const-string v0, "Error"

    :goto_0
    array-length v1, p3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP/1.1 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nCache-Control: no-store\r\nContent-Type: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\r\nContent-Length: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 214
    invoke-virtual {p0, p3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 215
    return-void
.end method

.method private serve(Ljava/net/Socket;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 155
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x800

    if-ge v2, v3, :cond_2

    .line 156
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v2

    if-gez v2, :cond_0

    return-void

    :cond_0
    int-to-char v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 157
    const/16 v3, 0xa

    if-ne v2, v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\r\n\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 158
    :cond_1
    goto :goto_0

    .line 159
    :cond_2
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 160
    nop

    .line 161
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_2
    const/4 v5, 0x1

    if-ge v3, v1, :cond_4

    aget-object v6, v0, v3

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    iget-object v7, p0, Lcom/drivedeck/rear/DebugLink;->token:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Authorization: Bearer "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v6, v7}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v6

    if-eqz v6, :cond_3

    move v4, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 162
    :cond_4
    const-string v1, "text/plain"

    if-eqz v4, :cond_9

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_5

    .line 164
    :cond_5
    :try_start_0
    aget-object v3, v0, v2

    const-string v4, "GET "

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 165
    aget-object v0, v0, v2

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v5

    .line 166
    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/DebugLink;->dispatch(Ljava/lang/String;)[B

    move-result-object v2

    .line 167
    const-string v3, "/screen/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "image/png"

    goto :goto_3

    :cond_6
    const-string v0, "application/json"

    .line 168
    :goto_3
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0xc8

    invoke-static {p1, v3, v0, v2}, Lcom/drivedeck/rear/DebugLink;->send(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 169
    :cond_7
    goto :goto_4

    .line 164
    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    :catch_0
    move-exception v0

    const-string v0, "\u8bf7\u786e\u8ba4\u76ee\u6807\u5c4f\u6b63\u5728\u663e\u793a\u524d\u53f0\u5e94\u7528\u6216\u80cc\u5c4f\uff0c\u4e14 Shizuku \u5df2\u6388\u6743"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/16 v2, 0x199

    invoke-static {p1, v2, v1, v0}, Lcom/drivedeck/rear/DebugLink;->send(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 170
    :goto_4
    return-void

    .line 162
    :cond_9
    :goto_5
    const-string v0, "\u914d\u5bf9\u5931\u8d25"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/16 v2, 0x193

    invoke-static {p1, v2, v1, v0}, Lcom/drivedeck/rear/DebugLink;->send(Ljava/net/Socket;ILjava/lang/String;[B)V

    return-void
.end method

.method private shell(Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 206
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-string v1, "sh"

    const-string v2, "-c"

    filled-new-array {v1, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/drivedeck/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/drivedeck/rear/Shizuku$Result;

    move-result-object p1

    .line 207
    iget-object v0, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    .line 208
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0x30d40

    if-le v1, v2, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u2026\uff08\u5df2\u622a\u65ad\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 209
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "code"

    iget p1, p1, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "out"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    return-object p1

    .line 205
    :cond_2
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private target(I)Ljava/lang/String;
    .locals 0

    .line 26
    if-nez p1, :cond_0

    const-string p1, "foreground"

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private tls(Ljava/net/InetAddress;)Ljavax/net/ssl/SSLContext;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    nop

    .line 68
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 69
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 70
    const-string v3, "rear-debug-tls"

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    .line 72
    :cond_0
    const-string v4, "EC"

    invoke-static {v4, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v0

    .line 73
    new-instance v4, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/16 v5, 0xc

    invoke-direct {v4, v3, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v5, "SHA-384"

    const-string v6, "SHA-512"

    const-string v7, "NONE"

    const-string v8, "SHA-256"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 74
    invoke-virtual {v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v4

    .line 73
    invoke-virtual {v0, v4}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 75
    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 77
    invoke-static {}, Ljavax/net/ssl/KeyManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/KeyManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/KeyManagerFactory;

    move-result-object v0

    .line 78
    invoke-virtual {v0, v1, v2}, Ljavax/net/ssl/KeyManagerFactory;->init(Ljava/security/KeyStore;[C)V

    .line 79
    const-string v4, "TLS"

    invoke-static {v4}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v4

    .line 80
    invoke-virtual {v0}, Ljavax/net/ssl/KeyManagerFactory;->getKeyManagers()[Ljavax/net/ssl/KeyManager;

    move-result-object v0

    invoke-virtual {v4, v0, v2, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 81
    invoke-static {v8}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 82
    const/16 v1, 0x10

    new-array v2, v1, [B

    .line 83
    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 84
    const/16 v3, 0xb

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/drivedeck/rear/DebugLink;->token:Ljava/lang/String;

    .line 85
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->token:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    .line 86
    return-object v4
.end method

.method private wifi()Ljava/net/InetAddress;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 58
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 59
    invoke-virtual {v0, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    .line 60
    invoke-virtual {v0, v4}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v4

    .line 61
    if-eqz v5, :cond_2

    if-eqz v4, :cond_2

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    invoke-virtual {v4}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/LinkAddress;

    invoke-virtual {v5}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    instance-of v6, v6, Ljava/net/Inet4Address;

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    return-object v0

    .line 58
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 64
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8bf7\u8fde\u63a5\u5c40\u57df\u7f51 Wi-Fi"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method active()Z
    .locals 2

    .line 53
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-class v1, Landroid/app/KeyguardManager;

    .line 54
    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 53
    :goto_0
    return v0
.end method

.method public close()V
    .locals 3

    .line 243
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 244
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    .line 246
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 247
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->debug:Lcom/drivedeck/rear/DebugLink;

    if-ne v0, p0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/drivedeck/rear/Panel;->debug:Lcom/drivedeck/rear/DebugLink;

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-string v1, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9"

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->debugButtonText(Ljava/lang/String;)V

    .line 248
    :cond_2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda14;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    const-string v2, "RearDebugClose"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 252
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 253
    return-void
.end method

.method dispatch(Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 173
    const-string v0, "/(info|tree/[0-9]{1,6}|capture/[0-9]{1,6}|launch/[0-9]{1,6}|button/[0-9]{1,6}/[a-z][a-z0-9_]{0,47}|screen/[0-9]{1,6}|sh/[A-Za-z0-9_=-]{1,21000})"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 177
    const-string v0, "/sh/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 178
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x8

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/DebugLink;->shell(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    .line 180
    :cond_0
    const-string v0, "/info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 181
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object p1

    .line 182
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 183
    :cond_1
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    if-eqz v0, :cond_2

    iget v0, v0, Lcom/drivedeck/rear/ShellDisplay;->id:I

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 184
    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "brand"

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "device"

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 185
    const-string v2, "manufacturer"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sdkInt"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "release"

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 186
    const-string v1, "displays"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "target"

    const-string v1, "foreground"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 187
    goto/16 :goto_3

    .line 188
    :cond_3
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 189
    iget-object v3, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v3, v3, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    .line 190
    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_5

    if-eqz v3, :cond_4

    iget v2, v3, Lcom/drivedeck/rear/ShellDisplay;->id:I

    if-ne v2, v0, :cond_4

    goto :goto_0

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u865a\u62df\u5c4f\u5df2\u53d8\u66f4\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 191
    :cond_5
    :goto_0
    const-string v2, "/tree/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v4, "/capture/"

    if-nez v2, :cond_9

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_1

    .line 192
    :cond_6
    const-string v2, "/launch/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 193
    if-eqz v3, :cond_7

    iget p1, v3, Lcom/drivedeck/rear/ShellDisplay;->id:I

    if-ne v0, p1, :cond_7

    iget-object p1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.lynkco.customer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 194
    invoke-direct {p0, v3}, Lcom/drivedeck/rear/DebugLink;->confirm(Lcom/drivedeck/rear/ShellDisplay;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    goto :goto_3

    .line 193
    :cond_7
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 198
    :cond_8
    const-string p1, "debug-screen"

    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/DebugLink;->helper(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    goto :goto_3

    .line 191
    :cond_9
    :goto_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "debug-capture"

    goto :goto_2

    :cond_a
    const-string p1, "debug-tree"

    :goto_2
    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/DebugLink;->helper(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 201
    :goto_3
    return-object p1

    .line 173
    :cond_b
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 172
    :cond_c
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method synthetic lambda$close$12$com-drivedeck-rear-DebugLink()V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    invoke-virtual {v0}, Lcom/drivedeck/rear/HkSession;->close()V

    .line 250
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 251
    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->client:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 252
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$confirm$11$com-drivedeck-rear-DebugLink(Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;)V
    .locals 3

    .line 225
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->shown:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u662f\u5426\u5728\u865a\u62df\u5c4f\u91cd\u65b0\u6253\u5f00\u7231\u8f66\u9875\u9762\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 229
    const-string v1, "\u62d2\u7edd"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda8;-><init>(Lcom/drivedeck/rear/DebugLink;Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;)V

    const-string p1, "\u5141\u8bb8\u4e00\u6b21"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 234
    new-instance v0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda9;

    invoke-direct {v0, p2}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda9;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 235
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 236
    iget-object p2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda10;-><init>(Landroid/app/AlertDialog;)V

    const-wide/16 v1, 0x3a98

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 237
    return-void

    .line 226
    :cond_1
    :goto_0
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method synthetic lambda$confirm$9$com-drivedeck-rear-DebugLink(Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-boolean p3, p3, Lcom/drivedeck/rear/Panel;->shown:Z

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object p3, p3, Lcom/drivedeck/rear/Panel;->virtual:Lcom/drivedeck/rear/ShellDisplay;

    if-ne p3, p1, :cond_1

    invoke-virtual {p2}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->launch()V

    .line 232
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 233
    return-void

    .line 230
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$listen$7$com-drivedeck-rear-DebugLink()V
    .locals 2

    .line 135
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-string v1, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9 \u00b7 \u5df2\u5f00\u542f"

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->debugButtonText(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$listen$8$com-drivedeck-rear-DebugLink(Ljava/lang/String;)V
    .locals 3

    .line 149
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u534f\u52a9\u672a\u542f\u52a8 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->close()V

    return-void
.end method

.method synthetic lambda$paired$6$com-drivedeck-rear-DebugLink(Ljava/lang/String;)V
    .locals 5

    .line 121
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-string v1, "\u5df2\u8fde\u63a5"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, p1

    goto :goto_0

    :cond_1
    const-string v2, "\u5f85\u914d\u5bf9"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/drivedeck/rear/Panel;->debugButtonText(Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 124
    :cond_2
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-boolean p1, p1, Lcom/drivedeck/rear/Panel;->shown:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->show()V

    .line 125
    :cond_3
    return-void
.end method

.method synthetic lambda$relay$1$com-drivedeck-rear-DebugLink()V
    .locals 2

    .line 39
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-string v1, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9 \u00b7 \u5f85\u914d\u5bf9"

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Panel;->debugButtonText(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$relay$2$com-drivedeck-rear-DebugLink()V
    .locals 2

    .line 46
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->status:Landroid/widget/TextView;

    const-string v1, "\u8fde\u63a5\u5f02\u5e38\uff0c\u6b63\u5728\u91cd\u8bd5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$show$3$com-drivedeck-rear-DebugLink(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 98
    const-string p1, "\u8fde\u63a5\u7801"

    iget-object p2, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 99
    new-instance p2, Landroid/os/PersistableBundle;

    invoke-direct {p2}, Landroid/os/PersistableBundle;-><init>()V

    .line 100
    const-string v0, "android.content.extra.IS_SENSITIVE"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 101
    invoke-virtual {p1}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    .line 102
    iget-object p2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const-class v0, Landroid/content/ClipboardManager;

    invoke-virtual {p2, v0}, Lcom/drivedeck/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 103
    return-void
.end method

.method synthetic lambda$show$4$com-drivedeck-rear-DebugLink(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->close()V

    return-void
.end method

.method synthetic lambda$start$0$com-drivedeck-rear-DebugLink(Z)V
    .locals 0

    .line 33
    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/drivedeck/rear/DebugLink;->relay()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/DebugLink;->listen()V

    :goto_0
    return-void
.end method

.method synthetic lambda$trusted$5$com-drivedeck-rear-DebugLink(Ljava/util/concurrent/CompletableFuture;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-boolean v0, v0, Lcom/drivedeck/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method paired(Ljava/lang/String;)V
    .locals 2

    .line 119
    iput-object p1, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    .line 120
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda7;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 126
    return-void
.end method

.method show()V
    .locals 5

    .line 89
    iget-boolean v0, p0, Lcom/drivedeck/rear/DebugLink;->closed:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 91
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5f00\u53d1\u8005\u8fdc\u7a0b\u534f\u52a9"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 92
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->hk:Lcom/drivedeck/rear/HkSession;

    if-eqz v1, :cond_3

    .line 93
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "\u5df2\u8fde\u63a5"

    iget-object v3, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_0

    :cond_2
    const/high16 v2, 0x42100000    # 36.0f

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const/16 v3, 0x14

    invoke-virtual {v2, v3}, Lcom/drivedeck/rear/Panel;->dp(I)I

    move-result v2

    iget-object v3, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Lcom/drivedeck/rear/Panel;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 97
    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->pairing:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda12;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    const-string v3, "\u590d\u5236"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 104
    :goto_1
    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda13;-><init>(Lcom/drivedeck/rear/DebugLink;)V

    const-string v2, "\u5173\u95ed\u534f\u52a9"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6536\u8d77"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    .line 105
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 106
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 107
    return-void

    .line 89
    :cond_4
    :goto_2
    return-void
.end method

.method start(Z)V
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda11;-><init>(Lcom/drivedeck/rear/DebugLink;Z)V

    const-string p1, "RearDebug"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 34
    return-void
.end method

.method trusted([B)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 110
    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    iget-object v1, v1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/DebugLink;Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 111
    const-wide/16 v1, 0x3

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink;->panel:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v2}, Lcom/drivedeck/rear/Panel;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "desktop.der"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 113
    const/16 v2, 0x5b

    :try_start_0
    new-array v2, v2, [B

    .line 114
    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    .line 115
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    invoke-static {v2, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 116
    :cond_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 115
    return v1

    .line 112
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    .line 111
    :cond_2
    :goto_1
    return v1
.end method
