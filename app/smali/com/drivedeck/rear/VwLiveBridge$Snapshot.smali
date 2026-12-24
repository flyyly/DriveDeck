.class final Lcom/drivedeck/rear/VwLiveBridge$Snapshot;
.super Ljava/lang/Object;
.source "VwLiveBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/VwLiveBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final available:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final data:Lorg/json/JSONObject;

.field final display:I

.field final time:J


# direct methods
.method constructor <init>(ILorg/json/JSONObject;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->time:J

    .line 36
    iput p1, p0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->display:I

    iput-object p2, p0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->data:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/drivedeck/rear/VwLiveBridge$Snapshot;->available:Ljava/util/Map;

    return-void
.end method
