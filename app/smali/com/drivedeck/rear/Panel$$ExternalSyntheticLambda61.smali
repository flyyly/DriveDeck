.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda61;->f$2:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/Panel;->lambda$fillUnlock$27$com-drivedeck-rear-Panel(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
