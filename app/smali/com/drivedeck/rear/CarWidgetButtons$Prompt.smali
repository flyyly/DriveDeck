.class final Lcom/drivedeck/rear/CarWidgetButtons$Prompt;
.super Ljava/lang/Object;
.source "CarWidgetButtons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/CarWidgetButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Prompt"
.end annotation


# instance fields
.field final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/drivedeck/rear/CarWidgetButtons$Prompt;->title:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/drivedeck/rear/CarWidgetButtons$Prompt-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/CarWidgetButtons$Prompt;-><init>(Ljava/lang/String;)V

    return-void
.end method
