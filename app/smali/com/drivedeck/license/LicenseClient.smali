.class public final Lcom/drivedeck/license/LicenseClient;
.super Ljava/lang/Object;
.source "LicenseClient.java"


# static fields
.field private static final CODE:Ljava/lang/String; = "code"

.field private static final DEVICE:Ljava/lang/String; = "offline_device"

.field private static final IDENTITY_TYPE:Ljava/lang/String; = "identity_type"

.field private static final ISSUED:Ljava/lang/String; = "issued"

.field private static final MIGRATION_PENDING:Ljava/lang/String; = "vin_migration_pending"

.field private static final PROOF:Ljava/lang/String; = "proof"

.field static final PROVISIONAL_MS:J = 0x927c0L

.field public static final RETRY_MS:J = 0x7530L

.field private static final TOKEN:Ljava/lang/String; = "license_token"

.field private static final VERSION_POLICY:Ljava/lang/String; = "version_policy"


# instance fields
.field private final config:Lcom/drivedeck/license/LicenseConfig;

.field private volatile graceGranted:Z

.field private volatile graceSince:J

.field private volatile graceSpent:Z

.field private final offlineLock:Ljava/lang/Object;

.field private final random:Ljava/security/SecureRandom;

.field private volatile validUntil:J


# direct methods
.method public constructor <init>(Lcom/drivedeck/license/LicenseConfig;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/license/LicenseClient;->offlineLock:Ljava/lang/Object;

    .line 35
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/license/LicenseClient;->random:Ljava/security/SecureRandom;

    .line 45
    iput-object p1, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    return-void
.end method

.method private clear(Landroid/content/Context;)V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/drivedeck/license/LicenseClient;->offlineLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    const-wide/16 v1, 0x0

    :try_start_0
    iput-wide v1, p0, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    .line 84
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 85
    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "code"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "issued"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "proof"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "offline_device"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "identity_type"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "vin_migration_pending"

    .line 86
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "license_token"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 87
    monitor-exit v0

    .line 88
    return-void

    .line 87
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private hasLegacyProof(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "issued"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 146
    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0, p1}, Lcom/drivedeck/license/LicenseClient;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ":"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/drivedeck/license/LicenseClient;->mac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 148
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 149
    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p3, "proof"

    const-string v0, ""

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 148
    invoke-static {p2, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    return p1

    .line 146
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$verify$0(Ljava/lang/String;)V
    .locals 0

    .line 195
    return-void
.end method

.method private mac(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 69
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 70
    iget-object v3, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v3, v3, Lcom/drivedeck/license/LicenseConfig;->keystoreAlias:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "HmacSHA256"

    if-nez v3, :cond_0

    .line 71
    invoke-static {v4, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    .line 72
    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    iget-object v5, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v5, v5, Lcom/drivedeck/license/LicenseConfig;->keystoreAlias:Ljava/lang/String;

    const/4 v6, 0x4

    invoke-direct {v3, v5, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 73
    invoke-virtual {v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v3

    .line 72
    invoke-virtual {v0, v3}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 74
    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    .line 76
    :cond_0
    invoke-static {v4}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    .line 77
    iget-object v3, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v3, v3, Lcom/drivedeck/license/LicenseConfig;->keystoreAlias:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 78
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private newNonce()Ljava/lang/String;
    .locals 2

    .line 188
    const/16 v0, 0x12

    new-array v0, v0, [B

    .line 189
    iget-object v1, p0, Lcom/drivedeck/license/LicenseClient;->random:Ljava/security/SecureRandom;

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 190
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private offline(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    move-object/from16 v0, p0

    move-object/from16 v3, p2

    move-object/from16 v9, p3

    invoke-direct/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v10

    .line 107
    const-string v1, "issued"

    const-wide/16 v11, 0x0

    invoke-interface {v10, v1, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 109
    sub-long v4, v13, v1

    .line 110
    cmp-long v6, v1, v11

    const/4 v15, 0x0

    if-lez v6, :cond_b

    invoke-virtual/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    goto/16 :goto_5

    .line 112
    :cond_0
    cmp-long v6, v4, v11

    if-ltz v6, :cond_1

    iget-object v6, v0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-wide v7, v6, Lcom/drivedeck/license/LicenseConfig;->offlineTtlMs:J

    cmp-long v6, v4, v7

    if-gez v6, :cond_1

    const/16 v16, 0x1

    goto :goto_0

    :cond_1
    move/from16 v16, v15

    .line 113
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/drivedeck/license/LicenseClient;->mac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 114
    const-string v2, "proof"

    const-string v7, ""

    invoke-interface {v10, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 113
    invoke-static {v1, v2}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v1

    if-nez v1, :cond_2

    .line 114
    return v15

    .line 115
    :cond_2
    if-eqz v16, :cond_3

    iget-object v1, v0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-wide v1, v1, Lcom/drivedeck/license/LicenseConfig;->offlineTtlMs:J

    sub-long/2addr v1, v4

    move-wide v5, v1

    goto :goto_1

    :cond_3
    move-wide v5, v11

    .line 116
    :goto_1
    iget-object v1, v0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v1, v1, Lcom/drivedeck/license/LicenseConfig;->publicKey:[B

    if-eqz v1, :cond_6

    .line 117
    const-string v1, "identity_type"

    invoke-interface {v10, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vin"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v4, v2

    goto :goto_2

    :cond_4
    const-string v1, "device"

    move-object v4, v1

    .line 119
    :goto_2
    :try_start_0
    const-string v1, "license_token"

    const/4 v2, 0x0

    invoke-interface {v10, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v2, v2, Lcom/drivedeck/license/LicenseConfig;->publicKey:[B

    invoke-static {v1, v2}, Lcom/drivedeck/license/LicenseToken;->verify(Ljava/lang/String;[B)Lorg/json/JSONObject;

    move-result-object v8

    .line 121
    iget-object v1, v0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v2, v1, Lcom/drivedeck/license/LicenseConfig;->product:Ljava/lang/String;

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    move-object v1, v8

    move-object/from16 v3, p2

    move-wide v11, v5

    move-object/from16 v5, p3

    move-object/from16 v6, v17

    move-object v0, v7

    move-object v15, v8

    move-wide/from16 v7, v18

    invoke-static/range {v1 .. v8}, Lcom/drivedeck/license/LicenseToken;->checkClaims(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 122
    if-eqz v16, :cond_5

    const-string v1, "exp"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    sub-long/2addr v1, v13

    invoke-static {v11, v12, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v5, v1

    goto :goto_3

    :cond_5
    move-wide v5, v11

    .line 125
    :goto_3
    goto :goto_4

    .line 123
    :catch_0
    move-exception v0

    .line 124
    const/4 v1, 0x0

    return v1

    .line 116
    :cond_6
    move-wide v11, v5

    move-object v0, v7

    .line 128
    :goto_4
    const-string v1, "offline_device"

    invoke-interface {v10, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 129
    :cond_7
    if-eqz v16, :cond_8

    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-lez v0, :cond_8

    .line 130
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, v5

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    .line 131
    const/4 v1, 0x0

    iput-boolean v1, v2, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 132
    const/4 v0, 0x1

    return v0

    .line 129
    :cond_8
    move-object/from16 v2, p0

    const/4 v0, 0x1

    .line 134
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/license/LicenseClient;->provisionalActive()Z

    move-result v1

    if-eqz v1, :cond_9

    return v0

    .line 135
    :cond_9
    iget-boolean v1, v2, Lcom/drivedeck/license/LicenseClient;->graceSpent:Z

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    return v1

    .line 136
    :cond_a
    iput-boolean v0, v2, Lcom/drivedeck/license/LicenseClient;->graceSpent:Z

    .line 137
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/drivedeck/license/LicenseClient;->graceSince:J

    .line 138
    iput-boolean v0, v2, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 139
    return v0

    .line 110
    :cond_b
    :goto_5
    const/4 v1, 0x0

    return v1
.end method

.method private prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v0, v0, Lcom/drivedeck/license/LicenseConfig;->prefsName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method private provisionalActive()Z
    .locals 4

    .line 56
    iget-boolean v0, p0, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/drivedeck/license/LicenseClient;->graceSince:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 178
    const/16 v1, 0x400

    :try_start_1
    new-array v1, v1, [B

    .line 179
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 180
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const/16 v4, 0x4000

    if-gt v3, v4, :cond_0

    .line 181
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 180
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u670d\u52a1\u5668\u54cd\u5e94\u8fc7\u957f"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 183
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 184
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 183
    :cond_2
    return-object v1

    .line 177
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v0
.end method

.method private rememberPolicy(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 1

    .line 173
    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "version_policy"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 174
    return-void
.end method

.method public static retryable(Ljava/lang/Exception;)Z
    .locals 1

    .line 62
    instance-of v0, p0, Lcom/drivedeck/license/IdentityConflictException;

    if-nez v0, :cond_0

    instance-of p0, p0, Lcom/drivedeck/license/UpdateRequiredException;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static versionCode(Landroid/content/Context;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    return p0
.end method


# virtual methods
.method public cachedRequiredPolicy(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "version_policy"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 169
    invoke-static {p1}, Lcom/drivedeck/license/LicenseClient;->versionCode(Landroid/content/Context;)I

    move-result p1

    const-string v1, "minimum_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public declared-synchronized check(Landroid/content/Context;Ljava/lang/String;ZLcom/drivedeck/license/LicenseHooks;Lcom/drivedeck/license/Progress;)Z
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p4

    move-object/from16 v3, p5

    monitor-enter p0

    .line 204
    :try_start_0
    invoke-virtual/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->cachedRequiredPolicy(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 205
    if-nez v0, :cond_22

    .line 206
    invoke-direct/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v13

    .line 207
    invoke-virtual/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 208
    if-eqz v4, :cond_0

    const-string v0, "offline_device"

    const-string v5, ""

    invoke-interface {v13, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    move-object v14, v0

    .line 209
    const-string v0, "identity_type"

    iget-object v5, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-boolean v5, v5, Lcom/drivedeck/license/LicenseConfig;->legacyIdentity:Z

    if-eqz v5, :cond_1

    const-string v5, "legacy"

    goto :goto_1

    :cond_1
    const-string v5, "vin"

    :goto_1
    invoke-interface {v13, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 212
    const-string v6, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 214
    const/4 v7, 0x0

    :try_start_1
    invoke-interface/range {p4 .. p4}, Lcom/drivedeck/license/LicenseHooks;->identityName()Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u6b63\u5728\u8bfb\u53d6"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "\u2026"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/drivedeck/license/Progress;->update(Ljava/lang/String;)V

    .line 215
    invoke-interface/range {p4 .. p5}, Lcom/drivedeck/license/LicenseHooks;->readVin(Lcom/drivedeck/license/Progress;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Lcom/drivedeck/license/LicenseHooks;->normalizeIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 216
    iget-object v8, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v8, v8, Lcom/drivedeck/license/LicenseConfig;->vinSalt:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/license/LicenseToken;->sha256Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 217
    const-string v8, "vin"

    .line 218
    iget-object v9, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-boolean v9, v9, Lcom/drivedeck/license/LicenseConfig;->legacyIdentity:Z

    if-eqz v9, :cond_4

    if-eqz v4, :cond_4

    const-string v9, "vin"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 221
    invoke-direct {v1, v2, v11, v14}, Lcom/drivedeck/license/LicenseClient;->hasLegacyProof(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v6, v14

    goto :goto_2

    .line 223
    :cond_2
    invoke-interface/range {p4 .. p5}, Lcom/drivedeck/license/LicenseHooks;->legacyFingerprint(Lcom/drivedeck/license/Progress;)Ljava/lang/String;

    move-result-object v9

    .line 224
    if-eqz v9, :cond_3

    .line 225
    move-object v6, v9

    goto :goto_2

    .line 224
    :cond_3
    new-instance v0, Lcom/drivedeck/license/DeviceIdentityException;

    const-string v8, "\u65e0\u6cd5\u9a8c\u8bc1\u539f\u6709\u6388\u6743\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458"

    invoke-direct {v0, v8, v7}, Lcom/drivedeck/license/DeviceIdentityException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 241
    :cond_4
    :goto_2
    move-object v15, v8

    goto/16 :goto_4

    .line 228
    :catch_0
    move-exception v0

    .line 229
    :try_start_2
    iget-object v8, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v8, v8, Lcom/drivedeck/license/LicenseConfig;->product:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "License"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "VIN identity unavailable: "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ": "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    iget-object v7, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-boolean v7, v7, Lcom/drivedeck/license/LicenseConfig;->legacyIdentity:Z

    if-eqz v7, :cond_20

    if-eqz v4, :cond_20

    const-string v7, "vin"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto/16 :goto_12

    .line 234
    :cond_5
    invoke-interface/range {p4 .. p5}, Lcom/drivedeck/license/LicenseHooks;->legacyFingerprint(Lcom/drivedeck/license/Progress;)Ljava/lang/String;

    move-result-object v7

    .line 235
    if-nez v7, :cond_7

    .line 236
    invoke-direct {v1, v2, v11, v14}, Lcom/drivedeck/license/LicenseClient;->hasLegacyProof(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 238
    move-object v0, v14

    goto :goto_3

    .line 237
    :cond_6
    new-instance v2, Lcom/drivedeck/license/DeviceIdentityException;

    const-string v3, "\u65e0\u6cd5\u8bfb\u53d6\u8f66\u8f86\u4fe1\u606f\uff0c\u4e14\u6ca1\u6709\u53ef\u7528\u7684\u65e7\u6388\u6743"

    invoke-direct {v2, v3, v0}, Lcom/drivedeck/license/DeviceIdentityException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 239
    :cond_7
    move-object v0, v7

    .line 240
    :goto_3
    const-string v8, "legacy"

    move-object v15, v8

    .line 242
    :goto_4
    const-string v7, "\u6b63\u5728\u8054\u7f51\u6821\u9a8c\u2026"

    invoke-interface {v3, v7}, Lcom/drivedeck/license/Progress;->update(Ljava/lang/String;)V

    .line 243
    invoke-direct/range {p0 .. p0}, Lcom/drivedeck/license/LicenseClient;->newNonce()Ljava/lang/String;

    move-result-object v8

    .line 244
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "code"

    invoke-virtual {v3, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v7, "version_code"

    invoke-static/range {p1 .. p1}, Lcom/drivedeck/license/LicenseClient;->versionCode(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v7, "nonce"

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 245
    invoke-interface {v12, v3}, Lcom/drivedeck/license/LicenseHooks;->addClaims(Lorg/json/JSONObject;)V

    .line 246
    const-string v7, "vin"

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "identity_type"

    const-string v9, "vin"

    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v9, "vin_id"

    invoke-virtual {v7, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_5

    .line 247
    :cond_8
    const-string v7, "device_id"

    invoke-virtual {v3, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    :goto_5
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_9

    const-string v7, "legacy_device_id"

    invoke-virtual {v3, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 251
    :cond_9
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v9, "vin_migration_pending"

    const/4 v10, 0x1

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_6

    .line 252
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u65e0\u6cd5\u4fdd\u5b58\u8fc1\u79fb\u72b6\u6001"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 253
    :cond_b
    :goto_6
    const/4 v9, 0x0

    if-eqz v4, :cond_d

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    .line 254
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    const-string v4, "legacy"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    :cond_c
    const/16 v17, 0x1

    goto :goto_7

    :cond_d
    move/from16 v17, v9

    .line 255
    :goto_7
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 256
    new-instance v4, Ljava/net/URL;

    iget-object v5, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v5, v5, Lcom/drivedeck/license/LicenseConfig;->apiBase:Ljava/lang/String;

    if-eqz p3, :cond_e

    const-string v7, "verify"

    goto :goto_8

    :cond_e
    const-string v7, "refresh"

    :goto_8
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 258
    const/16 v4, 0x1388

    :try_start_3
    invoke-virtual {v10, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v10, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 259
    const-string v4, "POST"

    invoke-virtual {v10, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-virtual {v10, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 260
    const-string v4, "Content-Type"

    const-string v5, "application/json; charset=utf-8"

    invoke-virtual {v10, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :try_start_4
    invoke-virtual {v4, v3}, Ljava/io/OutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v4, :cond_f

    :try_start_5
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 262
    :cond_f
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 263
    const/16 v4, 0x1aa

    if-ne v3, v4, :cond_11

    .line 264
    iget-object v3, v1, Lcom/drivedeck/license/LicenseClient;->offlineLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 265
    const-wide/16 v4, 0x0

    :try_start_6
    iput-wide v4, v1, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    .line 266
    iput-boolean v9, v1, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 267
    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "proof"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "offline_device"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "license_token"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 268
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 270
    :try_start_7
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/drivedeck/license/LicenseClient;->readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "detail"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_9

    .line 271
    :catch_1
    move-exception v0

    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :goto_9
    nop

    .line 272
    const-string v3, "minimum_code"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-direct {v1, v2, v0}, Lcom/drivedeck/license/LicenseClient;->rememberPolicy(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 273
    :cond_10
    new-instance v3, Lcom/drivedeck/license/UpdateRequiredException;

    invoke-direct {v3, v0}, Lcom/drivedeck/license/UpdateRequiredException;-><init>(Lorg/json/JSONObject;)V

    throw v3
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 268
    :catchall_0
    move-exception v0

    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    throw v0

    .line 275
    :cond_11
    const/16 v4, 0x193

    if-ne v3, v4, :cond_14

    .line 276
    iput-boolean v9, v1, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 277
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "vin_migration_pending"

    invoke-interface {v13, v0, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_13

    if-eqz p3, :cond_12

    invoke-virtual/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_12
    invoke-direct/range {p0 .. p1}, Lcom/drivedeck/license/LicenseClient;->clear(Landroid/content/Context;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 278
    :cond_13
    nop

    .line 313
    :try_start_b
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 278
    monitor-exit p0

    return v9

    .line 280
    :cond_14
    const/16 v4, 0x199

    if-eq v3, v4, :cond_1d

    .line 281
    if-nez p3, :cond_15

    const/16 v4, 0x1f4

    if-lt v3, v4, :cond_15

    if-eqz v17, :cond_15

    :try_start_c
    invoke-direct {v1, v2, v11, v14}, Lcom/drivedeck/license/LicenseClient;->offline(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_5
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    if-eqz v4, :cond_15

    .line 313
    :try_start_d
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 281
    monitor-exit p0

    const/4 v1, 0x1

    return v1

    .line 282
    :cond_15
    const/16 v4, 0xc8

    if-ne v3, v4, :cond_1c

    .line 283
    :try_start_e
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/drivedeck/license/LicenseClient;->readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;

    move-result-object v3

    .line 284
    const-string v4, "vin"

    const-string v5, "identity_type"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    const-string v4, "vin"

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_a

    .line 285
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v3, "\u670d\u52a1\u5668\u5c1a\u4e0d\u652f\u6301 VIN \u6388\u6743"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 286
    :cond_17
    :goto_a
    nop

    .line 287
    iget-object v4, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v4, v4, Lcom/drivedeck/license/LicenseConfig;->publicKey:[B

    if-eqz v4, :cond_19

    .line 288
    const-string v4, "license"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_5
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 290
    :try_start_f
    iget-object v3, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v3, v3, Lcom/drivedeck/license/LicenseConfig;->publicKey:[B

    invoke-static {v7, v3}, Lcom/drivedeck/license/LicenseToken;->verify(Ljava/lang/String;[B)Lorg/json/JSONObject;

    move-result-object v3

    .line 291
    iget-object v4, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v4, v4, Lcom/drivedeck/license/LicenseConfig;->product:Ljava/lang/String;

    const-string v5, "vin"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18

    const-string v5, "vin"

    goto :goto_b

    :cond_18
    const-string v5, "device"
    :try_end_f
    .catch Ljava/security/GeneralSecurityException; {:try_start_f .. :try_end_f} :catch_3
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_5
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    :goto_b
    move-object v6, v5

    const-wide/16 v18, 0x0

    move-object/from16 v5, p2

    move-object/from16 v16, v7

    move-object v7, v0

    move v2, v9

    move-object/from16 v20, v10

    move-wide/from16 v9, v18

    :try_start_10
    invoke-static/range {v3 .. v10}, Lcom/drivedeck/license/LicenseToken;->checkClaims(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_10
    .catch Ljava/security/GeneralSecurityException; {:try_start_10 .. :try_end_10} :catch_2
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_4
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 295
    move-object/from16 v7, v16

    goto :goto_d

    .line 293
    :catch_2
    move-exception v0

    goto :goto_c

    :catch_3
    move-exception v0

    move-object/from16 v20, v10

    .line 294
    :goto_c
    :try_start_11
    new-instance v2, Lcom/drivedeck/license/LicenseVerificationException;

    invoke-virtual {v0}, Ljava/security/GeneralSecurityException;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6388\u6743\u670d\u52a1\u5668\u54cd\u5e94\u6821\u9a8c\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/drivedeck/license/LicenseVerificationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 287
    :cond_19
    move v2, v9

    move-object/from16 v20, v10

    const/4 v5, 0x0

    move-object v7, v5

    .line 297
    :goto_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 298
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/drivedeck/license/LicenseClient;->mac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 299
    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "code"

    invoke-interface {v6, v8, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "issued"

    invoke-interface {v6, v8, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "proof"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "offline_device"

    .line 300
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "identity_type"

    invoke-interface {v0, v3, v15}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "vin_migration_pending"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 301
    if-eqz v7, :cond_1a

    const-string v3, "license_token"

    invoke-interface {v0, v3, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_e

    :cond_1a
    const-string v3, "license_token"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 302
    :goto_e
    invoke-interface {v12, v0}, Lcom/drivedeck/license/LicenseHooks;->onSaved(Landroid/content/SharedPreferences$Editor;)V

    .line 303
    iget-object v3, v1, Lcom/drivedeck/license/LicenseClient;->offlineLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_4
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 304
    :try_start_12
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 305
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, v1, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-wide v6, v0, Lcom/drivedeck/license/LicenseConfig;->offlineTtlMs:J

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    .line 306
    iput-boolean v2, v1, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    .line 307
    iput-boolean v2, v1, Lcom/drivedeck/license/LicenseClient;->graceSpent:Z

    .line 308
    monitor-exit v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    .line 309
    nop

    .line 313
    :try_start_13
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    .line 309
    monitor-exit p0

    const/4 v1, 0x1

    return v1

    .line 304
    :cond_1b
    :try_start_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "\u65e0\u6cd5\u4fdd\u5b58\u6388\u6743"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 308
    :catchall_1
    move-exception v0

    monitor-exit v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    :try_start_15
    throw v0

    .line 282
    :cond_1c
    move-object/from16 v20, v10

    new-instance v0, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u670d\u52a1\u5668\u6682\u65f6\u4e0d\u53ef\u7528\uff08"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 280
    :cond_1d
    move v2, v9

    move-object/from16 v20, v10

    iput-boolean v2, v1, Lcom/drivedeck/license/LicenseClient;->graceGranted:Z

    new-instance v0, Lcom/drivedeck/license/IdentityConflictException;

    invoke-direct {v0}, Lcom/drivedeck/license/IdentityConflictException;-><init>()V

    throw v0
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_4
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    .line 261
    :catchall_2
    move-exception v0

    move-object/from16 v20, v10

    move-object v2, v0

    if-eqz v4, :cond_1e

    :try_start_16
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    goto :goto_f

    :catchall_3
    move-exception v0

    move-object v3, v0

    :try_start_17
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    :goto_f
    throw v2
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_4
    .catchall {:try_start_17 .. :try_end_17} :catchall_5

    .line 310
    :catch_4
    move-exception v0

    goto :goto_10

    .line 313
    :catchall_4
    move-exception v0

    move-object/from16 v20, v10

    goto :goto_11

    .line 310
    :catch_5
    move-exception v0

    move-object/from16 v20, v10

    .line 311
    :goto_10
    if-nez p3, :cond_1f

    :try_start_18
    instance-of v2, v0, Ljavax/net/ssl/SSLException;

    if-nez v2, :cond_1f

    if-eqz v17, :cond_1f

    move-object/from16 v2, p1

    invoke-direct {v1, v2, v11, v14}, Lcom/drivedeck/license/LicenseClient;->offline(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    if-eqz v2, :cond_1f

    .line 313
    :try_start_19
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_6

    .line 311
    monitor-exit p0

    const/4 v1, 0x1

    return v1

    .line 312
    :cond_1f
    :try_start_1a
    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_5

    .line 313
    :catchall_5
    move-exception v0

    :goto_11
    :try_start_1b
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 231
    :cond_20
    :goto_12
    if-nez p3, :cond_21

    if-eqz v4, :cond_21

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_21

    invoke-direct {v1, v2, v11, v14}, Lcom/drivedeck/license/LicenseClient;->offline(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_6

    if-eqz v2, :cond_21

    monitor-exit p0

    const/4 v1, 0x1

    return v1

    .line 232
    :cond_21
    :try_start_1c
    new-instance v2, Lcom/drivedeck/license/DeviceIdentityException;

    invoke-interface/range {p4 .. p4}, Lcom/drivedeck/license/LicenseHooks;->identityName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u65e0\u6cd5\u8bfb\u53d6"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/drivedeck/license/DeviceIdentityException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 205
    :cond_22
    new-instance v2, Lcom/drivedeck/license/UpdateRequiredException;

    invoke-direct {v2, v0}, Lcom/drivedeck/license/UpdateRequiredException;-><init>(Lorg/json/JSONObject;)V

    throw v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_6

    .line 203
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public config()Lcom/drivedeck/license/LicenseConfig;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    return-object v0
.end method

.method public provisional()Z
    .locals 4

    .line 54
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    invoke-direct {p0}, Lcom/drivedeck/license/LicenseClient;->provisionalActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public remainingMs()J
    .locals 6

    .line 50
    iget-wide v0, p0, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 51
    invoke-direct {p0}, Lcom/drivedeck/license/LicenseClient;->provisionalActive()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/drivedeck/license/LicenseClient;->graceSince:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x927c0

    sub-long/2addr v4, v2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_0
    return-wide v0
.end method

.method public resumeOffline(Landroid/content/Context;Lcom/drivedeck/license/LicenseHooks;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/drivedeck/license/LicenseClient;->offlineLock:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_0
    invoke-interface {p2}, Lcom/drivedeck/license/LicenseHooks;->offlineAllowed()Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/drivedeck/license/LicenseClient;->cachedRequiredPolicy(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0, p1}, Lcom/drivedeck/license/LicenseClient;->saved(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "offline_device"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {p0, p1, p2, v2}, Lcom/drivedeck/license/LicenseClient;->offline(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    monitor-exit v0

    return v1

    .line 93
    :cond_2
    :goto_0
    monitor-exit v0

    return v1

    .line 96
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public saved(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 58
    invoke-direct {p0, p1}, Lcom/drivedeck/license/LicenseClient;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "code"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public updatePolicy(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/drivedeck/license/LicenseClient;->config:Lcom/drivedeck/license/LicenseConfig;

    iget-object v1, v1, Lcom/drivedeck/license/LicenseConfig;->apiBase:Ljava/lang/String;

    invoke-static {p1}, Lcom/drivedeck/license/LicenseClient;->versionCode(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "update-check?version_code="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 159
    const/16 v1, 0xbb8

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 160
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    .line 164
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 160
    const/4 p1, 0x0

    return-object p1

    .line 161
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/drivedeck/license/LicenseClient;->readJson(Ljava/io/InputStream;)Lorg/json/JSONObject;

    move-result-object v1

    .line 162
    invoke-direct {p0, p1, v1}, Lcom/drivedeck/license/LicenseClient;->rememberPolicy(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 163
    nop

    .line 164
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 163
    return-object v1

    .line 164
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method public valid()Z
    .locals 4

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/drivedeck/license/LicenseClient;->validUntil:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    invoke-direct {p0}, Lcom/drivedeck/license/LicenseClient;->provisionalActive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public verify(Landroid/content/Context;Ljava/lang/String;Lcom/drivedeck/license/LicenseHooks;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    new-instance v5, Lcom/drivedeck/license/LicenseClient$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/drivedeck/license/LicenseClient$$ExternalSyntheticLambda0;-><init>()V

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/drivedeck/license/LicenseClient;->check(Landroid/content/Context;Ljava/lang/String;ZLcom/drivedeck/license/LicenseHooks;Lcom/drivedeck/license/Progress;)Z

    move-result p1

    return p1
.end method
