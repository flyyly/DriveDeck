.class public final synthetic Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/StaticView;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/StaticView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda21;->f$0:Lcom/drivedeck/rear/StaticView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda21;->f$0:Lcom/drivedeck/rear/StaticView;

    check-cast p1, Landroid/view/MotionEvent;

    invoke-static {v0, p1}, Lcom/drivedeck/rear/StaticView;->$r8$lambda$HW6lwZ8lGlqFxLB7XQkgk7vV_dw(Lcom/drivedeck/rear/StaticView;Landroid/view/MotionEvent;)V

    return-void
.end method
