.class final Lcom/drivedeck/rear/ControlPager$Feedback;
.super Ljava/lang/Object;
.source "ControlPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/ControlPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Feedback"
.end annotation


# instance fields
.field final message:Ljava/lang/String;

.field final phase:Ljava/lang/String;

.field final time:J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/ControlPager$Feedback;->time:J

    .line 121
    iput-object p1, p0, Lcom/drivedeck/rear/ControlPager$Feedback;->phase:Ljava/lang/String;

    iput-object p2, p0, Lcom/drivedeck/rear/ControlPager$Feedback;->message:Ljava/lang/String;

    return-void
.end method
