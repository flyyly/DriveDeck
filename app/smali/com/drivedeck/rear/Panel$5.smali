.class Lcom/drivedeck/rear/Panel$5;
.super Landroid/appwidget/AppWidgetHost;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->syncMakerCard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$wait:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/content/Context;ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1015
    iput-object p4, p0, Lcom/drivedeck/rear/Panel$5;->val$wait:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$5;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0, p2, p3}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method protected onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    .line 1017
    new-instance p2, Lcom/drivedeck/rear/Panel$5$1;

    invoke-direct {p2, p0, p1}, Lcom/drivedeck/rear/Panel$5$1;-><init>(Lcom/drivedeck/rear/Panel$5;Landroid/content/Context;)V

    return-object p2
.end method
