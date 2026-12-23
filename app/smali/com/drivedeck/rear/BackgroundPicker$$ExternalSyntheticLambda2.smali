.class public final synthetic Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/BackgroundPicker;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/BackgroundPicker;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda2;->f$0:Lcom/drivedeck/rear/BackgroundPicker;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/BackgroundPicker$$ExternalSyntheticLambda2;->f$0:Lcom/drivedeck/rear/BackgroundPicker;

    invoke-virtual {v0, p1}, Lcom/drivedeck/rear/BackgroundPicker;->lambda$dismiss$0$com-drivedeck-rear-BackgroundPicker(Landroid/animation/ValueAnimator;)V

    return-void
.end method
