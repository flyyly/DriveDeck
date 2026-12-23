.class Lcom/drivedeck/rear/Panel$2;
.super Landroid/content/BroadcastReceiver;
.source "Panel.java"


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

    .line 82
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$2;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 84
    const-string p1, "android.intent.action.USER_PRESENT"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$2;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-static {p1}, Lcom/drivedeck/rear/Panel;->-$$Nest$mrestoreAfterHome(Lcom/drivedeck/rear/Panel;)V

    .line 85
    :cond_0
    return-void
.end method
