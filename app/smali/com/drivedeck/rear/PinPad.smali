.class final Lcom/drivedeck/rear/PinPad;
.super Landroid/view/View;
.source "PinPad.java"


# static fields
.field private static final COLUMN:F = 180.0f

.field private static final FAILS:Ljava/lang/String; = "pinFails"

.field private static final HASH:Ljava/lang/String; = "pinHash"

.field private static final IDLE_MS:J = 0x2710L

.field static final KEEP:Ljava/lang/String; = "pinKeep"

.field static final KEEP_DEFAULT:I = 0x5

.field private static final KEYS:[Ljava/lang/String;

.field private static final LENGTH:I = 0x4

.field private static final LONG_WAIT_MS:J = 0x493e0L

.field private static final ROW:F = 119.0f

.field private static final SALT:Ljava/lang/String; = "pinSalt"

.field private static final TOP:F = 82.0f

.field private static final TRIES:I = 0x5

.field private static final UNTIL:Ljava/lang/String; = "pinUntil"

.field private static final WAIT_MS:J = 0x7530L

.field private static goodUntil:J


# instance fields
.field private final camera:F

.field private final expire:Ljava/lang/Runnable;

.field private note:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressed:I

.field private final shown:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private then:Ljava/lang/Runnable;

.field private typed:Ljava/lang/String;

.field private wrong:Z


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 25
    const-string v10, "0"

    const-string v11, "\u232b"

    const-string v0, "1"

    const-string v1, "2"

    const-string v2, "3"

    const-string v3, "4"

    const-string v4, "5"

    const-string v5, "6"

    const-string v6, "7"

    const-string v7, "8"

    const-string v8, "9"

    const-string v9, "\u2715"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/drivedeck/rear/PinPad;->KEYS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;FLjava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/SharedPreferences;",
            "F",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    .line 60
    new-instance p1, Lcom/drivedeck/rear/PinPad$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/PinPad$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/PinPad;)V

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->expire:Ljava/lang/Runnable;

    .line 61
    const-string p1, ""

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    .line 64
    const/4 p1, -0x1

    iput p1, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    .line 71
    iput-object p2, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    .line 72
    iput p3, p0, Lcom/drivedeck/rear/PinPad;->camera:F

    .line 73
    iput-object p4, p0, Lcom/drivedeck/rear/PinPad;->shown:Ljava/util/function/Consumer;

    .line 74
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 75
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/PinPad;->setVisibility(I)V

    .line 76
    return-void
.end method

.method static forget()V
    .locals 2

    .line 35
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/drivedeck/rear/PinPad;->goodUntil:J

    return-void
.end method

