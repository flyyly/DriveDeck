.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/ArrayList;

.field public final synthetic f$3:Landroid/content/pm/PackageManager;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;ILjava/util/ArrayList;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$0:Lcom/drivedeck/rear/Panel;

    iput p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$1:I

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$2:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$3:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$0:Lcom/drivedeck/rear/Panel;

    iget v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$1:I

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda90;->f$3:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v1, v2, v3}, Lcom/drivedeck/rear/Panel;->lambda$pickCastApp$74$com-drivedeck-rear-Panel(ILjava/util/ArrayList;Landroid/content/pm/PackageManager;)V

    return-void
.end method
