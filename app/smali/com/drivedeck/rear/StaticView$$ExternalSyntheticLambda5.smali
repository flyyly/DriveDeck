.class public final synthetic Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/StaticView;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/StaticView;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$0:Lcom/drivedeck/rear/StaticView;

    iput-object p2, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$0:Lcom/drivedeck/rear/StaticView;

    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda5;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/StaticView;->lambda$showPrompt$11$com-drivedeck-rear-StaticView(Ljava/lang/String;Z)V

    return-void
.end method
