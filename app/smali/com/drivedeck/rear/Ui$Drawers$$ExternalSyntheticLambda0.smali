.class public final synthetic Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Ui$Drawers;

.field public final synthetic f$1:Lcom/drivedeck/rear/Ui$Drawer;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Ui$Drawers;Lcom/drivedeck/rear/Ui$Drawer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/Ui$Drawers;

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;->f$1:Lcom/drivedeck/rear/Ui$Drawer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/Ui$Drawers;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$Drawers$$ExternalSyntheticLambda0;->f$1:Lcom/drivedeck/rear/Ui$Drawer;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/Ui$Drawers;->lambda$close$1$com-drivedeck-rear-Ui$Drawers(Lcom/drivedeck/rear/Ui$Drawer;)V

    return-void
.end method
