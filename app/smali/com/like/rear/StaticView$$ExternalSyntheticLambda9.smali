.class public final synthetic Lcom/like/rear/StaticView$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/StaticView;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/StaticView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/StaticView$$ExternalSyntheticLambda9;->f$0:Lcom/like/rear/StaticView;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/StaticView$$ExternalSyntheticLambda9;->f$0:Lcom/like/rear/StaticView;

    invoke-virtual {v0, p1, p2}, Lcom/like/rear/StaticView;->lambda$new$7$com-like-rear-StaticView(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
