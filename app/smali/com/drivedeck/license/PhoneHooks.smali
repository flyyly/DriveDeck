.class public abstract Lcom/drivedeck/license/PhoneHooks;
.super Ljava/lang/Object;
.source "PhoneHooks.java"

# interfaces
.implements Lcom/drivedeck/license/LicenseHooks;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$normalizeSerial$0(CI)Z
    .locals 0

    .line 23
    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static normalizeSerial(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 21
    :goto_0
    const-string v0, "[0-9A-Z._:-]{6,64}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 22
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 23
    const-string v1, "UNKNOWN"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "0123456789ABCDEF"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lcom/drivedeck/license/PhoneHooks$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/drivedeck/license/PhoneHooks$$ExternalSyntheticLambda0;-><init>(C)V

    invoke-interface {v1, v2}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 25
    return-object p0

    .line 24
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u624b\u673a\u5e8f\u5217\u53f7\u662f\u5360\u4f4d\u503c"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 21
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u672a\u8bfb\u53d6\u5230\u624b\u673a\u5e8f\u5217\u53f7"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public identityName()Ljava/lang/String;
    .locals 1

    .line 17
    const-string v0, "\u624b\u673a\u6807\u8bc6"

    return-object v0
.end method

.method public final normalizeIdentity(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    invoke-static {p1}, Lcom/drivedeck/license/PhoneHooks;->normalizeSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected abstract readSerial(Lcom/drivedeck/license/Progress;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public final readVin(Lcom/drivedeck/license/Progress;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-virtual {p0, p1}, Lcom/drivedeck/license/PhoneHooks;->readSerial(Lcom/drivedeck/license/Progress;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
