.class public final synthetic Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/DebugLink;

.field public final synthetic f$1:Lcom/drivedeck/rear/ShellDisplay;

.field public final synthetic f$2:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/DebugLink;Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/DebugLink;

    iput-object p2, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$1:Lcom/drivedeck/rear/ShellDisplay;

    iput-object p3, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/DebugLink;

    iget-object v1, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$1:Lcom/drivedeck/rear/ShellDisplay;

    iget-object v2, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/DebugLink;->lambda$confirm$11$com-drivedeck-rear-DebugLink(Lcom/drivedeck/rear/ShellDisplay;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method
