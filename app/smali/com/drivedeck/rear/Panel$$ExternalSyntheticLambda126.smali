.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/app/Dialog;

.field public final synthetic f$3:Ljava/util/ArrayList;

.field public final synthetic f$4:Landroid/content/pm/PackageManager;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Ljava/util/List;Landroid/app/Dialog;Ljava/util/ArrayList;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$2:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$3:Ljava/util/ArrayList;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$4:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$2:Landroid/app/Dialog;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$3:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda126;->f$4:Landroid/content/pm/PackageManager;

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    move-wide v8, p4

    invoke-virtual/range {v0 .. v9}, Lcom/drivedeck/rear/Panel;->lambda$pickCastApp$75$com-drivedeck-rear-Panel(Ljava/util/List;Landroid/app/Dialog;Ljava/util/ArrayList;Landroid/content/pm/PackageManager;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
