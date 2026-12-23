.class public interface abstract Lcom/drivedeck/license/LicenseHooks;
.super Ljava/lang/Object;
.source "LicenseHooks.java"


# virtual methods
.method public addClaims(Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 25
    return-void
.end method

.method public identityName()Ljava/lang/String;
    .locals 1

    .line 16
    const-string v0, "\u8f66\u8f86\u4fe1\u606f"

    return-object v0
.end method

.method public legacyFingerprint(Lcom/drivedeck/license/Progress;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    const/4 p1, 0x0

    return-object p1
.end method

.method public normalizeIdentity(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    invoke-static {p1}, Lcom/drivedeck/license/Vin;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public offlineAllowed()Z
    .locals 1

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public onSaved(Landroid/content/SharedPreferences$Editor;)V
    .locals 0

    .line 28
    return-void
.end method

.method public abstract readVin(Lcom/drivedeck/license/Progress;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
