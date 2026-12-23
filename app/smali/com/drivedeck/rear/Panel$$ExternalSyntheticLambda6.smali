.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/StaticView;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/function/BiConsumer;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/StaticView;Ljava/lang/String;Ljava/util/function/BiConsumer;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$1:Lcom/drivedeck/rear/StaticView;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$3:Ljava/util/function/BiConsumer;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$5:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$1:Lcom/drivedeck/rear/StaticView;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$3:Ljava/util/function/BiConsumer;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda6;->f$5:Landroid/graphics/Bitmap;

    move-object v6, p1

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual/range {v0 .. v6}, Lcom/drivedeck/rear/Panel;->lambda$pressWidget$112$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/StaticView;Ljava/lang/String;Ljava/util/function/BiConsumer;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/Boolean;)V

    return-void
.end method
