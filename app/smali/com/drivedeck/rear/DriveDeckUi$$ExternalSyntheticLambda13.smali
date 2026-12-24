.class public final synthetic Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/appwidget/AppWidgetProviderInfo;

.field public final synthetic f$2:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;Lcom/drivedeck/rear/DriveDeckUi$PickerPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$1:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p3, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$2:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$1:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v2, p0, Lcom/drivedeck/rear/DriveDeckUi$$ExternalSyntheticLambda13;->f$2:Lcom/drivedeck/rear/DriveDeckUi$PickerPage;

    invoke-static {v0, v1, v2, p1}, Lcom/drivedeck/rear/DriveDeckUi;->lambda$showWidgetPicker$11(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;Lcom/drivedeck/rear/DriveDeckUi$PickerPage;Landroid/view/View;)V

    return-void
.end method
