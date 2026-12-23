.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda53;->f$2:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/Panel;->lambda$askZoom$58$com-drivedeck-rear-Panel(Landroid/widget/EditText;Landroid/app/Dialog;)V

    return-void
.end method
