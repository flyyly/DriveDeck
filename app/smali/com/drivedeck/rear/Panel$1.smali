.class Lcom/drivedeck/rear/Panel$1;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Panel;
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

    .line 66
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    .line 67
    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 6

    .line 70
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    if-eq p1, v0, :cond_0

    return-void

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetcastDisplayStates(Lcom/drivedeck/rear/Panel;)[I

    move-result-object v1

    aget v1, v1, p1

    .line 72
    iget-object v2, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v2}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetcastDisplayStates(Lcom/drivedeck/rear/Panel;)[I

    move-result-object v2

    iget-object v3, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v3, p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$mcastDisplayState(Lcom/drivedeck/rear/Panel;I)I

    move-result v3

    aput v3, v2, p1

    .line 73
    const/4 v2, 0x2

    if-ne p1, v0, :cond_1

    if-eq v3, v2, :cond_1

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v4}, Lcom/drivedeck/rear/Panel;->-$$Nest$mlockRear(Lcom/drivedeck/rear/Panel;)V

    .line 74
    :cond_1
    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetsaver(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/CastSaver;

    move-result-object p1

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    if-ne v1, v2, :cond_2

    move v4, v0

    goto :goto_0

    :cond_2
    move v4, p1

    :goto_0
    if-ne v3, v2, :cond_3

    move v5, v0

    goto :goto_1

    :cond_3
    move v5, p1

    :goto_1
    if-eq v4, v5, :cond_5

    .line 75
    iget-object v4, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v4}, Lcom/drivedeck/rear/Panel;->-$$Nest$fgetsaver(Lcom/drivedeck/rear/Panel;)Lcom/drivedeck/rear/CastSaver;

    move-result-object v4

    if-ne v3, v2, :cond_4

    goto :goto_2

    :cond_4
    move v0, p1

    :goto_2
    invoke-virtual {v4, v0}, Lcom/drivedeck/rear/CastSaver;->rearChanged(Z)V

    .line 76
    :cond_5
    if-eqz v1, :cond_6

    if-eq v1, v2, :cond_6

    if-ne v3, v2, :cond_6

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    const-class v0, Landroid/app/KeyguardManager;

    .line 77
    invoke-virtual {p1, v0}, Lcom/drivedeck/rear/Panel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-nez p1, :cond_6

    .line 78
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$1;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$mrestoreAfterHome(Lcom/drivedeck/rear/Panel;)V

    invoke-static {p1}, Lcom/drivedeck/rear/DriveDeckUi;->rearWoke(Landroid/app/Activity;)V

    .line 80
    :cond_6
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 68
    return-void
.end method
