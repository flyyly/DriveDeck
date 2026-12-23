.class Lcom/drivedeck/rear/Panel$15;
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

.field final synthetic val$catalog:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/drivedeck/rear/Panel;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2776
    iput-object p2, p0, Lcom/drivedeck/rear/Panel$15;->val$catalog:Ljava/util/List;

    iput-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2778
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/Panel;->carPicker:Landroid/widget/Spinner;

    if-eq p1, p2, :cond_0

    return-void

    .line 2779
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p1, p1, Lcom/drivedeck/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    iget-object p2, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p2}, Lcom/drivedeck/rear/Panel;->carKey()Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p4}, Lcom/drivedeck/rear/Panel;->defaultCar()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2780
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$15;->val$catalog:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p3, p2, :cond_3

    .line 2781
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1}, Lcom/drivedeck/rear/Panel;->showPaints(Lcom/drivedeck/rear/CarCatalog$Model;Ljava/lang/String;)V

    .line 2782
    const-string p2, "custom"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 2783
    :cond_1
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1}, Lcom/drivedeck/rear/Panel;->carFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    const/16 p2, 0x29

    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Panel;->pick(I)V

    return-void

    .line 2784
    :cond_2
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Panel;->pickCar(Ljava/lang/String;)V

    .line 2785
    return-void

    .line 2787
    :cond_3
    iget-object p2, p0, Lcom/drivedeck/rear/Panel$15;->val$catalog:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/drivedeck/rear/CarCatalog$Model;

    .line 2788
    iget-object p3, p2, Lcom/drivedeck/rear/CarCatalog$Model;->code:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "/"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4

    return-void

    .line 2790
    :cond_4
    iget-object p3, p2, Lcom/drivedeck/rear/CarCatalog$Model;->paints:Ljava/util/List;

    const/4 p5, 0x0

    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/drivedeck/rear/CarCatalog$Paint;

    iget-object p3, p3, Lcom/drivedeck/rear/CarCatalog$Paint;->code:Ljava/lang/String;

    .line 2791
    const/16 p5, 0x2f

    invoke-virtual {p1, p5}, Ljava/lang/String;->indexOf(I)I

    move-result p5

    .line 2792
    if-lez p5, :cond_6

    iget-object v0, p2, Lcom/drivedeck/rear/CarCatalog$Model;->paints:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/drivedeck/rear/CarCatalog$Paint;

    iget-object v2, v1, Lcom/drivedeck/rear/CarCatalog$Paint;->code:Ljava/lang/String;

    add-int/lit8 v3, p5, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object p3, v1, Lcom/drivedeck/rear/CarCatalog$Paint;->code:Ljava/lang/String;

    goto :goto_0

    .line 2793
    :cond_6
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p5, p2, Lcom/drivedeck/rear/CarCatalog$Model;->code:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p2, p5}, Lcom/drivedeck/rear/Panel;->showPaints(Lcom/drivedeck/rear/CarCatalog$Model;Ljava/lang/String;)V

    .line 2794
    iget-object p1, p0, Lcom/drivedeck/rear/Panel$15;->this$0:Lcom/drivedeck/rear/Panel;

    iget-object p2, p2, Lcom/drivedeck/rear/CarCatalog$Model;->code:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/drivedeck/rear/Panel;->pickCar(Ljava/lang/String;)V

    .line 2795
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

    .line 2796
    return-void
.end method
