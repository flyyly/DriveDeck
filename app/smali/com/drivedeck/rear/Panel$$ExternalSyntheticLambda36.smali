.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$4:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda36;->f$4:Landroid/app/Dialog;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/drivedeck/rear/Panel;->lambda$showUnlock$26$com-drivedeck-rear-Panel(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
