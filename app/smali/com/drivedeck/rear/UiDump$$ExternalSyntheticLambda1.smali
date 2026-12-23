.class public final synthetic Lcom/drivedeck/rear/UiDump$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Landroid/view/accessibility/AccessibilityWindowInfo;

    check-cast p2, Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-static {p1, p2}, Lcom/drivedeck/rear/UiDump;->lambda$roots$2(Landroid/view/accessibility/AccessibilityWindowInfo;Landroid/view/accessibility/AccessibilityWindowInfo;)I

    move-result p1

    return p1
.end method
