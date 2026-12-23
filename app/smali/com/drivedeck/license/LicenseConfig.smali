.class public final Lcom/drivedeck/license/LicenseConfig;
.super Ljava/lang/Object;
.source "LicenseConfig.java"


# instance fields
.field public final apiBase:Ljava/lang/String;

.field public final keystoreAlias:Ljava/lang/String;

.field public final legacyIdentity:Z

.field public final offlineTtlMs:J

.field public final prefsName:Ljava/lang/String;

.field public final product:Ljava/lang/String;

.field public final publicKey:[B

.field public final vinSalt:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZ)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 25
    iput-object p1, p0, Lcom/drivedeck/license/LicenseConfig;->product:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcom/drivedeck/license/LicenseConfig;->apiBase:Ljava/lang/String;

    .line 27
    iput-object p3, p0, Lcom/drivedeck/license/LicenseConfig;->prefsName:Ljava/lang/String;

    .line 28
    iput-object p4, p0, Lcom/drivedeck/license/LicenseConfig;->keystoreAlias:Ljava/lang/String;

    .line 29
    iput-object p5, p0, Lcom/drivedeck/license/LicenseConfig;->vinSalt:Ljava/lang/String;

    .line 30
    if-nez p6, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p6}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    :goto_0
    iput-object p1, p0, Lcom/drivedeck/license/LicenseConfig;->publicKey:[B

    .line 31
    iput-boolean p7, p0, Lcom/drivedeck/license/LicenseConfig;->legacyIdentity:Z

    .line 32
    const-wide/32 p1, 0x5265c00

    iput-wide p1, p0, Lcom/drivedeck/license/LicenseConfig;->offlineTtlMs:J

    .line 33
    return-void

    .line 24
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "apiBase must end with \'/\'"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
