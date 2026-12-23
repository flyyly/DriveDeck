.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda92;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;

.field public final synthetic f$1:Lcom/like/rear/SideBackground;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;Lcom/like/rear/SideBackground;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;->f$0:Lcom/like/rear/Panel;

    iput-object p2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;->f$1:Lcom/like/rear/SideBackground;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;->f$0:Lcom/like/rear/Panel;

    iget-object v1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda92;->f$1:Lcom/like/rear/SideBackground;

    invoke-virtual {v0, v1}, Lcom/like/rear/Panel;->lambda$fillBackgrounds$90$com-like-rear-Panel(Lcom/like/rear/SideBackground;)V

    return-void
.end method
