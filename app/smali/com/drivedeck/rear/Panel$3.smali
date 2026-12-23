.class Lcom/drivedeck/rear/Panel$3;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->buildHome()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 398
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 403
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 404
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v0, v0, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgethideStatus(Lcom/drivedeck/rear/Panel;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 405
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "Shizuku \u5df2\u6388\u6743"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u5df2\u5207\u6362\u5230\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 406
    :goto_1
    const-string v2, "(?s).*(\u5931\u8d25|\u65e0\u6cd5|\u8bf7|\u672a|\u6ca1\u6709|\u9519\u8bef).*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    .line 407
    iget-object v2, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object v2, v2, Lcom/drivedeck/rear/Panel;->status:Landroid/widget/TextView;

    if-nez v0, :cond_2

    if-nez p1, :cond_3

    :cond_2
    const/16 v1, 0x8

    :cond_3
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 408
    if-nez v0, :cond_4

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/drivedeck/rear/Panel$3;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgethideStatus(Lcom/drivedeck/rear/Panel;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 411
    :cond_4
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 399
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 400
    return-void
.end method
