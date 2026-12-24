.class public final synthetic Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/app/Activity;Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    iput-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$2:Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda0;->f$2:Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;

    invoke-static {v0, v1, v2, p1}, Lcom/drivedeck/rear/DriveDeckUi;->lambda$showVehiclePicker$10(Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/app/Activity;Lcom/drivedeck/rear/DriveDeckUi$VehicleApp;Landroid/view/View;)V

    return-void
.end method
