.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;

.field public final synthetic f$1:Lcom/drivedeck/rear/ShellDisplay;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/content/ComponentName;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/ShellDisplay;Ljava/lang/String;ZLjava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$0:Lcom/drivedeck/rear/Panel;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$1:Lcom/drivedeck/rear/ShellDisplay;

    iput-object p3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$3:Z

    iput-object p5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$5:Landroid/content/ComponentName;

    iput-object p7, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$7:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$0:Lcom/drivedeck/rear/Panel;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$1:Lcom/drivedeck/rear/ShellDisplay;

    iget-object v2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$3:Z

    iget-object v4, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$5:Landroid/content/ComponentName;

    iget-object v6, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda31;->f$7:Ljava/lang/String;

    invoke-virtual/range {v0 .. v7}, Lcom/drivedeck/rear/Panel;->lambda$launch$120$com-drivedeck-rear-Panel(Lcom/drivedeck/rear/ShellDisplay;Ljava/lang/String;ZLjava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
