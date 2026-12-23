.class public final synthetic Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/StaticView;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/StaticView;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$0:Lcom/drivedeck/rear/StaticView;

    iput-object p2, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 12

    .line 0
    move-object v0, p0

    iget-object v1, v0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$0:Lcom/drivedeck/rear/StaticView;

    iget-object v2, v0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$1:Landroid/view/View;

    iget-object v3, v0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda14;->f$2:Landroid/view/View;

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-virtual/range {v0 .. v11}, Lcom/drivedeck/rear/StaticView;->lambda$new$2$com-drivedeck-rear-StaticView(Landroid/view/View;Landroid/view/View;Landroid/view/View;IIIIIIII)V

    return-void
.end method
