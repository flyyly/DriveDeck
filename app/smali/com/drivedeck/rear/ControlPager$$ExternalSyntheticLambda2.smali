.class public final synthetic Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:[Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;[Landroid/widget/Spinner;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;->f$1:[Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/drivedeck/rear/ControlPager$$ExternalSyntheticLambda2;->f$1:[Landroid/widget/Spinner;

    invoke-static {v0, v1, p1, p2}, Lcom/drivedeck/rear/ControlPager;->lambda$configure$0(Landroid/app/Activity;[Landroid/widget/Spinner;Landroid/content/DialogInterface;I)V

    return-void
.end method
