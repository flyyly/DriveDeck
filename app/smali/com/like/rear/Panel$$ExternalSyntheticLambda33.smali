.class public final synthetic Lcom/like/rear/Panel$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/like/rear/ShellDisplay;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Panel;ILcom/like/rear/ShellDisplay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$0:Lcom/like/rear/Panel;

    iput p2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$1:I

    iput-object p3, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$2:Lcom/like/rear/ShellDisplay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$0:Lcom/like/rear/Panel;

    iget v1, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$1:I

    iget-object v2, p0, Lcom/like/rear/Panel$$ExternalSyntheticLambda33;->f$2:Lcom/like/rear/ShellDisplay;

    invoke-virtual {v0, v1, v2}, Lcom/like/rear/Panel;->lambda$openSurface$116$com-like-rear-Panel(ILcom/like/rear/ShellDisplay;)V

    return-void
.end method
