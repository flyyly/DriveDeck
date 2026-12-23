.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/drivedeck/rear/Shizuku$Listener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda45;->f$0:Lcom/drivedeck/rear/Panel;

    return-void
.end method


# virtual methods
.method public final onShizukuChanged()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda45;->f$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0}, Lcom/drivedeck/rear/Panel;->lambda$onCreate$3$com-drivedeck-rear-Panel()V

    return-void
.end method
