.class final Lcom/drivedeck/rear/Ui$Modal;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Modal"
.end annotation


# instance fields
.field body:Landroid/widget/LinearLayout;

.field box:Landroid/widget/LinearLayout;

.field buttons:Landroid/widget/LinearLayout;

.field final choices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field dialog:Landroid/app/Dialog;

.field title:Landroid/widget/TextView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 308
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/Ui$Modal;->choices:Ljava/util/List;

    return-void
.end method


# virtual methods
.method dismiss()V
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Modal;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Modal;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method showing()Z
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/drivedeck/rear/Ui$Modal;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    return v0
.end method
