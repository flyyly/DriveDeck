.class public final synthetic Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/drivedeck/rear/BackgroundPicker$Listener;


# instance fields
.field public final synthetic f$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda8;->f$0:Lcom/drivedeck/rear/Panel;

    return-void
.end method


# virtual methods
.method public final selected(Lcom/drivedeck/rear/SideBackground;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/StaticView$$ExternalSyntheticLambda8;->f$0:Lcom/drivedeck/rear/Panel;

    invoke-static {v0, p1}, Lcom/drivedeck/rear/StaticView;->lambda$new$6(Lcom/drivedeck/rear/Panel;Lcom/drivedeck/rear/SideBackground;)V

    return-void
.end method
