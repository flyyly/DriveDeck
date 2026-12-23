.class public final synthetic Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda9;->f$0:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/DebugLink$$ExternalSyntheticLambda9;->f$0:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v0, p1}, Lcom/drivedeck/rear/DebugLink;->lambda$confirm$10(Ljava/util/concurrent/CompletableFuture;Landroid/content/DialogInterface;)V

    return-void
.end method
