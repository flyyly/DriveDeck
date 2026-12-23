.class public final synthetic Lcom/drivedeck/license/PhoneHooks$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:C


# direct methods
.method public synthetic constructor <init>(C)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Lcom/drivedeck/license/PhoneHooks$$ExternalSyntheticLambda0;->f$0:C

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 1

    .line 0
    iget-char v0, p0, Lcom/drivedeck/license/PhoneHooks$$ExternalSyntheticLambda0;->f$0:C

    invoke-static {v0, p1}, Lcom/drivedeck/license/PhoneHooks;->lambda$normalizeSerial$0(CI)Z

    move-result p1

    return p1
.end method
