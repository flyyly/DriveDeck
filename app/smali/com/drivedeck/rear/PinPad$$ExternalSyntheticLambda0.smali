.class public final synthetic Lcom/drivedeck/rear/PinPad$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/PinPad;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/PinPad;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/PinPad;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad$$ExternalSyntheticLambda0;->f$0:Lcom/drivedeck/rear/PinPad;

    invoke-virtual {v0}, Lcom/drivedeck/rear/PinPad;->dismiss()V

    return-void
.end method
