.class final Lcom/drivedeck/rear/PresetStore$Preset;
.super Ljava/lang/Object;
.source "PresetStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/drivedeck/rear/PresetStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Preset"
.end annotation


# instance fields
.field final acknowledge:Lorg/json/JSONArray;

.field final activity:Ljava/lang/String;

.field final builtIn:Z

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final pkg:Ljava/lang/String;

.field final rules:Ljava/lang/String;

.field final view:Lcom/drivedeck/rear/PresetStore$View;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;Z)V
    .locals 9

    .line 90
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/drivedeck/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/drivedeck/rear/PresetStore$View;)V

    .line 91
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/drivedeck/rear/PresetStore$View;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p8, p0, Lcom/drivedeck/rear/PresetStore$Preset;->view:Lcom/drivedeck/rear/PresetStore$View;

    .line 95
    iput-object p1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->id:Ljava/lang/String;

    .line 96
    iput-object p2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->name:Ljava/lang/String;

    .line 97
    iput-object p3, p0, Lcom/drivedeck/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    .line 98
    if-nez p4, :cond_0

    const-string p4, ""

    :cond_0
    iput-object p4, p0, Lcom/drivedeck/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    .line 99
    if-eqz p5, :cond_1

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p5, 0x0

    :cond_2
    iput-object p5, p0, Lcom/drivedeck/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    .line 100
    if-nez p6, :cond_3

    new-instance p6, Lorg/json/JSONArray;

    invoke-direct {p6}, Lorg/json/JSONArray;-><init>()V

    :cond_3
    iput-object p6, p0, Lcom/drivedeck/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    .line 101
    iput-boolean p7, p0, Lcom/drivedeck/rear/PresetStore$Preset;->builtIn:Z

    .line 102
    return-void
.end method


# virtual methods
.method toJson()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 107
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->id:Ljava/lang/String;

    .line 108
    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "name"

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "package"

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "activity"

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    .line 109
    const-string v2, "acknowledge"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "builtIn"

    iget-boolean v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->builtIn:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 110
    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "rules"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    :cond_0
    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->view:Lcom/drivedeck/rear/PresetStore$View;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->view:Lcom/drivedeck/rear/PresetStore$View;

    invoke-virtual {v1}, Lcom/drivedeck/rear/PresetStore$View;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "view"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    :cond_1
    return-object v0
.end method

.method with(Lcom/drivedeck/rear/PresetStore$View;)Lcom/drivedeck/rear/PresetStore$Preset;
    .locals 10

    .line 104
    new-instance v9, Lcom/drivedeck/rear/PresetStore$Preset;

    iget-object v1, p0, Lcom/drivedeck/rear/PresetStore$Preset;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/drivedeck/rear/PresetStore$Preset;->name:Ljava/lang/String;

    iget-object v3, p0, Lcom/drivedeck/rear/PresetStore$Preset;->pkg:Ljava/lang/String;

    iget-object v4, p0, Lcom/drivedeck/rear/PresetStore$Preset;->activity:Ljava/lang/String;

    iget-object v5, p0, Lcom/drivedeck/rear/PresetStore$Preset;->rules:Ljava/lang/String;

    iget-object v6, p0, Lcom/drivedeck/rear/PresetStore$Preset;->acknowledge:Lorg/json/JSONArray;

    iget-boolean v7, p0, Lcom/drivedeck/rear/PresetStore$Preset;->builtIn:Z

    move-object v0, v9

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, Lcom/drivedeck/rear/PresetStore$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;ZLcom/drivedeck/rear/PresetStore$View;)V

    return-object v9
.end method
