.class final Lcom/drivedeck/rear/IconColor;
.super Ljava/lang/Object;
.source "IconColor.java"


# static fields
.field private static final HEADER:I = 0x10


# instance fields
.field private final data:[B

.field private final height:I

.field private final width:I


# direct methods
.method private constructor <init>([BII)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/drivedeck/rear/IconColor;->data:[B

    .line 14
    iput p2, p0, Lcom/drivedeck/rear/IconColor;->width:I

    .line 15
    iput p3, p0, Lcom/drivedeck/rear/IconColor;->height:I

    .line 16
    return-void
.end method

.method static capture(I)Lcom/drivedeck/rear/IconColor;
    .locals 10

    .line 21
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "screencap"

    const-string v2, "-d"

    invoke-static {p0}, Lcom/drivedeck/rear/DebugSnapshot;->displayId(I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    const/high16 v1, 0x4000000

    invoke-static {v1, p0}, Lcom/drivedeck/rear/DebugSnapshot;->read(I[Ljava/lang/String;)[B

    move-result-object p0

    .line 22
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 23
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 24
    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    if-lez v2, :cond_1

    if-lez v3, :cond_1

    array-length v1, p0

    int-to-long v4, v1

    int-to-long v6, v2

    int-to-long v8, v3

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x4

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x10

    add-long/2addr v6, v8

    cmp-long v1, v4, v6

    if-gez v1, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    new-instance v1, Lcom/drivedeck/rear/IconColor;

    invoke-direct {v1, p0, v2, v3}, Lcom/drivedeck/rear/IconColor;-><init>([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 24
    :cond_1
    :goto_0
    return-object v0

    .line 26
    :catch_0
    move-exception p0

    .line 27
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "icon colours: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "LynkStatic"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    return-object v0
.end method


# virtual methods
.method coloured(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Boolean;
    .locals 9

    .line 34
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 35
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 36
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    iget p1, v0, Landroid/graphics/Rect;->left:I

    if-ltz p1, :cond_5

    iget p1, v0, Landroid/graphics/Rect;->top:I

    if-ltz p1, :cond_5

    iget p1, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/drivedeck/rear/IconColor;->width:I

    if-gt p1, v1, :cond_5

    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/drivedeck/rear/IconColor;->height:I

    if-le p1, v1, :cond_0

    goto :goto_2

    .line 37
    :cond_0
    nop

    .line 38
    iget p1, v0, Landroid/graphics/Rect;->top:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    if-ge p1, v3, :cond_3

    .line 39
    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, p0, Lcom/drivedeck/rear/IconColor;->width:I

    mul-int/2addr v4, p1

    add-int/2addr v4, v3

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x10

    :goto_1
    iget v5, v0, Landroid/graphics/Rect;->right:I

    if-ge v3, v5, :cond_2

    .line 40
    iget-object v5, p0, Lcom/drivedeck/rear/IconColor;->data:[B

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0xff

    iget-object v6, p0, Lcom/drivedeck/rear/IconColor;->data:[B

    add-int/lit8 v7, v4, 0x1

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    iget-object v7, p0, Lcom/drivedeck/rear/IconColor;->data:[B

    add-int/lit8 v8, v4, 0x2

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    .line 41
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v8, v5

    const/16 v5, 0x5a

    if-le v8, v5, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 39
    :cond_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    .line 38
    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 43
    :cond_3
    mul-int/lit8 v2, v2, 0x64

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    mul-int/2addr p1, v0

    mul-int/lit8 p1, p1, 0x3

    if-lt v2, p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 36
    :cond_5
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method
