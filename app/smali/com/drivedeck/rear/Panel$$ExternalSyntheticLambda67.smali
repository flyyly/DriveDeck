.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda67;->f$0:Lcom/drivedeck/rear/Panel;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda67;->f$0:Lcom/drivedeck/rear/Panel;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/drivedeck/rear/Panel;->lambda$backgroundToggles$40$com-drivedeck-rear-Panel(Ljava/lang/Boolean;)V

    return-void
.end method
