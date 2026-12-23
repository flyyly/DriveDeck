.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/CarWidgetControlView;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Landroid/appwidget/AppWidgetHost;

.field public final synthetic f$4:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/appwidget/AppWidgetHost;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$1:Lcom/drivedeck/rear/CarWidgetControlView;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$3:Landroid/appwidget/AppWidgetHost;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$4:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$1:Lcom/drivedeck/rear/CarWidgetControlView;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$3:Landroid/appwidget/AppWidgetHost;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda50;->f$4:Landroid/app/AlertDialog;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/drivedeck/rear/Panel;->lambda$openCarWidgetControls$105$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/appwidget/AppWidgetHost;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
