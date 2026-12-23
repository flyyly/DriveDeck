.class Lcom/drivedeck/rear/CastSaver$2;
.super Landroid/content/BroadcastReceiver;
.source "CastSaver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CastSaver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/CastSaver;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/CastSaver;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/drivedeck/rear/CastSaver$2;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/drivedeck/rear/CastSaver$2;->this$0:Lcom/drivedeck/rear/CastSaver;

    invoke-static {p1, p2}, Lcom/drivedeck/rear/CastSaver;->-$$Nest$mbattery(Lcom/drivedeck/rear/CastSaver;Landroid/content/Intent;)V

    return-void
.end method
