.class final Lcom/drivedeck/rear/HkSession;
.super Ljava/lang/Object;
.source "HkSession.java"


# instance fields
.field private volatile closed:Z

.field private volatile connection:Ljava/net/HttpURLConnection;

.field private key:[B

.field private final rng:Ljava/security/SecureRandom;

.field private room:Ljava/lang/String;

.field private shortCode:Ljava/lang/String;

.field private final used:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->rng:Ljava/security/SecureRandom;

    .line 17
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->used:Ljava/util/Set;

    .line 21
    invoke-direct {p0}, Lcom/drivedeck/rear/HkSession;->resetCode()V

    .line 22
    return-void
.end method

.method private cipher(I[BLjava/lang/String;)Ljavax/crypto/Cipher;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 88
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    iget-object v2, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    const-string v3, "AES"

    invoke-direct {v1, v2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v2, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v3, 0x80

    invoke-direct {v2, v3, p2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v0, p1, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 89
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    return-object v0
.end method

.method private hexHash([B)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 30
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private pair([BLcom/drivedeck/rear/DebugLink;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    array-length v0, p1

    const/16 v1, 0x67

    if-ne v0, v1, :cond_5

    invoke-virtual {p2}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 36
    :cond_0
    array-length v0, p1

    const/16 v2, 0xc

    invoke-static {p1, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 37
    const-string v3, "EC"

    invoke-static {v3}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v4

    new-instance v5, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v5, v0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {v4, v5}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v4

    .line 38
    invoke-static {v3}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    .line 39
    new-instance v5, Ljava/security/spec/ECGenParameterSpec;

    const-string v6, "secp256r1"

    invoke-direct {v5, v6}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 40
    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v3

    .line 41
    const-string v5, "ECDH"

    invoke-static {v5}, Ljavax/crypto/KeyAgreement;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyAgreement;

    move-result-object v5

    .line 42
    invoke-virtual {v3}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljavax/crypto/KeyAgreement;->init(Ljava/security/Key;)V

    const/4 v6, 0x1

    invoke-virtual {v5, v4, v6}, Ljavax/crypto/KeyAgreement;->doPhase(Ljava/security/Key;Z)Ljava/security/Key;

    .line 43
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 44
    invoke-virtual {v4, p1}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v3}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v6

    invoke-interface {v6}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/security/MessageDigest;->update([B)V

    .line 45
    invoke-virtual {v5}, Ljavax/crypto/KeyAgreement;->generateSecret()[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    .line 46
    nop

    .line 48
    :try_start_0
    invoke-virtual {p2, v0}, Lcom/drivedeck/rear/DebugLink;->trusted([B)Z

    move-result v0

    .line 49
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    .line 50
    const/4 v5, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v1

    const/16 v3, 0x5b

    invoke-static {v1, v5, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 51
    :cond_1
    invoke-static {p1, v2, v1, v5}, Ljava/util/Arrays;->fill([BIIB)V

    .line 52
    :goto_0
    const-string v1, "answer"

    invoke-direct {p0, v1, p1}, Lcom/drivedeck/rear/HkSession;->post(Ljava/lang/String;[B)[B

    .line 53
    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 54
    iput-object v4, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    .line 55
    iget-object p1, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/HkSession;->hexHash([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/HkSession;->room:Ljava/lang/String;

    .line 56
    const-string p1, "\u5df2\u8fde\u63a5"

    invoke-virtual {p2, p1}, Lcom/drivedeck/rear/DebugLink;->paired(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_2
    iget-object p1, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/drivedeck/rear/HkSession;->resetCode()V

    invoke-virtual {p0}, Lcom/drivedeck/rear/HkSession;->code()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/drivedeck/rear/DebugLink;->paired(Ljava/lang/String;)V

    .line 61
    :cond_3
    return-void

    .line 59
    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/drivedeck/rear/HkSession;->resetCode()V

    invoke-virtual {p0}, Lcom/drivedeck/rear/HkSession;->code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/drivedeck/rear/DebugLink;->paired(Ljava/lang/String;)V

    .line 60
    :cond_4
    throw p1

    .line 35
    :cond_5
    :goto_1
    return-void
.end method

.method private post(Ljava/lang/String;[B)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    iget-boolean v0, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-nez v0, :cond_9

    .line 64
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://linx.558155.xyz/rear-v1/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 65
    iput-object p1, p0, Lcom/drivedeck/rear/HkSession;->connection:Ljava/net/HttpURLConnection;

    .line 67
    const/4 v0, 0x0

    :try_start_0
    iget-boolean v1, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-nez v1, :cond_8

    .line 68
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 69
    const/16 v2, 0x1b58

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x55f0

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 70
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v2, "POST"

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 71
    const-string v2, "Content-Type"

    const-string v3, "application/octet-stream"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v2, "X-Session"

    iget-object v3, p0, Lcom/drivedeck/rear/HkSession;->room:Ljava/lang/String;

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    array-length v2, p2

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 73
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    invoke-virtual {v2, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v2, :cond_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 74
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    const/16 v2, 0xcc

    if-ne p2, v2, :cond_1

    .line 84
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->connection:Ljava/net/HttpURLConnection;

    .line 74
    return-object v0

    .line 75
    :cond_1
    :try_start_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    const/16 v2, 0xc8

    if-ne p2, v2, :cond_6

    .line 76
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    :try_start_4
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 77
    const/16 v3, 0x200

    :try_start_5
    new-array v4, v3, [B

    .line 78
    :goto_0
    invoke-virtual {p2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 79
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    add-int/2addr v6, v5

    if-gt v6, v3, :cond_2

    .line 80
    invoke-virtual {v2, v4, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 79
    :cond_2
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    .line 82
    :cond_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 83
    :try_start_6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz p2, :cond_4

    :try_start_7
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 84
    :cond_4
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->connection:Ljava/net/HttpURLConnection;

    .line 82
    return-object v1

    .line 76
    :catchall_0
    move-exception v1

    :try_start_8
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_9
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz p2, :cond_5

    :try_start_a
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p2

    :try_start_b
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v1

    .line 75
    :cond_6
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2}, Ljava/io/IOException;-><init>()V

    throw p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 73
    :catchall_4
    move-exception p2

    if-eqz v2, :cond_7

    :try_start_c
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v1

    :try_start_d
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw p2

    .line 67
    :cond_8
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2}, Ljava/io/IOException;-><init>()V

    throw p2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 84
    :catchall_6
    move-exception p2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->connection:Ljava/net/HttpURLConnection;

    throw p2

    .line 63
    :cond_9
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private resetCode()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lcom/drivedeck/rear/HkSession;->rng:Ljava/security/SecureRandom;

    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%04d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->shortCode:Ljava/lang/String;

    .line 25
    iget-object v0, p0, Lcom/drivedeck/rear/HkSession;->shortCode:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "assist-v1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/drivedeck/rear/HkSession;->hexHash([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/HkSession;->room:Ljava/lang/String;

    .line 26
    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 111
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    .line 112
    iget-object v0, p0, Lcom/drivedeck/rear/HkSession;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    :cond_0
    return-void
.end method

.method code()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/drivedeck/rear/HkSession;->shortCode:Ljava/lang/String;

    return-object v0
.end method

.method poll(Lcom/drivedeck/rear/DebugLink;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    const/4 v0, 0x0

    new-array v1, v0, [B

    const-string v2, "poll"

    invoke-direct {p0, v2, v1}, Lcom/drivedeck/rear/HkSession;->post(Ljava/lang/String;[B)[B

    move-result-object v1

    .line 93
    if-eqz v1, :cond_6

    array-length v2, v1

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_6

    iget-boolean v2, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 94
    :cond_0
    iget-object v2, p0, Lcom/drivedeck/rear/HkSession;->key:[B

    if-nez v2, :cond_1

    invoke-direct {p0, v1, p1}, Lcom/drivedeck/rear/HkSession;->pair([BLcom/drivedeck/rear/DebugLink;)V

    return-void

    .line 95
    :cond_1
    const/16 v2, 0xc

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    .line 96
    const/16 v4, 0xb

    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v4

    .line 97
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x2

    const-string v7, "request"

    invoke-direct {p0, v6, v3, v7}, Lcom/drivedeck/rear/HkSession;->cipher(I[BLjava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v6

    array-length v7, v1

    sub-int/2addr v7, v2

    invoke-virtual {v6, v1, v2, v7}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v1

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v1, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 98
    iget-object v1, p0, Lcom/drivedeck/rear/HkSession;->used:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_3

    .line 100
    :cond_2
    :try_start_0
    invoke-virtual {p1, v5}, Lcom/drivedeck/rear/DebugLink;->dispatch(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    nop

    :goto_0
    move-object v6, v1

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-static {v1}, Lcom/drivedeck/rear/DebugSnapshot;->reason(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ERROR:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    goto :goto_0

    .line 102
    :goto_1
    invoke-virtual {p1}, Lcom/drivedeck/rear/DebugLink;->active()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/drivedeck/rear/HkSession;->closed:Z

    if-eqz p1, :cond_3

    goto :goto_2

    .line 103
    :cond_3
    new-array p1, v2, [B

    iget-object v1, p0, Lcom/drivedeck/rear/HkSession;->rng:Ljava/security/SecureRandom;

    invoke-virtual {v1, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "response:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-direct {p0, v4, p1, v1}, Lcom/drivedeck/rear/HkSession;->cipher(I[BLjava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    .line 105
    array-length v1, v6

    invoke-virtual {v5, v1}, Ljavax/crypto/Cipher;->getOutputSize(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x18

    new-array v1, v1, [B

    .line 106
    invoke-static {v3, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p1, v0, v1, v2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    array-length v8, v6

    const/16 v10, 0x18

    const/4 v7, 0x0

    move-object v9, v1

    invoke-virtual/range {v5 .. v10}, Ljavax/crypto/Cipher;->doFinal([BII[BI)I

    .line 108
    const-string p1, "answer"

    invoke-direct {p0, p1, v1}, Lcom/drivedeck/rear/HkSession;->post(Ljava/lang/String;[B)[B

    .line 109
    return-void

    .line 102
    :cond_4
    :goto_2
    return-void

    .line 98
    :cond_5
    :goto_3
    return-void

    .line 93
    :cond_6
    :goto_4
    return-void
.end method
