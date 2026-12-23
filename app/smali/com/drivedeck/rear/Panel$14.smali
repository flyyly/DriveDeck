.class Lcom/drivedeck/rear/Panel$14;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/drivedeck/rear/Panel;->buildStaticBox()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/drivedeck/rear/Panel;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2561
    iput-object p1, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2563
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/Panel;->paintPicker:Landroid/widget/Spinner;

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->shownModel:Lcom/drivedeck/rear/CarCatalog$Model;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->shownModel:Lcom/drivedeck/rear/CarCatalog$Model;

    iget-object p1, p1, Lcom/drivedeck/rear/CarCatalog$Model;->paints:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_0

    .line 2564
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->shownModel:Lcom/drivedeck/rear/CarCatalog$Model;

    iget-object p1, p1, Lcom/drivedeck/rear/CarCatalog$Model;->code:Ljava/lang/String;

    iget-object p2, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/Panel;->shownModel:Lcom/drivedeck/rear/CarCatalog$Model;

    iget-object p2, p2, Lcom/drivedeck/rear/CarCatalog$Model;->paints:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/drivedeck/rear/CarCatalog$Paint;

    iget-object p2, p2, Lcom/drivedeck/rear/CarCatalog$Paint;->code:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "/"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2565
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    iget-object p3, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p3}, Lcom/drivedeck/rear/Panel;->carKey()Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p4}, Lcom/drivedeck/rear/Panel;->defaultCar()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p2, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/drivedeck/rear/Panel$14;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p2, p1}, Lcom/drivedeck/rear/Panel;->pickCar(Ljava/lang/String;)V

    .line 2566
    :cond_1
    return-void

    .line 2563
    :cond_2
    :goto_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 2567
    return-void
.end method
