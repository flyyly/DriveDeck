.class public final synthetic Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Ui$Choice;

.field public final synthetic f$1:Lcom/drivedeck/rear/Ui$Modal;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Ui$Choice;Lcom/drivedeck/rear/Ui$Modal;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;->f$0:Lcom/drivedeck/rear/Ui$Choice;

    iput-object p2, p0, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;->f$1:Lcom/drivedeck/rear/Ui$Modal;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;->f$0:Lcom/drivedeck/rear/Ui$Choice;

    iget-object v1, p0, Lcom/drivedeck/rear/Ui$$ExternalSyntheticLambda6;->f$1:Lcom/drivedeck/rear/Ui$Modal;

    invoke-static {v0, v1, p1}, Lcom/drivedeck/rear/Ui;->lambda$modal$4(Lcom/drivedeck/rear/Ui$Choice;Lcom/drivedeck/rear/Ui$Modal;Landroid/view/View;)V

    return-void
.end method
