.class Lcom/drivedeck/rear/Panel$5$1;
.super Landroid/appwidget/AppWidgetHostView;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel$5;->onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/drivedeck/rear/Panel$5;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel$5;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1017
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$5$1;->this$1:Lcom/drivedeck/rear/Panel$5;

    invoke-direct {p0, p2}, Landroid/appwidget/AppWidgetHostView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public updateAppWidget(Landroid/widget/RemoteViews;)V
    .locals 1

    .line 1019
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    .line 1020
    if-nez p1, :cond_0

    return-void

    .line 1021
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$5$1;->this$1:Lcom/drivedeck/rear/Panel$5;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel$5;->this$0:Lcom/drivedeck/rear/Panel;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fputmakerFilled(Lcom/drivedeck/rear/Panel;Z)V

    .line 1022
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$5$1;->this$1:Lcom/drivedeck/rear/Panel$5;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel$5;->val$wait:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1023
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/Panel$5$1;->setVisibility(I)V

    .line 1024
    return-void
.end method
