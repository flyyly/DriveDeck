.class Lcom/drivedeck/rear/Panel$9;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->slider(ILcom/drivedeck/rear/Panel$IntChange;)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;

.field final synthetic val$change:Lcom/drivedeck/rear/Panel$IntChange;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/Panel$IntChange;)V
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

    .line 1944
    iput-object p2, p0, Lcom/drivedeck/rear/Panel$9;->val$change:Lcom/drivedeck/rear/Panel$IntChange;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$9;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 1945
    if-eqz p3, :cond_0

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$9;->val$change:Lcom/drivedeck/rear/Panel$IntChange;

    invoke-interface {p1, p2}, Lcom/drivedeck/rear/Panel$IntChange;->on(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1946
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1947
    return-void
.end method
