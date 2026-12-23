.class final Lcom/drivedeck/rear/Ui$Choice;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Choice"
.end annotation


# instance fields
.field final click:Ljava/util/function/BooleanSupplier;

.field final label:Ljava/lang/String;

.field final style:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/util/function/BooleanSupplier;)V
    .locals 0

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/Ui$Choice;->label:Ljava/lang/String;

    iput p2, p0, Lcom/drivedeck/rear/Ui$Choice;->style:I

    iput-object p3, p0, Lcom/drivedeck/rear/Ui$Choice;->click:Ljava/util/function/BooleanSupplier;

    return-void
.end method

.method static close(Ljava/lang/String;)Lcom/drivedeck/rear/Ui$Choice;
    .locals 3

    .line 304
    new-instance v0, Lcom/drivedeck/rear/Ui$Choice;

    new-instance v1, Lcom/drivedeck/rear/Ui$Choice$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/drivedeck/rear/Ui$Choice$$ExternalSyntheticLambda0;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Lcom/drivedeck/rear/Ui$Choice;-><init>(Ljava/lang/String;ILjava/util/function/BooleanSupplier;)V

    return-object v0
.end method

.method static synthetic lambda$close$0()Z
    .locals 1

    .line 304
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$of$1(Ljava/lang/Runnable;)Z
    .locals 0

    .line 305
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static of(Ljava/lang/String;ILjava/lang/Runnable;)Lcom/drivedeck/rear/Ui$Choice;
    .locals 2

    .line 305
    new-instance v0, Lcom/drivedeck/rear/Ui$Choice;

    new-instance v1, Lcom/drivedeck/rear/Ui$Choice$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lcom/drivedeck/rear/Ui$Choice$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {v0, p0, p1, v1}, Lcom/drivedeck/rear/Ui$Choice;-><init>(Ljava/lang/String;ILjava/util/function/BooleanSupplier;)V

    return-object v0
.end method
