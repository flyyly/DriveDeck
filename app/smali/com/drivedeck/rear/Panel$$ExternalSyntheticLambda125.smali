.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:[Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/ArrayAdapter;

.field public final synthetic f$4:Landroid/widget/ListView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Ljava/util/List;[Ljava/lang/String;Landroid/widget/ArrayAdapter;Landroid/widget/ListView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$2:[Ljava/lang/String;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$3:Landroid/widget/ArrayAdapter;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$4:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$2:[Ljava/lang/String;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$3:Landroid/widget/ArrayAdapter;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda125;->f$4:Landroid/widget/ListView;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/drivedeck/rear/Panel;->lambda$pickCastApp$73(Landroid/widget/EditText;Ljava/util/List;[Ljava/lang/String;Landroid/widget/ArrayAdapter;Landroid/widget/ListView;)V

    return-void
.end method
