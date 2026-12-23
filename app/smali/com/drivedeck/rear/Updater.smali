.class final Lcom/drivedeck/rear/Updater;
.super Ljava/lang/Object;
.source "Updater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Updater$Crystal;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "https://disabled.invalid"

.field private static final ENDPOINT:Ljava/lang/String; = "https://disabled.invalid/api/license/linx/update-check?version_code="


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check(Landroid/app/Activity;Lcom/drivedeck/rear/Ui;Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 47
    new-instance v0, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {p0, p1, p2, v0}, Lcom/drivedeck/rear/Updater;->check(Landroid/app/Activity;Lcom/drivedeck/rear/Ui;Ljava/util/concurrent/ExecutorService;Ljava/lang/Runnable;)V

    .line 48
    return-void
.end method

.method static check(Landroid/app/Activity;Lcom/drivedeck/rear/Ui;Ljava/util/concurrent/ExecutorService;Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method private static fetch(I)Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$check$0()V
    .locals 0

    .line 47
    return-void
.end method

.method static synthetic lambda$check$1(Landroid/app/Activity;ZLjava/lang/Runnable;Lcom/drivedeck/rear/Ui;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 64
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 66
    :cond_1
    move-object v1, p0

    move-object v2, p3

    move v3, p1

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-static/range {v1 .. v8}, Lcom/drivedeck/rear/Updater;->show(Landroid/app/Activity;Lcom/drivedeck/rear/Ui;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    return-void

    .line 64
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$check$2(ILandroid/app/Activity;Ljava/lang/Runnable;Lcom/drivedeck/rear/Ui;Ljava/lang/String;)V
    .locals 13

    .line 54
    invoke-static {p0}, Lcom/drivedeck/rear/Updater;->fetch(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 55
    if-nez v0, :cond_0

    return-void

    .line 56
    :cond_0
    const-string v1, "required"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 57
    const-string v1, "update_available"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 58
    if-nez v5, :cond_1

    if-nez v1, :cond_1

    return-void

    .line 59
    :cond_1
    const-string v1, "latest_name"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 60
    const-string v1, "release_notes"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 61
    const-string v1, "title"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 62
    const-string v1, "download_url"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 63
    new-instance v0, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda5;

    move-object v3, v0

    move-object v4, p1

    move-object v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-direct/range {v3 .. v12}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;ZLjava/lang/Runnable;Lcom/drivedeck/rear/Ui;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, p1

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 68
    return-void
.end method

.method static synthetic lambda$show$3(Lcom/drivedeck/rear/Ui;Landroid/widget/ScrollView;)V
    .locals 1

    .line 150
    const/high16 v0, 0x435c0000    # 220.0f

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result p0

    .line 151
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    if-le v0, p0, :cond_0

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1}, Landroid/widget/ScrollView;->requestLayout()V

    .line 152
    :cond_0
    return-void
.end method

.method static synthetic lambda$show$4(ZLandroid/app/Dialog;Landroid/app/Activity;)V
    .locals 0

    .line 161
    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p2}, Landroid/app/Activity;->finishAffinity()V

    goto :goto_0

    .line 162
    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 163
    :goto_0
    return-void
.end method

.method static synthetic lambda$show$5(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;)V
    .locals 0

    .line 167
    invoke-static {p0, p1}, Lcom/drivedeck/rear/Updater;->open(Landroid/app/Activity;Ljava/lang/String;)V

    .line 168
    if-nez p2, :cond_0

    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    .line 169
    :cond_0
    return-void
.end method

.method static synthetic lambda$show$6(Landroid/app/Activity;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 178
    const/4 p3, 0x4

    if-ne p2, p3, :cond_0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    const/4 p0, 0x1

    return p0

    .line 179
    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 195
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 196
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 197
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 198
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 199
    return-void
.end method

.method private static show(Landroid/app/Activity;Lcom/drivedeck/rear/Ui;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16

    .line 108
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p7

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    move v6, v4

    .line 109
    :goto_0
    new-instance v7, Landroid/app/Dialog;

    invoke-direct {v7, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v7, v5}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 112
    invoke-virtual/range {p1 .. p1}, Lcom/drivedeck/rear/Ui;->col()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 113
    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {v1, v9}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v10

    const/high16 v11, 0x41c00000    # 24.0f

    invoke-virtual {v1, v11}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v1, v9}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v9

    const/high16 v12, 0x41a00000    # 20.0f

    invoke-virtual {v1, v12}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v12

    invoke-virtual {v8, v10, v11, v9, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 114
    const v9, -0xd9d9d7

    const/high16 v10, 0x40c00000    # 6.0f

    const v11, -0xf2f2f2

    invoke-virtual {v1, v11, v9, v10}, Lcom/drivedeck/rear/Ui;->round(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 117
    invoke-virtual/range {p1 .. p1}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 118
    new-instance v10, Lcom/drivedeck/rear/Updater$Crystal;

    const/high16 v11, 0x41100000    # 9.0f

    invoke-virtual {v1, v11}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v11

    invoke-direct {v10, v0, v11}, Lcom/drivedeck/rear/Updater$Crystal;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    if-eqz v2, :cond_1

    const-string v10, "FORCE UPDATE"

    goto :goto_1

    :cond_1
    const-string v10, "UPDATE"

    :goto_1
    const/high16 v11, 0x41300000    # 11.0f

    const v12, -0x1fcfd5

    invoke-virtual {v1, v10, v11, v12}, Lcom/drivedeck/rear/Ui;->mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 120
    const/16 v11, 0xa

    invoke-virtual {v1, v9, v10, v11}, Lcom/drivedeck/rear/Ui;->addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 121
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    if-eqz p5, :cond_2

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    .line 125
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    if-eqz v2, :cond_3

    const-string v9, "\u9700\u8981\u66f4\u65b0\u540e\u7ee7\u7eed"

    goto :goto_2

    :cond_3
    const-string v9, "\u6709\u65b0\u7248\u672c"

    .line 126
    :goto_2
    const/high16 v10, 0x41b00000    # 22.0f

    const v12, -0x121217

    invoke-virtual {v1, v9, v10, v12}, Lcom/drivedeck/rear/Ui;->bold(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0xe

    invoke-virtual {v1, v8, v9, v10}, Lcom/drivedeck/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 129
    invoke-virtual/range {p1 .. p1}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 130
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    const-string v13, "?"

    if-eqz v10, :cond_4

    move-object v10, v13

    goto :goto_3

    :cond_4
    move-object/from16 v10, p3

    :goto_3
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "v"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const v14, -0xa7a7a3

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v1, v10, v5, v14}, Lcom/drivedeck/rear/Ui;->mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    const-string v10, "\u2192"

    const v14, -0x72726e

    invoke-virtual {v1, v10, v5, v14}, Lcom/drivedeck/rear/Ui;->mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v9, v5, v11}, Lcom/drivedeck/rear/Ui;->addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 132
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_4

    :cond_5
    move-object/from16 v13, p4

    :goto_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v1, v5, v10, v12}, Lcom/drivedeck/rear/Ui;->mono(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v9, v5, v11}, Lcom/drivedeck/rear/Ui;->addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 133
    const/16 v5, 0x8

    invoke-virtual {v1, v8, v9, v5}, Lcom/drivedeck/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 136
    const/4 v5, 0x2

    const/4 v9, -0x2

    if-eqz p6, :cond_6

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_6

    .line 137
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11, v10, v14}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 138
    const/4 v11, 0x0

    const v12, 0x3faccccd    # 1.35f

    invoke-virtual {v10, v11, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 139
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 140
    invoke-virtual {v11, v5}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 141
    invoke-virtual {v11, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 142
    invoke-virtual {v11, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 143
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v10, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 144
    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v1, v12}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 145
    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v1, v12}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 147
    invoke-virtual {v8, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-virtual {v11}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iput v9, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 149
    new-instance v10, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda0;

    invoke-direct {v10, v1, v11}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/Ui;Landroid/widget/ScrollView;)V

    invoke-virtual {v11, v10}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 153
    goto :goto_6

    .line 154
    :cond_6
    if-eqz v2, :cond_7

    const-string v11, "\u5f53\u524d\u7248\u672c\u5df2\u505c\u6b62\u670d\u52a1\uff0c\u8bf7\u66f4\u65b0\u540e\u7ee7\u7eed\u4f7f\u7528\u3002"

    goto :goto_5

    :cond_7
    const-string v11, "\u5efa\u8bae\u66f4\u65b0\u5230\u6700\u65b0\u7248\u672c\u3002"

    :goto_5
    invoke-virtual {v1, v11, v10, v14}, Lcom/drivedeck/rear/Ui;->text(Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x10

    invoke-virtual {v1, v8, v10, v11}, Lcom/drivedeck/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 158
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/drivedeck/rear/Ui;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 159
    const v11, 0x800015

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 160
    if-eqz v2, :cond_8

    const-string v11, "\u9000\u51fa"

    goto :goto_7

    :cond_8
    const-string v11, "\u4ee5\u540e"

    :goto_7
    xor-int/lit8 v12, v6, 0x1

    new-instance v13, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda1;

    invoke-direct {v13, v2, v7, v0}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda1;-><init>(ZLandroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {v1, v11, v12, v13}, Lcom/drivedeck/rear/Ui;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v11

    .line 164
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    if-eqz v6, :cond_a

    .line 166
    if-eqz v2, :cond_9

    const-string v6, "\u7acb\u5373\u66f4\u65b0"

    goto :goto_8

    :cond_9
    const-string v6, "\u66f4\u65b0"

    :goto_8
    new-instance v11, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda2;

    invoke-direct {v11, v0, v3, v2, v7}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v6, v3, v11}, Lcom/drivedeck/rear/Ui;->button(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    .line 170
    const/16 v6, 0xc

    invoke-virtual {v1, v10, v3, v6}, Lcom/drivedeck/rear/Ui;->addH(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 172
    :cond_a
    const/16 v3, 0x16

    invoke-virtual {v1, v8, v10, v3}, Lcom/drivedeck/rear/Ui;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 174
    invoke-virtual {v7, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 175
    xor-int/lit8 v3, v2, 0x1

    invoke-virtual {v7, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 176
    xor-int/lit8 v3, v2, 0x1

    invoke-virtual {v7, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 177
    if-eqz v2, :cond_b

    new-instance v3, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lcom/drivedeck/rear/Updater$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v7, v3}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 182
    :cond_b
    invoke-virtual {v7}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    .line 183
    if-eqz v3, :cond_d

    .line 184
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 186
    const/high16 v4, 0x42400000    # 48.0f

    invoke-virtual {v1, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v4

    sub-int/2addr v0, v4

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-virtual {v1, v4}, Lcom/drivedeck/rear/Ui;->dp(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v3, v0, v9}, Landroid/view/Window;->setLayout(II)V

    .line 187
    if-eqz v2, :cond_c

    const v0, 0x3f51eb85    # 0.82f

    goto :goto_9

    :cond_c
    const v0, 0x3f2e147b    # 0.68f

    :goto_9
    invoke-virtual {v3, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 188
    invoke-virtual {v3, v5}, Landroid/view/Window;->addFlags(I)V

    .line 190
    :cond_d
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 191
    return-void
.end method

.method private static versionCode(Landroid/app/Activity;)I
    .locals 2

    .line 94
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    long-to-int p0, v0

    return p0

    .line 96
    :catch_0
    move-exception p0

    return v0
.end method

.method private static versionName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    .line 100
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 101
    :catch_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method
