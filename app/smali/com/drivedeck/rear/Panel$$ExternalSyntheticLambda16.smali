.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/Map$Entry;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map$Entry;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda16;->f$0:Ljava/util/Map$Entry;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda16;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda16;->f$0:Ljava/util/Map$Entry;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda16;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/drivedeck/rear/Panel;->lambda$fillBackgrounds$92(Ljava/util/Map$Entry;Landroid/graphics/Bitmap;)V

    return-void
.end method
