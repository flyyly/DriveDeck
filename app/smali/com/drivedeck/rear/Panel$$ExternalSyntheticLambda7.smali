.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:F

.field public final synthetic f$4:F


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;IJFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$0:Lcom/drivedeck/rear/Panel;

    iput p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$1:I

    iput-wide p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$2:J

    iput p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$3:F

    iput p6, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$4:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$0:Lcom/drivedeck/rear/Panel;

    iget v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$1:I

    iget-wide v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$2:J

    iget v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$3:F

    iget v5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda7;->f$4:F

    invoke-virtual/range {v0 .. v5}, Lcom/drivedeck/rear/Panel;->lambda$touch$125$com-drivedeck-rear-Panel(IJFF)V

    return-void
.end method
