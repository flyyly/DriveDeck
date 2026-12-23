.class Lcom/drivedeck/rear/Shizuku$1;
.super Lmoe/shizuku/server/IShizukuApplication$Stub;
.source "Shizuku.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Shizuku;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lmoe/shizuku/server/IShizukuApplication$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public bindApplication(Landroid/os/Bundle;)V
    .locals 2

    .line 42
    if-eqz p1, :cond_0

    const-string v0, "shizuku:attach-reply-permission-granted"

    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->-$$Nest$sfgetgranted()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Lcom/drivedeck/rear/Shizuku;->-$$Nest$sfputgranted(Z)V

    .line 43
    :cond_0
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->-$$Nest$smchanged()V

    .line 44
    return-void
.end method

.method public dispatchRequestPermissionResult(ILandroid/os/Bundle;)V
    .locals 1

    .line 46
    const/16 v0, 0x1bbd

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    .line 47
    const-string p1, "shizuku:request-permission-reply-allowed"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Lcom/drivedeck/rear/Shizuku;->-$$Nest$sfputgranted(Z)V

    .line 48
    invoke-static {}, Lcom/drivedeck/rear/Shizuku;->-$$Nest$smchanged()V

    .line 50
    :cond_0
    return-void
.end method

.method public showPermissionConfirmation(IILjava/lang/String;I)V
    .locals 0

    .line 51
    return-void
.end method
