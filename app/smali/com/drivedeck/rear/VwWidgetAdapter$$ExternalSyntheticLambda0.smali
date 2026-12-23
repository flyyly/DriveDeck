.class public final synthetic Lcom/drivedeck/rear/VwWidgetAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/appwidget/AppWidgetHostView;


# direct methods
.method public synthetic constructor <init>(Landroid/appwidget/AppWidgetHostView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/VwWidgetAdapter$$ExternalSyntheticLambda0;->f$0:Landroid/appwidget/AppWidgetHostView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/VwWidgetAdapter$$ExternalSyntheticLambda0;->f$0:Landroid/appwidget/AppWidgetHostView;

    invoke-static {v0}, Lcom/drivedeck/rear/VwWidgetAdapter;->lambda$configureHost$0(Landroid/appwidget/AppWidgetHostView;)V

    return-void
.end method
