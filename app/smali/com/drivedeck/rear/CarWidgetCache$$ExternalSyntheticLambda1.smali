.class public final synthetic Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/CarWidgetCache;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/CarWidgetCache;Ljava/util/List;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/CarWidgetCache;

    iput-object p2, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$2:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/CarWidgetCache;

    iget-object v1, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/drivedeck/rear/CarWidgetCache$$ExternalSyntheticLambda1;->f$2:[B

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/CarWidgetCache;->lambda$keep$1$com-drivedeck-rear-CarWidgetCache(Ljava/util/List;[B)V

    return-void
.end method
