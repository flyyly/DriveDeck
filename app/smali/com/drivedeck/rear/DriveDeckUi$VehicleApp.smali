.class final Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;
.super Ljava/lang/Object;
.source "DriveDeckUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/DriveDeckUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VehicleApp"
.end annotation


# instance fields
.field final installed:Z

.field final name:Ljava/lang/String;

.field final pkg:Ljava/lang/String;

.field final preset:Ljava/lang/Object;

.field final selected:Z

.field final sort:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 421
    iput-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    const-string v0, "name"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    const-string v0, "pkg"

    invoke-static {p2, v0}, Lcom/drivedeck/rear/DriveDeckUi;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    .line 422
    iget-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->installed:Z

    .line 423
    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->sort:Ljava/lang/String;

    .line 424
    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 426
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->preset:Ljava/lang/Object;

    const-string v0, "preset"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 427
    const-string v0, "name"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    const-string v0, "package"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    iget-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->selected:Z

    .line 428
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->installed:Z

    .line 429
    iget-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->name:Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;->sort:Ljava/lang/String;

    .line 430
    return-void
.end method
