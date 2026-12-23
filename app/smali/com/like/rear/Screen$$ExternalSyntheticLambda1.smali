.class public final synthetic Lcom/like/rear/Screen$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/Screen;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/Screen;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/Screen$$ExternalSyntheticLambda1;->f$0:Lcom/like/rear/Screen;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/Screen$$ExternalSyntheticLambda1;->f$0:Lcom/like/rear/Screen;

    invoke-virtual {v0}, Lcom/like/rear/Screen;->lambda$onCreate$0$com-like-rear-Screen()V

    return-void
.end method
