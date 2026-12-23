.class public final Lcom/drivedeck/license/UpdateRequiredException;
.super Ljava/lang/Exception;
.source "UpdateRequiredException.java"


# instance fields
.field public final policy:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/license/UpdateRequiredException;->policy:Lorg/json/JSONObject;

    return-void
.end method
