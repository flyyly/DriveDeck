.class public final synthetic Lcom/like/rear/BackgroundPicker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/like/rear/BackgroundPicker;


# direct methods
.method public synthetic constructor <init>(Lcom/like/rear/BackgroundPicker;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/like/rear/BackgroundPicker$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/BackgroundPicker;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/like/rear/BackgroundPicker$$ExternalSyntheticLambda0;->f$0:Lcom/like/rear/BackgroundPicker;

    invoke-virtual {v0}, Lcom/like/rear/BackgroundPicker;->dismiss()V

    return-void
.end method
