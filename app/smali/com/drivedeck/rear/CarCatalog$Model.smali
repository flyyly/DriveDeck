.class final Lcom/drivedeck/rear/CarCatalog$Model;
.super Ljava/lang/Object;
.source "CarCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CarCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Model"
.end annotation


# instance fields
.field final code:Ljava/lang/String;

.field final facesLeft:Z

.field final name:Ljava/lang/String;

.field final paints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/drivedeck/rear/CarCatalog$Paint;",
            ">;"
        }
    .end annotation
.end field

.field final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/CarCatalog$Model;->paints:Ljava/util/List;

    .line 37
    iput-object p1, p0, Lcom/drivedeck/rear/CarCatalog$Model;->code:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/drivedeck/rear/CarCatalog$Model;->name:Ljava/lang/String;

    .line 39
    iput-boolean p3, p0, Lcom/drivedeck/rear/CarCatalog$Model;->facesLeft:Z

    .line 40
    iput-object p4, p0, Lcom/drivedeck/rear/CarCatalog$Model;->pkg:Ljava/lang/String;

    .line 41
    return-void
.end method
