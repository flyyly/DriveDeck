.class final Lcom/drivedeck/rear/Shizuku$Result;
.super Ljava/lang/Object;
.source "Shizuku.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Shizuku;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final code:I

.field final out:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    iput-object p2, p0, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method ok()Z
    .locals 2

    .line 136
    iget v0, p0, Lcom/drivedeck/rear/Shizuku$Result;->code:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v1, "OK:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
