.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/Screen;

.field public final synthetic f$2:Landroid/appwidget/AppWidgetProviderInfo;

.field public final synthetic f$3:Landroid/widget/FrameLayout;

.field public final synthetic f$4:Landroid/appwidget/AppWidgetHostView;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/Screen;Landroid/appwidget/AppWidgetProviderInfo;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHostView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$1:Lcom/drivedeck/rear/Screen;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$2:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$3:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$4:Landroid/appwidget/AppWidgetHostView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$1:Lcom/drivedeck/rear/Screen;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$2:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$3:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda27;->f$4:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/drivedeck/rear/Panel;->lambda$attachRearWidget$113$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/Screen;Landroid/appwidget/AppWidgetProviderInfo;Landroid/widget/FrameLayout;Landroid/appwidget/AppWidgetHostView;)V

    return-void
.end method
