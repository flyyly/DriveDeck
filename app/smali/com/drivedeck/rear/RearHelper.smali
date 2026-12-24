.class public Lcom/drivedeck/rear/RearHelper;
.super Ljava/lang/Object;
.source "RearHelper.java"


# static fields
.field private static final LYNK:Ljava/lang/String; = "com.lynkco.customer"

.field private static atm:Ljava/lang/Object;

.field private static moveRoot:Ljava/lang/reflect/Method;

.field private static rootTasks:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static debugActivity(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->initAtm()V

    .line 94
    sget-object v0, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 95
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 96
    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-ne v3, p0, :cond_0

    const-string v3, "visible"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 97
    :cond_1
    const-string v3, "topActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 98
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 99
    :cond_2
    goto :goto_0

    .line 100
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u672a\u627e\u5230\u524d\u53f0\u9875\u9762"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static displayExists(I)Z
    .locals 5

    .line 114
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 115
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getDisplayInfo"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 116
    :catchall_0
    move-exception p0

    return v0
.end method

.method private static initAtm()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    sget-object v0, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    .line 84
    :cond_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "activity_task"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 85
    const-string v1, "android.app.IActivityTaskManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v3, Landroid/os/IBinder;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    .line 86
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 87
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-string v2, "getAllRootTaskInfos"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    .line 88
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "moveRootTaskToDisplay"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/RearHelper;->moveRoot:Ljava/lang/reflect/Method;

    .line 89
    return-void
.end method

.method private static keep(ILjava/lang/String;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 197
    move/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    if-le v0, v2, :cond_18

    .line 198
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->initAtm()V

    .line 199
    nop

    .line 200
    const/4 v3, 0x0

    move v6, v3

    move v7, v6

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    .line 202
    :goto_0
    if-eqz v6, :cond_0

    const-wide/16 v14, 0x12c

    goto :goto_1

    :cond_0
    const-wide/16 v14, 0x2bc

    :goto_1
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 203
    invoke-static/range {p0 .. p0}, Lcom/drivedeck/rear/RearHelper;->displayExists(I)Z

    move-result v14

    if-nez v14, :cond_1

    return-void

    .line 204
    :cond_1
    nop

    .line 205
    nop

    .line 206
    sget-object v14, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v15, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v14, v15, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v16, v3

    move/from16 v18, v16

    const/4 v15, -0x1

    const/16 v17, -0x1

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 207
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 208
    const-string v4, "topActivity"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    .line 209
    if-eqz v4, :cond_6

    const-string v5, "userId"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    if-eqz v5, :cond_2

    move-object/from16 v22, v2

    goto :goto_4

    .line 210
    :cond_2
    const-string v5, "displayId"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    .line 211
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 212
    move-object/from16 v22, v2

    const-string v2, "taskId"

    if-ne v5, v0, :cond_4

    if-eqz v4, :cond_3

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    move v15, v2

    goto :goto_3

    :cond_3
    const/16 v16, 0x1

    goto :goto_3

    .line 213
    :cond_4
    if-nez v5, :cond_5

    if-eqz v4, :cond_5

    .line 214
    invoke-virtual {v3, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 215
    const-string v4, "visible"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    or-int v3, v18, v3

    move/from16 v17, v2

    move/from16 v18, v3

    .line 217
    :cond_5
    :goto_3
    move-object/from16 v2, v22

    const/4 v3, 0x0

    goto :goto_2

    .line 209
    :cond_6
    move-object/from16 v22, v2

    .line 206
    :goto_4
    move-object/from16 v2, v22

    const/4 v3, 0x0

    goto :goto_2

    .line 218
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 219
    if-ltz v15, :cond_8

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    goto/16 :goto_0

    .line 220
    :cond_8
    if-eqz v16, :cond_9

    return-void

    .line 221
    :cond_9
    if-nez v7, :cond_a

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 222
    :cond_a
    const-string v4, "OK:closed"

    const-string v5, "LynkKeep"

    if-nez v6, :cond_e

    .line 223
    if-gez v17, :cond_d

    .line 225
    const-wide/16 v14, 0x0

    cmp-long v16, v10, v14

    if-nez v16, :cond_b

    move-wide v10, v2

    .line 226
    :cond_b
    sub-long/2addr v2, v10

    const-wide/16 v14, 0x7d0

    cmp-long v2, v2, v14

    if-gez v2, :cond_c

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 227
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ended"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 229
    return-void

    .line 231
    :cond_d
    nop

    .line 232
    nop

    .line 233
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " was opened on the main screen"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide v8, v2

    const/4 v6, 0x1

    .line 235
    :cond_e
    if-nez v18, :cond_17

    sub-long v14, v2, v8

    const-wide/16 v22, 0x5dc

    cmp-long v14, v14, v22

    if-gez v14, :cond_f

    const/4 v2, 0x0

    const-wide/16 v14, 0x0

    goto/16 :goto_7

    .line 236
    :cond_f
    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-nez v16, :cond_10

    move-wide v12, v2

    .line 237
    :cond_10
    sub-long/2addr v2, v12

    const-wide/16 v20, 0x320

    cmp-long v2, v2, v20

    if-gez v2, :cond_11

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 238
    :cond_11
    const-string v2, "com.lynkco.customer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 240
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "-f"

    const-string v12, "RearHelper lend"

    const-string v13, "pgrep"

    filled-new-array {v13, v3, v12}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 241
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v2

    if-nez v2, :cond_12

    move-wide v12, v14

    const/4 v2, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 243
    :cond_12
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/drivedeck/rear/RearHelper;->removeLynkTasks(I)V

    .line 244
    const-wide/16 v2, 0x9c4

    invoke-static {v2, v3}, Lcom/drivedeck/rear/RearHelper;->waitLynkDead(J)V

    .line 245
    const/4 v14, -0x1

    goto :goto_5

    .line 238
    :cond_13
    move/from16 v14, v17

    .line 247
    :goto_5
    if-ltz v14, :cond_14

    sget-object v2, Lcom/drivedeck/rear/RearHelper;->moveRoot:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    :cond_14
    if-ltz v14, :cond_15

    const-string v2, " moved back to "

    goto :goto_6

    :cond_15
    const-string v2, " to be started again on "

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-ltz v14, :cond_16

    const-string v4, "OK:returned"

    :cond_16
    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 250
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 251
    return-void

    .line 235
    :cond_17
    const/4 v2, 0x0

    const-wide/16 v14, 0x0

    :goto_7
    move v3, v2

    move-wide v12, v14

    const/4 v2, 0x1

    goto/16 :goto_0

    .line 197
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static launchVehicle(IZZ)V
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    move/from16 v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_15

    .line 282
    const-string v2, "android.os.ServiceManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 283
    const-string v4, "getService"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "activity_task"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 284
    const-string v3, "android.app.IActivityTaskManager$Stub"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v5, Landroid/os/IBinder;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 285
    const-string v6, "asInterface"

    invoke-virtual {v3, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 286
    const-string v3, "android.app.IActivityTaskManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 287
    const-string v4, "getAllRootTaskInfos"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 288
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    const-string v7, "moveRootTaskToDisplay"

    invoke-virtual {v3, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 289
    nop

    .line 290
    const-string v6, "taskId"

    const-string v7, "displayId"

    const-string v8, "LynkCoTabMainActivity"

    const-string v9, "topActivity"

    const-string v10, "LynkMove"

    const-string v11, "com.lynkco.customer"

    if-eqz p1, :cond_5

    .line 291
    new-array v12, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 292
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    .line 293
    invoke-virtual {v14, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v15

    invoke-virtual {v15, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/ComponentName;

    .line 294
    if-eqz v15, :cond_3

    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v15}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 295
    :cond_0
    invoke-virtual {v14, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    .line 296
    if-ne v5, v0, :cond_1

    .line 297
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reused virtual display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    return-void

    .line 300
    :cond_1
    if-nez v5, :cond_2

    .line 301
    invoke-virtual {v14, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reused existing vehicle task on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    return-void

    .line 305
    :cond_2
    const/4 v5, 0x0

    goto/16 :goto_0

    .line 294
    :cond_3
    :goto_1
    const/4 v5, 0x0

    goto/16 :goto_0

    .line 306
    :cond_4
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 308
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 309
    new-instance v5, Ljava/lang/ProcessBuilder;

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v20

    .line 310
    if-eqz p2, :cond_6

    const-string v14, "0x10800000"

    goto :goto_2

    :cond_6
    const-string v14, "0x10000000"

    :goto_2
    move-object/from16 v23, v14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/com.geely.lynkco.main.activity.LynkCoEntranceActivity"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v28

    const-string v17, "am"

    const-string v18, "start"

    const-string v19, "--display"

    const-string v21, "--activity-no-animation"

    const-string v22, "-f"

    const-string v24, "--ei"

    const-string v25, "CurrentIndex"

    const-string v26, "2"

    const-string v27, "-n"

    filled-new-array/range {v17 .. v28}, [Ljava/lang/String;

    move-result-object v14

    invoke-direct {v5, v14}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 311
    invoke-virtual {v5}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object v5

    .line 312
    invoke-virtual {v5}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v14

    .line 313
    nop

    .line 314
    nop

    .line 315
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cold launch on "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    const-wide/16 v18, 0x0

    move-wide/from16 v20, v18

    const/4 v1, 0x0

    const/4 v15, 0x0

    .line 317
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v22

    sub-long v22, v22, v12

    const-wide/16 v24, 0x1f40

    cmp-long v22, v22, v24

    if-gez v22, :cond_14

    .line 318
    nop

    .line 319
    move-object/from16 p2, v5

    move/from16 p1, v15

    const/4 v15, 0x0

    new-array v5, v15, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v16, v15

    move/from16 v22, v16

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 320
    move-object/from16 v24, v4

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 321
    move-object/from16 v25, v5

    invoke-virtual {v4, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ComponentName;

    .line 322
    if-eqz v5, :cond_b

    move-object/from16 v26, v9

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    move-object/from16 v27, v7

    goto/16 :goto_6

    .line 323
    :cond_7
    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v9

    .line 324
    nop

    .line 325
    if-nez v9, :cond_8

    move-object/from16 v27, v7

    const-string v7, "visible"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 326
    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v12

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Moved at "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 325
    :cond_8
    move-object/from16 v27, v7

    .line 328
    :cond_9
    if-ne v9, v0, :cond_a

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 329
    const/16 v22, 0x1

    .line 331
    :cond_a
    :goto_5
    move-object/from16 v4, v24

    move-object/from16 v5, v25

    move-object/from16 v9, v26

    move-object/from16 v7, v27

    const/4 v15, 0x0

    const/16 v16, 0x1

    goto/16 :goto_4

    .line 322
    :cond_b
    move-object/from16 v27, v7

    move-object/from16 v26, v9

    .line 319
    :goto_6
    move-object/from16 v4, v24

    move-object/from16 v5, v25

    move-object/from16 v9, v26

    move-object/from16 v7, v27

    const/4 v15, 0x0

    goto/16 :goto_4

    .line 333
    :cond_c
    move-object/from16 v24, v4

    move-object/from16 v27, v7

    move-object/from16 v26, v9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 334
    if-nez v16, :cond_f

    invoke-virtual {v14}, Ljava/lang/Process;->isAlive()Z

    move-result v7

    if-eqz v7, :cond_d

    goto :goto_7

    .line 335
    :cond_d
    cmp-long v7, v20, v18

    if-nez v7, :cond_e

    move-wide/from16 v20, v4

    goto :goto_8

    .line 336
    :cond_e
    sub-long v15, v4, v20

    const-wide/16 v28, 0x2bc

    cmp-long v7, v15, v28

    if-lez v7, :cond_10

    const/4 v7, 0x3

    if-ge v1, v7, :cond_10

    .line 337
    add-int/lit8 v1, v1, 0x1

    .line 338
    nop

    .line 339
    nop

    .line 340
    invoke-virtual/range {p2 .. p2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v7

    .line 341
    const-string v9, "Its page is gone, start again"

    invoke-static {v10, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide v12, v4

    move-object v14, v7

    move-wide/from16 v20, v18

    goto :goto_8

    .line 334
    :cond_f
    :goto_7
    move-wide/from16 v20, v18

    .line 343
    :cond_10
    :goto_8
    if-eqz v22, :cond_11

    const/4 v4, 0x1

    add-int/lit8 v15, p1, 0x1

    goto :goto_9

    :cond_11
    const/4 v4, 0x1

    const/4 v15, 0x0

    .line 344
    :goto_9
    const/16 v5, 0xa

    if-lt v15, v5, :cond_12

    invoke-virtual {v14}, Ljava/lang/Process;->isAlive()Z

    move-result v5

    if-nez v5, :cond_12

    invoke-virtual {v14}, Ljava/lang/Process;->exitValue()I

    move-result v5

    if-nez v5, :cond_12

    return-void

    .line 345
    :cond_12
    if-eqz v22, :cond_13

    const-wide/16 v16, 0x2d

    goto :goto_a

    :cond_13
    const-wide/16 v16, 0x10

    :goto_a
    invoke-static/range {v16 .. v17}, Ljava/lang/Thread;->sleep(J)V

    .line 346
    move-object/from16 v5, p2

    move-object/from16 v4, v24

    move-object/from16 v9, v26

    move-object/from16 v7, v27

    goto/16 :goto_3

    .line 347
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u7231\u8f66\u9875\u9762\u672a\u8fdb\u5165\u865a\u62df\u5c4f"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 281
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid display"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static lend(IZ)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    move/from16 v0, p0

    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->initAtm()V

    .line 156
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->lynkTask()[I

    move-result-object v1

    .line 157
    const-wide/16 v2, 0x9c4

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    aget v5, v1, v4

    if-eqz v5, :cond_0

    .line 158
    aget v1, v1, v4

    invoke-static {v1}, Lcom/drivedeck/rear/RearHelper;->removeLynkTasks(I)V

    .line 159
    invoke-static {v2, v3}, Lcom/drivedeck/rear/RearHelper;->waitLynkDead(J)V

    .line 161
    :cond_0
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->openOnMain()V

    .line 162
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "OK:lent"

    invoke-virtual {v1, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 163
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 164
    if-le v0, v4, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ", cast "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " waits"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "opened on the main screen"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "LynkLend"

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    if-gt v0, v4, :cond_2

    return-void

    .line 166
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    move-wide v10, v8

    move-wide v12, v10

    .line 168
    :goto_1
    const-wide/16 v14, 0x12c

    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 169
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 170
    invoke-static/range {p0 .. p0}, Lcom/drivedeck/rear/RearHelper;->displayExists(I)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "cast ended"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 171
    :cond_3
    sub-long v16, v14, v6

    cmp-long v1, v16, v2

    if-gez v1, :cond_4

    goto :goto_1

    .line 172
    :cond_4
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->lynkTask()[I

    move-result-object v1

    .line 173
    if-eqz v1, :cond_5

    aget v2, v1, v4

    if-ne v2, v0, :cond_5

    return-void

    .line 174
    :cond_5
    const/4 v2, 0x0

    if-nez v1, :cond_6

    move v3, v4

    goto :goto_2

    :cond_6
    move v3, v2

    .line 175
    :goto_2
    if-nez v3, :cond_7

    move-wide v10, v8

    goto :goto_3

    .line 176
    :cond_7
    cmp-long v18, v10, v8

    if-nez v18, :cond_8

    move-wide v10, v14

    .line 177
    :cond_8
    :goto_3
    if-nez v3, :cond_9

    const/16 v18, 0x2

    aget v1, v1, v18

    if-nez v1, :cond_9

    move v1, v4

    goto :goto_4

    :cond_9
    move v1, v2

    .line 178
    :goto_4
    if-nez v1, :cond_a

    move-wide v12, v8

    goto :goto_5

    .line 179
    :cond_a
    cmp-long v18, v12, v8

    if-nez v18, :cond_b

    move-wide v12, v14

    .line 180
    :cond_b
    :goto_5
    if-eqz v3, :cond_c

    sub-long v18, v14, v10

    const-wide/16 v20, 0x1f4

    cmp-long v18, v18, v20

    if-gtz v18, :cond_d

    :cond_c
    if-eqz v1, :cond_10

    sub-long/2addr v14, v12

    const-wide/16 v18, 0x258

    cmp-long v1, v14, v18

    if-lez v1, :cond_10

    .line 181
    :cond_d
    if-eqz v3, :cond_e

    const-string v1, "closed"

    goto :goto_6

    :cond_e
    const-string v1, "left"

    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " on the main screen: back to the cast"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    if-nez v3, :cond_f

    invoke-static {v2}, Lcom/drivedeck/rear/RearHelper;->removeLynkTasks(I)V

    .line 183
    :cond_f
    const-wide/16 v14, 0x9c4

    invoke-static {v14, v15}, Lcom/drivedeck/rear/RearHelper;->waitLynkDead(J)V

    .line 184
    move/from16 v1, p1

    :try_start_0
    invoke-static {v0, v2, v1}, Lcom/drivedeck/rear/RearHelper;->launchVehicle(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    .line 185
    :goto_7
    return-void

    .line 180
    :cond_10
    move/from16 v1, p1

    const-wide/16 v14, 0x9c4

    .line 187
    move-wide v2, v14

    goto/16 :goto_1
.end method

.method private static lynkTask()[I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    sget-object v0, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 104
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 105
    const-string v3, "topActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    .line 106
    if-eqz v3, :cond_0

    const-string v4, "com.lynkco.customer"

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 107
    :cond_1
    const-string v0, "taskId"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    const-string v3, "displayId"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    const-string v4, "visible"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    filled-new-array {v0, v3, v1}, [I

    move-result-object v0

    return-object v0

    .line 109
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0
    aget-object v0, p0, v0
    const-string v1, "vw-action"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :vw_live_dispatch
    const/4 v0, 0x0
    aget-object v0, p0, v0
    const-string v1, "vw-read"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :vw_live_dispatch
    const-string v1, "vw-confirm"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :vw_live_dispatch
    const-string v1, "vw-cancel"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :original_rear_helper
    :vw_live_dispatch
    invoke-static/range {p0 .. p0}, Lcom/drivedeck/rear/VwLiveCommand;->run([Ljava/lang/String;)V
    return-void
    :original_rear_helper

    .line 5
    const/4 v0, 0x0

    aget-object v1, p0, v0

    const-string v2, "debug-screen"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 6
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aget-object p0, p0, v2

    invoke-static {v3, p0}, Lcom/drivedeck/rear/DebugSnapshot;->screen(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OK:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 7
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 8
    return-void

    .line 10
    :cond_0
    const-string v1, "overlay"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 11
    new-instance v1, Ljava/lang/ProcessBuilder;

    aget-object v4, p0, v3

    const-string v5, "SYSTEM_ALERT_WINDOW"

    const-string v6, "allow"

    const-string v7, "appops"

    const-string v8, "set"

    filled-new-array {v7, v8, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 12
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 14
    :cond_1
    const-string v1, "debug-tree"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v4, "debug-capture"

    if-nez v1, :cond_17

    aget-object v1, p0, v0

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_4

    .line 20
    :cond_2
    const-string v1, "guard"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "front"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_3

    .line 24
    :cond_3
    const-string v1, "codes"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    .line 25
    const-string p0, "android.hardware.display.IDisplayManager$Stub"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OK:codes"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    const-string v2, "setVirtualDisplaySurface"

    const-string v5, "releaseVirtualDisplay"

    const-string v6, "createVirtualDisplay"

    filled-new-array {v6, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/4 v5, 0x3

    if-ge v0, v5, :cond_4

    aget-object v5, v2, v0

    .line 28
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "TRANSACTION_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 29
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 30
    const/16 v6, 0x3a

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 32
    :cond_4
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 33
    return-void

    .line 35
    :cond_5
    const-string v1, "carpage"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 36
    aget-object v0, p0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object p0, p0, v2

    invoke-static {v0, p0}, Lcom/drivedeck/rear/UiDump;->carPage(ILjava/lang/String;)V

    .line 37
    return-void

    .line 39
    :cond_6
    const-string v1, "ui"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 40
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    array-length v5, p0

    if-le v5, v2, :cond_7

    aget-object v4, p0, v2

    :cond_7
    invoke-static {v1, v4}, Lcom/drivedeck/rear/UiDump;->run(ILjava/lang/String;)V

    .line 41
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 43
    :cond_8
    const-string v1, "lend"

    aget-object v4, p0, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v4, "hide"

    if-eqz v1, :cond_a

    .line 44
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    array-length v5, p0

    if-le v5, v2, :cond_9

    aget-object p0, p0, v2

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    move v0, v3

    :cond_9
    invoke-static {v1, v0}, Lcom/drivedeck/rear/RearHelper;->lend(IZ)V

    .line 45
    return-void

    .line 47
    :cond_a
    const-string v1, "take"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 48
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 49
    if-gt v1, v3, :cond_b

    return-void

    .line 50
    :cond_b
    invoke-static {}, Lcom/drivedeck/rear/RearHelper;->initAtm()V

    .line 51
    sget-object v3, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v4, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_c
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 52
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 53
    const-string v6, "displayId"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    if-ne v6, v1, :cond_c

    const-string v6, "userId"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    if-nez v6, :cond_c

    .line 54
    const-string v6, "visible"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_1

    .line 55
    :cond_d
    const-string v6, "topActivity"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ComponentName;

    .line 56
    if-eqz v6, :cond_c

    aget-object v7, p0, v2

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e

    goto :goto_1

    .line 57
    :cond_e
    sget-object p0, Lcom/drivedeck/rear/RearHelper;->moveRoot:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    const-string v2, "taskId"

    invoke-virtual {v5, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "OK:moved"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 59
    return-void

    .line 61
    :cond_f
    return-void

    .line 63
    :cond_10
    const-string v1, "keep"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 64
    aget-object v0, p0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object p0, p0, v2

    invoke-static {v0, p0}, Lcom/drivedeck/rear/RearHelper;->keep(ILjava/lang/String;)V

    .line 65
    return-void

    .line 67
    :cond_11
    const-string v1, "touch"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 68
    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/drivedeck/rear/RearHelper;->streamTouch(I)V

    .line 69
    return-void

    .line 71
    :cond_12
    const-string v1, "vehicle"

    aget-object v5, p0, v0

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "restore"

    if-nez v1, :cond_14

    aget-object v1, p0, v0

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_2

    .line 75
    :cond_13
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->inheritIO()Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 76
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 77
    return-void

    .line 72
    :cond_14
    :goto_2
    aget-object v1, p0, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v6, p0, v0

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    array-length v6, p0

    if-le v6, v2, :cond_15

    aget-object p0, p0, v2

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    move v0, v3

    :cond_15
    invoke-static {v1, v5, v0}, Lcom/drivedeck/rear/RearHelper;->launchVehicle(IZZ)V

    .line 73
    return-void

    .line 21
    :cond_16
    :goto_3
    invoke-static {p0}, Lcom/drivedeck/rear/DeckGuard;->main([Ljava/lang/String;)V

    .line 22
    return-void

    .line 15
    :cond_17
    :goto_4
    aget-object v0, p0, v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/drivedeck/rear/UiDump;->debugImage:Z

    .line 16
    sput-boolean v3, Lcom/drivedeck/rear/UiDump;->debugOnly:Z

    .line 17
    aget-object v0, p0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object p0, p0, v2

    invoke-static {v0, p0}, Lcom/drivedeck/rear/UiDump;->run(ILjava/lang/String;)V

    .line 18
    return-void
.end method

.method private static openOnMain()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v8, "-n"

    const-string v9, "com.lynkco.customer/com.geely.lynkco.main.activity.LynkCoEntranceActivity"

    const-string v1, "am"

    const-string v2, "start"

    const-string v3, "-W"

    const-string v4, "--user"

    const-string v5, "0"

    const-string v6, "--display"

    const-string v7, "0"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 143
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 144
    return-void
.end method

.method private static removeLynkTasks(I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    const-string v0, "android.app.IActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "removeTask"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 121
    sget-object v1, Lcom/drivedeck/rear/RearHelper;->rootTasks:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 122
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 123
    const-string v4, "topActivity"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    .line 124
    if-eqz v4, :cond_0

    const-string v5, "com.lynkco.customer"

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "displayId"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    if-ne v4, p0, :cond_0

    .line 125
    sget-object v4, Lcom/drivedeck/rear/RearHelper;->atm:Ljava/lang/Object;

    const-string v5, "taskId"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    :cond_0
    goto :goto_0

    .line 127
    :cond_1
    return-void
.end method

.method private static streamTouch(I)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 256
    const/4 v0, 0x1

    move/from16 v1, p0

    if-le v1, v0, :cond_5

    .line 257
    const-string v2, "android.hardware.input.InputManagerGlobal"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 258
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v5, 0x0

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 259
    const-class v5, Landroid/view/InputEvent;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    const-string v6, "injectInputEvent"

    invoke-virtual {v2, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 260
    const-class v5, Landroid/view/InputEvent;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    const-string v7, "setDisplayId"

    invoke-virtual {v5, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 261
    new-instance v6, Ljava/io/DataInputStream;

    sget-object v7, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v6, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 262
    nop

    .line 263
    const-wide/16 v7, 0x0

    move v9, v4

    .line 265
    :goto_0
    invoke-virtual {v6}, Ljava/io/DataInputStream;->read()I

    move-result v15

    .line 266
    if-gez v15, :cond_0

    return-void

    .line 267
    :cond_0
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v18

    .line 268
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readFloat()F

    move-result v16

    .line 269
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readFloat()F

    move-result v17

    .line 270
    if-nez v15, :cond_1

    move v9, v4

    move-wide/from16 v7, v18

    .line 271
    :cond_1
    const/16 v20, 0x0

    move-wide v10, v7

    move-wide/from16 v12, v18

    move v14, v15

    move v0, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v20

    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v10

    .line 272
    const/16 v11, 0x1002

    invoke-virtual {v10, v11}, Landroid/view/MotionEvent;->setSource(I)V

    .line 273
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v3, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    .line 275
    invoke-virtual {v10}, Landroid/view/MotionEvent;->recycle()V

    .line 276
    const/4 v10, 0x2

    if-ne v0, v10, :cond_2

    add-int/lit8 v9, v9, 0x1

    .line 277
    :cond_2
    if-ne v0, v10, :cond_3

    const/4 v10, 0x1

    if-ne v9, v10, :cond_4

    goto :goto_1

    :cond_3
    const/4 v10, 0x1

    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long v12, v12, v18

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "action="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v14, " sent="

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " moves="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " delay="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "LynkTouch"

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :cond_4
    move v0, v10

    goto/16 :goto_0

    .line 256
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static waitLynkDead(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 132
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-gez p0, :cond_1

    .line 133
    new-instance p0, Ljava/lang/ProcessBuilder;

    const-string p1, "pidof"

    const-string v2, "com.lynkco.customer"

    filled-new-array {p1, v2}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 134
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 137
    :cond_0
    const-wide/16 p0, 0x3c

    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    .line 138
    goto :goto_0

    .line 139
    :cond_1
    return-void
.end method
