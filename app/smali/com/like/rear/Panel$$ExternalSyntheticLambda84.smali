.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda84;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda84;->f$0:Lcom/like/rear/Panel;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda84;->f$0:Lcom/like/rear/Panel;

    check-cast p1, Lcom/like/rear/PresetStore$Preset;

    invoke-virtual {v0, p1}, Lcom/like/rear/Panel;->lambda$buildSetup$15$com-like-rear-Panel(Lcom/like/rear/PresetStore$Preset;)V

    return-void
.end method
