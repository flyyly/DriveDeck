.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda44;->f$0:Lcom/drivedeck/rear/Panel;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda44;->f$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {v0, p1, p2}, Lcom/drivedeck/rear/Panel;->lambda$onCreate$2$com-drivedeck-rear-Panel(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
