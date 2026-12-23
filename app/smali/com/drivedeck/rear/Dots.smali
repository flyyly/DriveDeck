.class final Lcom/drivedeck/rear/Dots;
.super Ljava/lang/Object;
.source "Dots.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/Dots$Bar;,
        Lcom/drivedeck/rear/Dots$Text;
    }
.end annotation


# static fields
.field private static final FONT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final RED:I = -0x1fcfd5

.field private static final face:Landroid/graphics/Path;

.field private static final m:Landroid/graphics/Matrix;

.field private static final tmp:Landroid/graphics/Path;

.field private static final top:Landroid/graphics/Path;


# direct methods
.method static bridge synthetic -$$Nest$sfgetFONT()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/drivedeck/rear/Dots;->FONT:Ljava/util/Map;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 25
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    .line 27
    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    const v1, 0x3e4ccccd    # 0.2f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    const v4, 0x3f333333    # 0.7f

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    const v4, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    const v5, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 28
    sget-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    const v2, 0x3dcccccd    # 0.1f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    sget-object v0, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 30
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Dots;->tmp:Landroid/graphics/Path;

    .line 31
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Dots;->m:Landroid/graphics/Matrix;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/drivedeck/rear/Dots;->FONT:Ljava/util/Map;

    .line 67
    const-string v6, "#...#"

    const-string v7, ".###."

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#...#"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x30

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 68
    const-string v7, "..#.."

    const-string v8, ".###."

    const-string v2, "..#.."

    const-string v3, ".##.."

    const-string v4, "..#.."

    const-string v5, "..#.."

    const-string v6, "..#.."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x31

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 69
    const-string v7, ".#..."

    const-string v8, "#####"

    const-string v2, ".###."

    const-string v3, "#...#"

    const-string v4, "....#"

    const-string v5, "...#."

    const-string v6, "..#.."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x32

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 70
    const-string v7, "#...#"

    const-string v8, ".###."

    const-string v2, "#####"

    const-string v3, "...#."

    const-string v4, "..#.."

    const-string v5, "...#."

    const-string v6, "....#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x33

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 71
    const-string v7, "...#."

    const-string v8, "...#."

    const-string v2, "...#."

    const-string v3, "..##."

    const-string v4, ".#.#."

    const-string v5, "#..#."

    const-string v6, "#####"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x34

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 72
    const-string v7, "#...#"

    const-string v8, ".###."

    const-string v2, "#####"

    const-string v3, "#...."

    const-string v4, "####."

    const-string v5, "....#"

    const-string v6, "....#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x35

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 73
    const-string v7, "#...#"

    const-string v8, ".###."

    const-string v2, "..##."

    const-string v3, ".#..."

    const-string v4, "#...."

    const-string v5, "####."

    const-string v6, "#...#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x36

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 74
    const-string v7, ".#..."

    const-string v8, ".#..."

    const-string v2, "#####"

    const-string v3, "....#"

    const-string v4, "...#."

    const-string v5, "..#.."

    const-string v6, ".#..."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x37

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 75
    const-string v7, "#...#"

    const-string v8, ".###."

    const-string v2, ".###."

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, ".###."

    const-string v6, "#...#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x38

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 76
    const-string v7, "...#."

    const-string v8, ".##.."

    const-string v2, ".###."

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, ".####"

    const-string v6, "....#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x39

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 77
    const-string v7, "..."

    const-string v8, "..."

    const-string v2, "..."

    const-string v3, "..."

    const-string v4, "..."

    const-string v5, "###"

    const-string v6, "..."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2d

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 78
    const-string v7, "..."

    const-string v8, "..."

    const-string v2, ".#."

    const-string v3, "#.#"

    const-string v4, ".#."

    const-string v5, "..."

    const-string v6, "..."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb0

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 79
    const-string v7, "#..##"

    const-string v8, "#..##"

    const-string v2, "##..#"

    const-string v3, "##..#"

    const-string v4, "...#."

    const-string v5, "..#.."

    const-string v6, ".#..."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x25

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 80
    const-string v7, "."

    const-string v8, "."

    const-string v2, "."

    const-string v3, "."

    const-string v4, "#"

    const-string v5, "."

    const-string v6, "#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 81
    const-string v7, "."

    const-string v8, "#"

    const-string v2, "."

    const-string v3, "."

    const-string v4, "."

    const-string v5, "."

    const-string v6, "."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 82
    const-string v7, ".."

    const-string v8, ".."

    const-string v2, ".."

    const-string v3, ".."

    const-string v4, ".."

    const-string v5, ".."

    const-string v6, ".."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 83
    const-string v7, "#...."

    const-string v8, "#####"

    const-string v2, "#...."

    const-string v3, "#...."

    const-string v4, "#...."

    const-string v5, "#...."

    const-string v6, "#...."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4c

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 84
    const-string v7, "..#.."

    const-string v8, "#####"

    const-string v2, "#####"

    const-string v3, "..#.."

    const-string v4, "..#.."

    const-string v5, "..#.."

    const-string v6, "..#.."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x49

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 85
    const-string v7, "#...#"

    const-string v8, "#...#"

    const-string v2, "#...#"

    const-string v3, "##..#"

    const-string v4, "#.#.#"

    const-string v5, "#..##"

    const-string v6, "#...#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4e

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 86
    const-string v7, "#...#"

    const-string v8, "#...#"

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, ".#.#."

    const-string v5, "..#.."

    const-string v6, ".#.#."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x58

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 87
    const-string v7, "#..#."

    const-string v8, "#...#"

    const-string v2, "#...#"

    const-string v3, "#..#."

    const-string v4, "#.#.."

    const-string v5, "##..."

    const-string v6, "#.#.."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4b

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 88
    const-string v7, "#...#"

    const-string v8, "#...#"

    const-string v2, "#...#"

    const-string v3, "##.##"

    const-string v4, "#.#.#"

    const-string v5, "#.#.#"

    const-string v6, "#...#"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x4d

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 89
    const-string v7, "#...#"

    const-string v8, ".###."

    const-string v2, ".###."

    const-string v3, "#...#"

    const-string v4, "#...."

    const-string v5, "#...."

    const-string v6, "#...."

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x43

    invoke-static {v1, v0}, Lcom/drivedeck/rear/Dots;->g(C[Ljava/lang/String;)V

    .line 90
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cells(Ljava/lang/String;)I
    .locals 6

    .line 94
    nop

    .line 95
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 96
    sget-object v3, Lcom/drivedeck/rear/Dots;->FONT:Ljava/util/Map;

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 97
    if-nez v3, :cond_0

    const/4 v3, 0x3

    goto :goto_1

    :cond_0
    aget-object v3, v3, v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ge v1, v4, :cond_1

    goto :goto_2

    :cond_1
    move v5, v0

    :goto_2
    add-int/2addr v3, v5

    add-int/2addr v2, v3

    .line 95
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 99
    :cond_2
    return v2
.end method

.method static crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V
    .locals 1

    .line 35
    sget-object v0, Lcom/drivedeck/rear/Dots;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, p3, p3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 36
    sget-object p3, Lcom/drivedeck/rear/Dots;->m:Landroid/graphics/Matrix;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 37
    sget-object p1, Lcom/drivedeck/rear/Dots;->face:Landroid/graphics/Path;

    sget-object p2, Lcom/drivedeck/rear/Dots;->m:Landroid/graphics/Matrix;

    sget-object p3, Lcom/drivedeck/rear/Dots;->tmp:Landroid/graphics/Path;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 38
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    invoke-virtual {p5, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    sget-object p1, Lcom/drivedeck/rear/Dots;->tmp:Landroid/graphics/Path;

    invoke-virtual {p0, p1, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 41
    invoke-static {p4}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    const/16 p2, 0xc8

    if-le p1, p2, :cond_0

    .line 42
    sget-object p1, Lcom/drivedeck/rear/Dots;->top:Landroid/graphics/Path;

    sget-object p2, Lcom/drivedeck/rear/Dots;->m:Landroid/graphics/Matrix;

    sget-object p3, Lcom/drivedeck/rear/Dots;->tmp:Landroid/graphics/Path;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 43
    invoke-static {p4}, Lcom/drivedeck/rear/Dots;->lighten(I)I

    move-result p1

    invoke-virtual {p5, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    sget-object p1, Lcom/drivedeck/rear/Dots;->tmp:Landroid/graphics/Path;

    invoke-virtual {p0, p1, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 46
    :cond_0
    return-void
.end method

.method private static varargs g(C[Ljava/lang/String;)V
    .locals 1

    .line 65
    sget-object v0, Lcom/drivedeck/rear/Dots;->FONT:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static glow(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .locals 9

    .line 50
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    const v0, -0x4f1be3d6

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 52
    new-instance v0, Landroid/graphics/BlurMaskFilter;

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, p3

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v0, v1, v2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 53
    add-float v6, p1, p3

    add-float v7, p2, p3

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v8, p4

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 54
    const/4 p0, 0x0

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 55
    return-void
.end method

.method static lighten(I)I
    .locals 4

    .line 58
    const v0, -0x1fcfd5

    if-ne p0, v0, :cond_0

    const p0, -0xc657d

    return p0

    .line 59
    :cond_0
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    .line 60
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    rsub-int v3, v0, 0xff

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v0, v3

    rsub-int v3, v1, 0xff

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v1, v3

    rsub-int v3, v2, 0xff

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v2, v3

    invoke-static {p0, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method static text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILjava/lang/String;ZLandroid/graphics/Paint;)V
    .locals 18

    .line 104
    move-object/from16 v0, p6

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 105
    const v2, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, p4

    .line 106
    const/4 v9, 0x0

    move v10, v9

    :goto_0
    const/4 v3, 0x2

    if-ge v10, v3, :cond_b

    .line 107
    nop

    .line 108
    move/from16 v12, p2

    move v11, v9

    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v11, v3, :cond_a

    .line 109
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 110
    sget-object v4, Lcom/drivedeck/rear/Dots;->FONT:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    check-cast v13, [Ljava/lang/String;

    .line 111
    if-nez v13, :cond_0

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v3, v3, p4

    add-float/2addr v12, v3

    goto/16 :goto_9

    .line 112
    :cond_0
    const/4 v14, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_1

    move v15, v14

    goto :goto_2

    :cond_1
    move v15, v9

    .line 113
    :goto_2
    move v8, v9

    :goto_3
    const/4 v3, 0x7

    if-ge v8, v3, :cond_9

    .line 114
    move v7, v9

    :goto_4
    aget-object v3, v13, v8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v7, v3, :cond_8

    .line 115
    aget-object v3, v13, v8

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    if-ne v3, v4, :cond_2

    move v3, v14

    goto :goto_5

    :cond_2
    move v3, v9

    .line 116
    :goto_5
    int-to-float v4, v7

    mul-float v4, v4, p4

    add-float/2addr v4, v12

    int-to-float v5, v8

    mul-float v5, v5, p4

    add-float v5, p3, v5

    .line 117
    if-nez v10, :cond_4

    if-eqz v3, :cond_3

    if-eqz v15, :cond_3

    move-object/from16 v6, p0

    move-object/from16 v3, p8

    invoke-static {v6, v4, v5, v2, v3}, Lcom/drivedeck/rear/Dots;->glow(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    goto :goto_6

    :cond_3
    move-object/from16 v6, p0

    move-object/from16 v3, p8

    :goto_6
    move/from16 v17, v7

    move/from16 v16, v8

    goto :goto_8

    .line 118
    :cond_4
    move-object/from16 v6, p0

    if-eqz v3, :cond_6

    if-eqz v15, :cond_5

    const v3, -0x1fcfd5

    move/from16 v16, v3

    goto :goto_7

    :cond_5
    move/from16 v16, p5

    :goto_7
    move-object/from16 v3, p0

    move v6, v2

    move/from16 v17, v7

    move/from16 v7, v16

    move/from16 v16, v8

    move-object/from16 v8, p8

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    goto :goto_8

    .line 119
    :cond_6
    move/from16 v17, v7

    move/from16 v16, v8

    if-eqz p7, :cond_7

    const v7, 0xdffffff

    move-object/from16 v3, p0

    move v6, v2

    move-object/from16 v8, p8

    invoke-static/range {v3 .. v8}, Lcom/drivedeck/rear/Dots;->crystal(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    .line 114
    :cond_7
    :goto_8
    add-int/lit8 v7, v17, 0x1

    move/from16 v8, v16

    goto :goto_4

    .line 113
    :cond_8
    move/from16 v16, v8

    add-int/lit8 v8, v16, 0x1

    goto :goto_3

    .line 121
    :cond_9
    aget-object v3, v13, v9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v14

    int-to-float v3, v3

    mul-float v3, v3, p4

    add-float/2addr v12, v3

    .line 108
    :goto_9
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    .line 106
    :cond_a
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 124
    :cond_b
    return-void
.end method
