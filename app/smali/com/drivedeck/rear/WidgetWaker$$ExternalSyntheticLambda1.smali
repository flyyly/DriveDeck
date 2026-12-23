.class public final synthetic Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/WidgetWaker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/drivedeck/rear/Shizuku$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/WidgetWaker;ILcom/drivedeck/rear/Shizuku$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/WidgetWaker;

    iput p2, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$2:Lcom/drivedeck/rear/Shizuku$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$0:Lcom/drivedeck/rear/WidgetWaker;

    iget v1, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/drivedeck/rear/WidgetWaker$$ExternalSyntheticLambda1;->f$2:Lcom/drivedeck/rear/Shizuku$Result;

    invoke-virtual {v0, v1, v2}, Lcom/drivedeck/rear/WidgetWaker;->lambda$wake$0$com-drivedeck-rear-WidgetWaker(ILcom/drivedeck/rear/Shizuku$Result;)V

    return-void
.end method
