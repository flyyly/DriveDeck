.class Lcom/drivedeck/rear/License$1;
.super Lcom/drivedeck/license/PhoneHooks;
.source "License.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/License;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Lcom/drivedeck/license/PhoneHooks;-><init>()V

    return-void
.end method


# virtual methods
.method protected readSerial(Lcom/drivedeck/license/Progress;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->granted()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 62
    const-string p1, "ro.serialno"

    const-string v0, "getprop"

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/Shizuku;->output([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "ro.boot.serialno"

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/drivedeck/rear/Shizuku;->output([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1

    .line 61
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Shizuku \u672a\u6388\u6743"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
