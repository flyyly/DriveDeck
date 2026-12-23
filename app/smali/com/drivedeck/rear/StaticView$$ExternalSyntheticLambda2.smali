.class public final synthetic Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/StaticView;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lcom/drivedeck/rear/StaticView$Ctl;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/StaticView;[ZLcom/drivedeck/rear/StaticView$Ctl;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$0:Lcom/drivedeck/rear/StaticView;

    iput-object p2, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$1:[Z

    iput-object p3, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$2:Lcom/drivedeck/rear/StaticView$Ctl;

    iput-object p4, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$0:Lcom/drivedeck/rear/StaticView;

    iget-object v1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$1:[Z

    iget-object v2, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$2:Lcom/drivedeck/rear/StaticView$Ctl;

    iget-object v3, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    move-object v5, p2

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual/range {v0 .. v5}, Lcom/drivedeck/rear/StaticView;->lambda$press$13$com-drivedeck-rear-StaticView([ZLcom/drivedeck/rear/StaticView$Ctl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method
