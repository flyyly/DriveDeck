.class public final synthetic Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/drivedeck/rear/CarWidgetReadings$Fields;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/CarWidgetProfile;

.field public final synthetic f$1:Landroid/appwidget/AppWidgetHostView;

.field public final synthetic f$2:Landroid/content/res/Resources;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/CarWidgetProfile;Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/CarWidgetProfile;

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$1:Landroid/appwidget/AppWidgetHostView;

    iput-object p3, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$2:Landroid/content/res/Resources;

    return-void
.end method


# virtual methods
.method public final text(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/CarWidgetProfile;

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$1:Landroid/appwidget/AppWidgetHostView;

    iget-object v2, p0, Lcom/drivedeck/rear/CarWidgetProfile$$ExternalSyntheticLambda0;->f$2:Landroid/content/res/Resources;

    invoke-virtual {v0, v1, v2, p1}, Lcom/drivedeck/rear/CarWidgetProfile;->lambda$summary$0$com-drivedeck-rear-CarWidgetProfile(Landroid/appwidget/AppWidgetHostView;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
