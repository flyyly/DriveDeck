.class public final synthetic Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda124;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/text/Collator;

.field public final synthetic f$1:Landroid/content/pm/PackageManager;


# direct methods
.method public synthetic constructor <init>(Ljava/text/Collator;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda124;->f$0:Ljava/text/Collator;

    iput-object p2, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda124;->f$1:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda124;->f$0:Ljava/text/Collator;

    iget-object v1, p0, Lcom/drivedeck/rear/Panel$$ExternalSyntheticLambda124;->f$1:Landroid/content/pm/PackageManager;

    check-cast p1, Landroid/content/pm/ResolveInfo;

    check-cast p2, Landroid/content/pm/ResolveInfo;

    invoke-static {v0, v1, p1, p2}, Lcom/drivedeck/rear/Panel;->lambda$pickCastApp$72(Ljava/text/Collator;Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Landroid/content/pm/ResolveInfo;)I

    move-result p1

    return p1
.end method
