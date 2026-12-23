.class Lcom/drivedeck/rear/Panel$8;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->pickCastApp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$filter:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1486
    iput-object p2, p0, Lcom/drivedeck/rear/Panel$8;->val$filter:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$8;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 1489
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1487
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1488
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$8;->val$filter:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