.method private static hash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 51
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 52
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 51
    const/4 p1, 0x2

    invoke-static {p0, p1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 53
    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private keyAt(FF)I
    .locals 3

    .line 105
    invoke-direct {p0}, Lcom/drivedeck/rear/PinPad;->unit()F

    move-result v0

    .line 106
    invoke-direct {p0}, Lcom/drivedeck/rear/PinPad;->middle()F

    move-result v1

    sub-float/2addr p1, v1

    const/high16 v1, 0x43340000    # 180.0f

    mul-float/2addr v1, v0

    div-float/2addr p1, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    add-float/2addr p1, v1

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int p1, v1

    const/high16 v1, 0x42a40000    # 82.0f

    mul-float/2addr v1, v0

    sub-float/2addr p2, v1

    const/high16 v1, 0x42ee0000    # 119.0f

    mul-float/2addr v0, v1

    div-float/2addr p2, v0

    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p2, v0

    .line 107
    if-ltz p1, :cond_1

    const/4 v0, 0x2

    if-gt p1, v0, :cond_1

    if-ltz p2, :cond_1

    const/4 v0, 0x3

    if-le p2, v0, :cond_0

    goto :goto_0

    :cond_0
    mul-int/2addr p2, v0

    add-int/2addr p2, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, -0x1

    :goto_1
    return p2
.end method

.method private middle()F
    .locals 3

    .line 103
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/drivedeck/rear/PinPad;->camera:F

    add-float/2addr v2, v1

    mul-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method static needed(Landroid/content/SharedPreferences;)Z
    .locals 4

    .line 33
    invoke-static {p0}, Lcom/drivedeck/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/drivedeck/rear/PinPad;->goodUntil:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static on(Landroid/content/SharedPreferences;)Z
    .locals 1

    .line 27
    const-string v0, "pinHash"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private press(Ljava/lang/String;)V
    .locals 11

    .line 155
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/PinPad;->performHapticFeedback(I)Z

    .line 156
    const-string v0, "\u2715"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->dismiss()V

    return-void

    .line 157
    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/PinPad;->waitLeft()J

    move-result-wide v0

    .line 158
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const-string v3, " \u79d2\u540e\u518d\u8bd5"

    const-string v4, "\u8bf7 "

    const-wide/16 v5, 0x3e8

    const-string v7, ""

    if-lez v2, :cond_1

    iput-object v7, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    const-wide/16 v7, 0x3e7

    add-long/2addr v0, v7

    div-long/2addr v0, v5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    return-void

    .line 159
    :cond_1
    iput-object v7, p0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    .line 160
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/PinPad;->wrong:Z

    .line 161
    const-string v1, "\u232b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 162
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    iget-object v1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 163
    :cond_2
    return-void

    .line 165
    :cond_3
    iget-object v1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 166
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x4

    if-ge p1, v1, :cond_4

    return-void

    .line 167
    :cond_4
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 168
    iput-object v7, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 169
    iget-object v1, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "pinSalt"

    invoke-interface {v1, v8, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/drivedeck/rear/PinPad;->hash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "pinHash"

    invoke-interface {v1, v8, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "pinUntil"

    const/4 v7, 0x5

    const-string v8, "pinFails"

    if-eqz p1, :cond_6

    .line 170
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pinKeep"

    invoke-interface {p1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-long v2, p1

    const-wide/32 v4, 0xea60

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    sput-wide v0, Lcom/drivedeck/rear/PinPad;->goodUntil:J

    .line 172
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->then:Ljava/lang/Runnable;

    .line 173
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->dismiss()V

    .line 174
    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 175
    :cond_5
    return-void

    .line 177
    :cond_6
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v8, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v2

    .line 178
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v8, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 179
    rem-int/lit8 v8, p1, 0x5

    if-nez v8, :cond_8

    .line 180
    if-ne p1, v7, :cond_7

    const-wide/16 v7, 0x7530

    goto :goto_0

    :cond_7
    const-wide/32 v7, 0x493e0

    .line 181
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    add-long/2addr v9, v7

    invoke-interface {v0, v1, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 182
    div-long/2addr v7, v5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    .line 183
    goto :goto_1

    :cond_8
    iput-boolean v2, p0, Lcom/drivedeck/rear/PinPad;->wrong:Z

    .line 184
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 185
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/PinPad;->performHapticFeedback(I)Z

    .line 186
    return-void
.end method

.method static set(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 4

    .line 38
    invoke-static {}, Lcom/drivedeck/rear/PinPad;->forget()V

    .line 39
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pinFails"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pinUntil"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 40
    const-string v0, "pinHash"

    const-string v1, "pinSalt"

    if-nez p1, :cond_0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 42
    :cond_0
    const/16 v2, 0x10

    new-array v2, v2, [B

    .line 43
    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 44
    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 45
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {v2, p1}, Lcom/drivedeck/rear/PinPad;->hash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 47
    :goto_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    return-void
.end method

.method private stay()V
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->expire:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/PinPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 98
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->expire:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Lcom/drivedeck/rear/PinPad;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 99
    return-void
.end method

.method private unit()F
    .locals 2

    .line 102
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x440f0000    # 572.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private waitLeft()J
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pinUntil"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x493e0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method ask(Ljava/lang/Runnable;)V
    .locals 1

    .line 78
    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->then:Ljava/lang/Runnable;

    .line 79
    const-string p1, ""

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    iput-object p1, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 80
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/drivedeck/rear/PinPad;->wrong:Z

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    .line 82
    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/PinPad;->setVisibility(I)V

    .line 83
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->bringToFront()V

    .line 84
    iget-object p1, p0, Lcom/drivedeck/rear/PinPad;->shown:Ljava/util/function/Consumer;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 85
    invoke-direct {p0}, Lcom/drivedeck/rear/PinPad;->stay()V

    .line 86
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->invalidate()V

    .line 87
    return-void
.end method

.method asking()Z
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method dismiss()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->expire:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/PinPad;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 91
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/drivedeck/rear/PinPad;->then:Ljava/lang/Runnable;

    .line 92
    const-string v0, ""

    iput-object v0, p0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    .line 93
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->asking()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/drivedeck/rear/PinPad;->shown:Ljava/util/function/Consumer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 94
    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/PinPad;->setVisibility(I)V

    .line 95
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 110
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/PinPad;->unit()F

    move-result v10

    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/rear/PinPad;->middle()F

    move-result v11

    .line 111
    const/high16 v1, -0xb000000

    invoke-virtual {v9, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 112
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 114
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v12, -0x1

    const v2, -0x94a2

    const/4 v13, 0x0

    if-eqz v1, :cond_3

    move v1, v13

    :goto_0
    const/4 v3, 0x4

    if-ge v1, v3, :cond_4

    .line 115
    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lcom/drivedeck/rear/PinPad;->wrong:Z

    if-nez v4, :cond_1

    iget-object v4, v0, Lcom/drivedeck/rear/PinPad;->typed:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_0

    goto :goto_1

    :cond_0
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    goto :goto_2

    :cond_1
    :goto_1
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    :goto_2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 116
    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v10

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 117
    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lcom/drivedeck/rear/PinPad;->wrong:Z

    if-eqz v4, :cond_2

    move v4, v2

    goto :goto_3

    :cond_2
    move v4, v12

    :goto_3
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    int-to-float v3, v1

    const/high16 v4, 0x3fc00000    # 1.5f

    sub-float/2addr v3, v4

    const/high16 v4, 0x42300000    # 44.0f

    mul-float/2addr v3, v4

    mul-float/2addr v3, v10

    add-float/2addr v3, v11

    const/high16 v4, 0x42380000    # 46.0f

    mul-float/2addr v4, v10

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v5, v10

    iget-object v6, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 114
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 120
    :cond_3
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x42000000    # 32.0f

    mul-float/2addr v3, v10

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 121
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->note:Ljava/lang/String;

    const/high16 v2, 0x42640000    # 57.0f

    mul-float/2addr v2, v10

    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v11, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 124
    :cond_4
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 125
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v14, 0x1

    invoke-static {v2, v14}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 126
    move v15, v13

    :goto_4
    sget-object v1, Lcom/drivedeck/rear/PinPad;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v15, v1, :cond_9

    .line 127
    rem-int/lit8 v1, v15, 0x3

    sub-int/2addr v1, v14

    int-to-float v1, v1

    const/high16 v2, 0x43340000    # 180.0f

    mul-float/2addr v1, v2

    mul-float/2addr v1, v10

    add-float v8, v11, v1

    div-int/lit8 v1, v15, 0x3

    int-to-float v1, v1

    const/high16 v2, 0x42ee0000    # 119.0f

    mul-float/2addr v1, v2

    const v2, 0x430d8000    # 141.5f

    add-float/2addr v1, v2

    mul-float v16, v1, v10

    .line 128
    sget-object v1, Lcom/drivedeck/rear/PinPad;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, v15

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v17

    .line 129
    if-nez v17, :cond_6

    iget v1, v0, Lcom/drivedeck/rear/PinPad;->pressed:I

    if-ne v15, v1, :cond_5

    goto :goto_5

    :cond_5
    move v13, v8

    goto :goto_7

    .line 130
    :cond_6
    :goto_5
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/drivedeck/rear/PinPad;->pressed:I

    if-ne v15, v2, :cond_7

    const v2, -0xa5a5a2

    goto :goto_6

    :cond_7
    const v2, -0xd5d5d3

    :goto_6
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 131
    const/high16 v1, 0x42a60000    # 83.0f

    mul-float/2addr v1, v10

    sub-float v2, v8, v1

    const/high16 v3, 0x42540000    # 53.0f

    mul-float v7, v10, v3

    sub-float v3, v16, v7

    add-float v4, v8, v1

    add-float v5, v16, v7

    iget-object v6, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v18, v6

    move v6, v7

    move v13, v8

    move-object/from16 v8, v18

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 133
    :goto_7
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 134
    iget-object v1, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    if-eqz v17, :cond_8

    const/16 v2, 0x42

    goto :goto_8

    :cond_8
    const/16 v2, 0x2e

    :goto_8
    int-to-float v2, v2

    mul-float/2addr v2, v10

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 135
    sget-object v1, Lcom/drivedeck/rear/PinPad;->KEYS:[Ljava/lang/String;

    aget-object v1, v1, v15

    iget-object v2, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float v2, v16, v2

    iget-object v3, v0, Lcom/drivedeck/rear/PinPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v13, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 126
    add-int/lit8 v15, v15, 0x1

    const/4 v13, 0x0

    goto/16 :goto_4

    .line 137
    :cond_9
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 139
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->asking()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 140
    :cond_0
    invoke-direct {p0}, Lcom/drivedeck/rear/PinPad;->stay()V

    .line 141
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, -0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 148
    :pswitch_1
    iput v1, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    goto :goto_0

    .line 144
    :pswitch_2
    iget v0, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    .line 145
    iput v1, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    .line 146
    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v1, p1}, Lcom/drivedeck/rear/PinPad;->keyAt(FF)I

    move-result p1

    if-ne v0, p1, :cond_1

    sget-object p1, Lcom/drivedeck/rear/PinPad;->KEYS:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/PinPad;->press(Ljava/lang/String;)V

    goto :goto_0

    .line 142
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/drivedeck/rear/PinPad;->keyAt(FF)I

    move-result p1

    iput p1, p0, Lcom/drivedeck/rear/PinPad;->pressed:I

    .line 151
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/drivedeck/rear/PinPad;->invalidate()V

    .line 152
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
