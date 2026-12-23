.class public final synthetic Lcom/like/rear/Updater$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Ui;

.field public final synthetic f$1:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Ui;Landroid/widget/ScrollView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Updater$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/Ui;

    iput-object p2, p0, Lcom/like/rear/Updater$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/like/rear/Updater$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/Ui;

    iget-object v1, p0, Lcom/like/rear/Updater$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ScrollView;

    invoke-static {v0, v1}, Lcom/like/rear/Updater;->lambda$show$3(Lcom/like/rear/Ui;Landroid/widget/ScrollView;)V

    return-void
.end method
