.class public final synthetic Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/WidgetWaker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:[Ljava/lang/String;

.field public final synthetic f$4:Lcom/like/rear/ShellDisplay$Codes;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/WidgetWaker;IZ[Ljava/lang/String;Lcom/like/rear/ShellDisplay$Codes;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$0:Lcom/like/rear/WidgetWaker;

    iput p2, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$1:I

    iput-boolean p3, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$2:Z

    iput-object p4, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$3:[Ljava/lang/String;

    iput-object p5, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$4:Lcom/like/rear/ShellDisplay$Codes;

    iput-object p6, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$0:Lcom/like/rear/WidgetWaker;

    iget v1, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$1:I

    iget-boolean v2, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$2:Z

    iget-object v3, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$3:[Ljava/lang/String;

    iget-object v4, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$4:Lcom/like/rear/ShellDisplay$Codes;

    iget-object v5, p0, Lcom/like/rear/WidgetWaker$$ExternalSyntheticLambda3;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/like/rear/WidgetWaker;->lambda$wake$2$com-like-rear-WidgetWaker(IZ[Ljava/lang/String;Lcom/like/rear/ShellDisplay$Codes;Ljava/lang/String;)V

    return-void
.end method
