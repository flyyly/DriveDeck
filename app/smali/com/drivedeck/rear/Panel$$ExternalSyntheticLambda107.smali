.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda107;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda107;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda107;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda107;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda107;->f$1:Landroid/widget/LinearLayout;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, p1, p2}, Lcom/drivedeck/rear/Panel;->lambda$fillUnlock$28$com-drivedeck-rear-Panel(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
