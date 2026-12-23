.class final Lcom/drivedeck/rear/CarWidgetTouchGate;
.super Ljava/lang/Object;
.source "CarWidgetTouchGate.java"


# static fields
.field static final WINDOW_MS:J = 0x7530L


# instance fields
.field private limit:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method allows(JZZZ)Z
    .locals 0

    .line 10
    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    if-nez p5, :cond_1

    iget-wide p3, p0, Lcom/drivedeck/rear/CarWidgetTouchGate;->limit:J

    cmp-long p1, p3, p1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 11
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 10
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/CarWidgetTouchGate;->disable()V

    const/4 p1, 0x0

    return p1
.end method

.method disable()V
    .locals 2

    .line 8
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/drivedeck/rear/CarWidgetTouchGate;->limit:J

    return-void
.end method

.method enable(J)V
    .locals 2

    .line 7
    const-wide/16 v0, 0x7530

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/drivedeck/rear/CarWidgetTouchGate;->limit:J

    return-void
.end method
