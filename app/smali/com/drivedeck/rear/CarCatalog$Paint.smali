.class final Lcom/drivedeck/rear/CarCatalog$Paint;
.super Ljava/lang/Object;
.source "CarCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CarCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Paint"
.end annotation


# instance fields
.field final code:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CarCatalog$Paint;->code:Ljava/lang/String;

    iput-object p2, p0, Lcom/drivedeck/rear/CarCatalog$Paint;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/drivedeck/rear/CarCatalog$Paint;->url:Ljava/lang/String;

    return-void
.end method
