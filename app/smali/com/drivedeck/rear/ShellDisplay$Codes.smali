.class final Lcom/drivedeck/rear/ShellDisplay$Codes;
.super Ljava/lang/Object;
.source "ShellDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/ShellDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Codes"
.end annotation


# instance fields
.field final create:I

.field final release:I

.field final surface:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/drivedeck/rear/ShellDisplay$Codes;->create:I

    iput p2, p0, Lcom/drivedeck/rear/ShellDisplay$Codes;->surface:I

    iput p3, p0, Lcom/drivedeck/rear/ShellDisplay$Codes;->release:I

    return-void
.end method
