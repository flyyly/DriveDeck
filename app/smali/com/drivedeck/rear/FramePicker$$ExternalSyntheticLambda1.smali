.class public final synthetic Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/FramePicker;

.field public final synthetic f$1:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/FramePicker;[Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/FramePicker;

    iput-object p2, p0, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;->f$1:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/FramePicker;

    iget-object v1, p0, Lcom/drivedeck/rear/FramePicker$$ExternalSyntheticLambda1;->f$1:[Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/drivedeck/rear/FramePicker;->lambda$show$0$com-drivedeck-rear-FramePicker([Landroid/widget/TextView;)V

    return-void
.end method
