.class Lcom/drivedeck/rear/Panel$7;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->repeat(Landroid/widget/TextView;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$step:Ljava/lang/Runnable;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1202
    iput-object p2, p0, Lcom/drivedeck/rear/Panel$7;->val$v:Landroid/view/View;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$7;->val$step:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$7;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1203
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$7;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$7;->val$v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1204
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$7;->val$step:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1205
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$7;->val$v:Landroid/view/View;

    const-wide/16 v1, 0x5a

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1206
    return-void

    .line 1203
    :cond_1
    :goto_0
    return-void
.end method
