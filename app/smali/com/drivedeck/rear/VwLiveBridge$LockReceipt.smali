.class final Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;
.super Ljava/lang/Object;
.source "VwLiveBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/VwLiveBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LockReceipt"
.end annotation


# instance fields
.field final time:J

.field final unlocked:Z


# direct methods
.method constructor <init>(Z)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;->time:J

    .line 27
    iput-boolean p1, p0, Lcom/drivedeck/rear/VwLiveBridge$LockReceipt;->unlocked:Z

    return-void
.end method
