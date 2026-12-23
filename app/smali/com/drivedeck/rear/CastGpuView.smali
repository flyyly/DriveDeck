.class final Lcom/drivedeck/rear/CastGpuView;
.super Landroid/opengl/GLSurfaceView;
.source "CastGpuView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/drivedeck/rear/CastGpuView$Listener;
    }
.end annotation


# instance fields
.field volatile frames:J

.field private volatile geometry:[F

.field private hasFrame:Z

.field private haveProbe:Z

.field private lastProbe:J

.field private lastStamp:J

.field private final listener:Lcom/drivedeck/rear/CastGpuView$Listener;

.field private observedTap:J

.field private outputHeight:I

.field private outputWidth:I

.field private volatile pageTapAt:J

.field private paletteFramebuffer:I

.field private paletteIndex:I

.field private paletteProgram:I

.field private paletteReady:Z

.field private final paletteTextures:[I

.field private final previousProbe:[B

.field private final probe:Ljava/nio/ByteBuffer;

.field private producer:Landroid/view/Surface;

.field private program:I

.field private final quad:Ljava/nio/FloatBuffer;

.field private final redraw:Ljava/lang/Runnable;

.field private settleUntil:J

.field private final sourceHeight:I

.field private final sourceWidth:I

.field private stableProbes:I

.field private volatile surfaceActive:Z

.field private volatile texture:Landroid/graphics/SurfaceTexture;

.field private textureId:I

.field private final transform:[F

.field private waitingForPage:Z


# direct methods
.method public static synthetic $r8$lambda$3nbo3dN5KsXJQUtysIuTidDA9e8(Lcom/drivedeck/rear/CastGpuView;)V
    .locals 0

    invoke-direct {p0}, Lcom/drivedeck/rear/CastGpuView;->releaseInput()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;IILcom/drivedeck/rear/CastGpuView$Listener;)V
    .locals 1

    .line 48
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 19
    const/16 p1, 0x20

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    .line 22
    const/16 p1, 0xa

    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->geometry:[F

    .line 31
    const/4 p1, 0x3

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    .line 36
    const/16 p1, 0x100

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    .line 37
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->previousProbe:[B

    .line 45
    const/16 p1, 0x10

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->transform:[F

    .line 255
    new-instance p1, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda5;-><init>(Lcom/drivedeck/rear/CastGpuView;)V

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    .line 49
    iput p2, p0, Lcom/drivedeck/rear/CastGpuView;->sourceWidth:I

    .line 50
    iput p3, p0, Lcom/drivedeck/rear/CastGpuView;->sourceHeight:I

    .line 51
    iput-object p4, p0, Lcom/drivedeck/rear/CastGpuView;->listener:Lcom/drivedeck/rear/CastGpuView$Listener;

    .line 52
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->setEGLContextClientVersion(I)V

    .line 53
    invoke-virtual {p0, p0}, Lcom/drivedeck/rear/CastGpuView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 54
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->setRenderMode(I)V

    .line 55
    return-void

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data
.end method

.method private drawQuad(I)V
    .locals 7

    .line 248
    const-string v0, "pos"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    .line 249
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 250
    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 251
    const/4 v5, 0x0

    iget-object v6, p0, Lcom/drivedeck/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 252
    const/4 p1, 0x5

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 253
    return-void
.end method

.method private initPalette()V
    .locals 18

    .line 124
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/drivedeck/rear/CastGpuView;->paletteReady:Z

    .line 125
    iput v1, v0, Lcom/drivedeck/rear/CastGpuView;->paletteIndex:I

    .line 126
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    .line 127
    iget v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const v3, 0x8b31

    const-string v4, "attribute vec2 pos; varying float row; void main(){gl_Position=vec4(pos,0.,1.);row=(1.-pos.y)*.5;}"

    invoke-static {v3, v4}, Lcom/drivedeck/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 129
    iget v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const v3, 0x8b30

    const-string v4, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nvarying float row; uniform samplerExternalOES image; uniform sampler2D previous;uniform mat4 transform; uniform vec4 source; uniform float blend; uniform vec2 cut;vec3 at(float y){y=clamp(y,0.,1.-cut.y);y+=step(cut.x,y)*cut.y;return texture2D(image,(transform*vec4(source.x,1.-clamp(y,0.,1.),0.,1.)).xy).rgb;}void main(){vec3 base=vec3(0.),ambient=vec3(0.);for(int i=0;i<12;i++)base+=at((float(i)+.5)/12.);float y=(row*source.y-source.z)/source.w;for(int j=-4;j<=4;j++)ambient+=at(y+float(j)*.033);vec3 next=mix(base/12.,ambient/9.,.28);vec3 old=texture2D(previous,vec2(.5,1.-row)).rgb;gl_FragColor=vec4(mix(old,next,blend),1.);}"

    invoke-static {v3, v4}, Lcom/drivedeck/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 141
    iget v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 142
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 143
    iget v4, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const v5, 0x8b82

    invoke-static {v4, v5, v3, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 144
    aget v4, v3, v1

    if-eqz v4, :cond_1

    .line 145
    iget-object v4, v0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    invoke-static {v4, v5, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 146
    iget-object v4, v0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    array-length v5, v4

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_0

    aget v7, v4, v6

    .line 147
    const/16 v8, 0xde1

    invoke-static {v8, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 148
    const/16 v16, 0x1401

    const/16 v17, 0x0

    const/16 v9, 0xde1

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/4 v12, 0x1

    const/16 v13, 0x40

    const/4 v14, 0x0

    const/16 v15, 0x1908

    invoke-static/range {v9 .. v17}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 149
    const/16 v7, 0x2801

    const/16 v9, 0x2601

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 150
    const/16 v7, 0x2800

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 151
    const/16 v7, 0x2802

    const v9, 0x812f

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 152
    const/16 v7, 0x2803

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 146
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 154
    :cond_0
    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 155
    aget v1, v3, v1

    iput v1, v0, Lcom/drivedeck/rear/CastGpuView;->paletteFramebuffer:I

    .line 156
    return-void

    .line 144
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    iget v0, v0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private releaseInput()V
    .locals 3

    .line 287
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/CastGpuView;->hasFrame:Z

    .line 288
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->producer:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 290
    iput-object v1, p0, Lcom/drivedeck/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 291
    new-instance v2, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda2;-><init>(Lcom/drivedeck/rear/CastGpuView;Landroid/view/Surface;)V

    invoke-virtual {p0, v2}, Lcom/drivedeck/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    .line 293
    :cond_0
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 294
    if-eqz v0, :cond_1

    .line 295
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 296
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 297
    :goto_1
    iput-object v1, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 299
    :cond_1
    return-void
.end method

.method private renderPalette([FIF)V
    .locals 8

    .line 159
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->paletteFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 160
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    aget p2, v0, p2

    const v0, 0x8ce0

    const/16 v2, 0xde1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, p2, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 162
    const/16 p2, 0x40

    const/4 v0, 0x1

    invoke-static {v3, v3, v0, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 163
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 164
    const p2, 0x84c0

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 165
    const p2, 0x8d65

    iget v4, p0, Lcom/drivedeck/rear/CastGpuView;->textureId:I

    invoke-static {p2, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 166
    const p2, 0x84c1

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 167
    iget-object p2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    iget v4, p0, Lcom/drivedeck/rear/CastGpuView;->paletteIndex:I

    aget p2, p2, v4

    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 168
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const-string v2, "previous"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 169
    aget p2, p1, v3

    const/4 v2, 0x4

    aget v2, p1, v2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    aget v2, p1, v3

    sub-float/2addr p2, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p2, v2

    const/4 v2, 0x2

    aget v2, p1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr p2, v2

    .line 170
    iget v2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const-string v5, "source"

    invoke-static {v2, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iget v5, p0, Lcom/drivedeck/rear/CastGpuView;->outputHeight:I

    int-to-float v5, v5

    aget v6, p1, v0

    const/4 v7, 0x3

    aget v7, p1, v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v2, p2, v5, v6, v4}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 171
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const-string v2, "blend"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 172
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const-string p3, "cut"

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    const/16 p3, 0x8

    aget p3, p1, p3

    const/16 v2, 0x9

    aget p1, p1, v2

    invoke-static {p2, p3, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 173
    iget p1, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    const-string p2, "transform"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/drivedeck/rear/CastGpuView;->transform:[F

    invoke-static {p1, v0, v3, p2, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 174
    iget p1, p0, Lcom/drivedeck/rear/CastGpuView;->paletteProgram:I

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->drawQuad(I)V

    .line 176
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 177
    iget p1, p0, Lcom/drivedeck/rear/CastGpuView;->outputWidth:I

    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->outputHeight:I

    invoke-static {v3, v3, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 178
    return-void
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 2

    .line 63
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 64
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 65
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 66
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 67
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 68
    aget p1, p1, v1

    if-eqz p1, :cond_0

    .line 69
    return p0

    .line 68
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private take(Landroid/graphics/SurfaceTexture;Z)V
    .locals 5

    .line 260
    const-string v0, "LynkCast"

    iget-boolean v1, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    if-eq v1, p1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    nop

    .line 267
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    .line 268
    if-eqz p2, :cond_1

    iget-wide v3, p0, Lcom/drivedeck/rear/CastGpuView;->lastStamp:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    return-void

    .line 269
    :cond_1
    if-eqz p2, :cond_2

    const-string p2, "took a picture nobody announced"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    :cond_2
    iput-wide v1, p0, Lcom/drivedeck/rear/CastGpuView;->lastStamp:J

    .line 271
    iget-object p2, p0, Lcom/drivedeck/rear/CastGpuView;->transform:[F

    invoke-virtual {p1, p2}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 272
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/drivedeck/rear/CastGpuView;->hasFrame:Z

    .line 273
    iget-wide p1, p0, Lcom/drivedeck/rear/CastGpuView;->frames:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/drivedeck/rear/CastGpuView;->frames:J

    .line 274
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x1c2

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/drivedeck/rear/CastGpuView;->settleUntil:J

    .line 275
    return-void

    .line 263
    :catch_0
    move-exception p1

    .line 264
    const-string p2, "frame update skipped"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 265
    return-void

    .line 260
    :cond_3
    :goto_0
    return-void
.end method

.method private updatePalette([F)V
    .locals 19

    .line 181
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 182
    iget-wide v4, v0, Lcom/drivedeck/rear/CastGpuView;->pageTapAt:J

    .line 183
    iget-wide v6, v0, Lcom/drivedeck/rear/CastGpuView;->observedTap:J

    cmp-long v6, v4, v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    .line 184
    iput-wide v4, v0, Lcom/drivedeck/rear/CastGpuView;->observedTap:J

    .line 185
    iget-boolean v6, v0, Lcom/drivedeck/rear/CastGpuView;->paletteReady:Z

    iput-boolean v6, v0, Lcom/drivedeck/rear/CastGpuView;->waitingForPage:Z

    .line 186
    iput v7, v0, Lcom/drivedeck/rear/CastGpuView;->stableProbes:I

    .line 187
    iput-boolean v7, v0, Lcom/drivedeck/rear/CastGpuView;->haveProbe:Z

    .line 188
    const-wide/16 v8, 0x0

    iput-wide v8, v0, Lcom/drivedeck/rear/CastGpuView;->lastProbe:J

    .line 190
    :cond_0
    iget-boolean v6, v0, Lcom/drivedeck/rear/CastGpuView;->waitingForPage:Z

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    if-eqz v6, :cond_8

    .line 191
    iget-wide v10, v0, Lcom/drivedeck/rear/CastGpuView;->lastProbe:J

    sub-long v10, v2, v10

    const-wide/16 v12, 0x55

    cmp-long v6, v10, v12

    const/4 v10, 0x3

    if-ltz v6, :cond_4

    .line 192
    iput-wide v2, v0, Lcom/drivedeck/rear/CastGpuView;->lastProbe:J

    .line 193
    const/4 v6, 0x2

    invoke-direct {v0, v1, v6, v8}, Lcom/drivedeck/rear/CastGpuView;->renderPalette([FIF)V

    .line 194
    iget v6, v0, Lcom/drivedeck/rear/CastGpuView;->paletteFramebuffer:I

    const v11, 0x8d40

    invoke-static {v11, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 195
    iget-object v6, v0, Lcom/drivedeck/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 196
    const/16 v17, 0x1401

    iget-object v6, v0, Lcom/drivedeck/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v15, 0x40

    const/16 v16, 0x1908

    move-object/from16 v18, v6

    invoke-static/range {v12 .. v18}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 197
    invoke-static {v11, v7}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 198
    nop

    .line 199
    move v6, v7

    move v11, v6

    :goto_0
    iget-object v12, v0, Lcom/drivedeck/rear/CastGpuView;->previousProbe:[B

    array-length v12, v12

    if-ge v6, v12, :cond_2

    .line 200
    iget-object v12, v0, Lcom/drivedeck/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v12, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v12

    .line 201
    rem-int/lit8 v13, v6, 0x4

    if-eq v13, v10, :cond_1

    and-int/lit16 v13, v12, 0xff

    iget-object v14, v0, Lcom/drivedeck/rear/CastGpuView;->previousProbe:[B

    aget-byte v14, v14, v6

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    add-int/2addr v11, v13

    .line 202
    :cond_1
    iget-object v13, v0, Lcom/drivedeck/rear/CastGpuView;->previousProbe:[B

    aput-byte v12, v13, v6

    .line 199
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 204
    :cond_2
    iget-boolean v6, v0, Lcom/drivedeck/rear/CastGpuView;->haveProbe:Z

    if-eqz v6, :cond_3

    const/16 v6, 0x180

    if-ge v11, v6, :cond_3

    iget v6, v0, Lcom/drivedeck/rear/CastGpuView;->stableProbes:I

    add-int/2addr v6, v9

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_1
    iput v6, v0, Lcom/drivedeck/rear/CastGpuView;->stableProbes:I

    .line 205
    iput-boolean v9, v0, Lcom/drivedeck/rear/CastGpuView;->haveProbe:Z

    .line 207
    :cond_4
    sub-long v4, v2, v4

    const-wide/16 v11, 0x1c2

    cmp-long v6, v4, v11

    if-ltz v6, :cond_5

    iget v6, v0, Lcom/drivedeck/rear/CastGpuView;->stableProbes:I

    if-ge v6, v10, :cond_6

    :cond_5
    const-wide/16 v10, 0x640

    cmp-long v4, v4, v10

    if-ltz v4, :cond_7

    .line 208
    :cond_6
    iput-boolean v7, v0, Lcom/drivedeck/rear/CastGpuView;->waitingForPage:Z

    .line 209
    const-wide/16 v4, 0x28a

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/drivedeck/rear/CastGpuView;->settleUntil:J

    goto :goto_2

    .line 210
    :cond_7
    return-void

    .line 212
    :cond_8
    :goto_2
    iget v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteIndex:I

    rsub-int/lit8 v2, v2, 0x1

    .line 213
    iget-boolean v3, v0, Lcom/drivedeck/rear/CastGpuView;->paletteReady:Z

    if-eqz v3, :cond_9

    const v8, 0x3de147ae    # 0.11f

    :cond_9
    invoke-direct {v0, v1, v2, v8}, Lcom/drivedeck/rear/CastGpuView;->renderPalette([FIF)V

    .line 214
    iput v2, v0, Lcom/drivedeck/rear/CastGpuView;->paletteIndex:I

    .line 215
    iput-boolean v9, v0, Lcom/drivedeck/rear/CastGpuView;->paletteReady:Z

    .line 216
    return-void
.end method


# virtual methods
.method geometry([F)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->geometry:[F

    .line 59
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastGpuView;->requestRender()V

    .line 60
    return-void
.end method

.method holdForPageChange()V
    .locals 2

    .line 40
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/drivedeck/rear/CastGpuView;->pageTapAt:J

    .line 41
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastGpuView;->requestRender()V

    .line 42
    return-void
.end method

.method synthetic lambda$lookForFrame$3$com-drivedeck-rear-CastGpuView()V
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/drivedeck/rear/CastGpuView;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$onSurfaceCreated$0$com-drivedeck-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 115
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/drivedeck/rear/CastGpuView;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$onSurfaceCreated$1$com-drivedeck-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    new-instance v0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda6;-><init>(Lcom/drivedeck/rear/CastGpuView;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 116
    iget-boolean p1, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/drivedeck/rear/CastGpuView;->requestRender()V

    .line 117
    :cond_1
    return-void
.end method

.method synthetic lambda$onSurfaceCreated$2$com-drivedeck-rear-CastGpuView(Landroid/view/Surface;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->listener:Lcom/drivedeck/rear/CastGpuView$Listener;

    invoke-interface {v0, p1}, Lcom/drivedeck/rear/CastGpuView$Listener;->ready(Landroid/view/Surface;)V

    return-void
.end method

.method synthetic lambda$releaseInput$4$com-drivedeck-rear-CastGpuView(Landroid/view/Surface;)V
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->listener:Lcom/drivedeck/rear/CastGpuView$Listener;

    invoke-interface {v0, p1}, Lcom/drivedeck/rear/CastGpuView$Listener;->gone(Landroid/view/Surface;)V

    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    return-void
.end method

.method lookForFrame()V
    .locals 1

    .line 281
    iget-boolean v0, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 282
    :cond_0
    new-instance v0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda1;-><init>(Lcom/drivedeck/rear/CastGpuView;)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 283
    invoke-virtual {p0}, Lcom/drivedeck/rear/CastGpuView;->requestRender()V

    .line 284
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 302
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    .line 303
    new-instance v0, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda0;-><init>(Lcom/drivedeck/rear/CastGpuView;)V

    invoke-virtual {p0, v0}, Lcom/drivedeck/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 304
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    .line 305
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 5

    .line 225
    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 226
    iget-boolean p1, p0, Lcom/drivedeck/rear/CastGpuView;->hasFrame:Z

    if-nez p1, :cond_0

    return-void

    .line 227
    :cond_0
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->geometry:[F

    .line 228
    invoke-direct {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->updatePalette([F)V

    .line 229
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 230
    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 231
    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->paletteTextures:[I

    iget v1, p0, Lcom/drivedeck/rear/CastGpuView;->paletteIndex:I

    aget v0, v0, v1

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 232
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v1, "palette"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 233
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 234
    const v0, 0x8d65

    iget v2, p0, Lcom/drivedeck/rear/CastGpuView;->textureId:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 235
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v2, "size"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iget v2, p0, Lcom/drivedeck/rear/CastGpuView;->outputWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/drivedeck/rear/CastGpuView;->outputHeight:I

    int-to-float v3, v3

    invoke-static {v0, v2, v3}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 236
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v2, "frame"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 237
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v3, "clip"

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v0, v1, p1, v3}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 238
    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v3, "cut"

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/16 v3, 0x8

    aget v3, p1, v3

    const/16 v4, 0x9

    aget p1, p1, v4

    invoke-static {v0, v3, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 239
    iget p1, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const-string v0, "transform"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/drivedeck/rear/CastGpuView;->transform:[F

    invoke-static {p1, v1, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 240
    iget p1, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    invoke-direct {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->drawQuad(I)V

    .line 241
    iget-boolean p1, p0, Lcom/drivedeck/rear/CastGpuView;->waitingForPage:Z

    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/drivedeck/rear/CastGpuView;->settleUntil:J

    cmp-long p1, v0, v2

    if-gez p1, :cond_3

    .line 242
    :cond_1
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/drivedeck/rear/CastGpuView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 243
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    iget-boolean v0, p0, Lcom/drivedeck/rear/CastGpuView;->waitingForPage:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x20

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x10

    :goto_0
    invoke-virtual {p0, p1, v0, v1}, Lcom/drivedeck/rear/CastGpuView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 245
    :cond_3
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 219
    iput p2, p0, Lcom/drivedeck/rear/CastGpuView;->outputWidth:I

    .line 220
    iput p3, p0, Lcom/drivedeck/rear/CastGpuView;->outputHeight:I

    .line 221
    const/4 p1, 0x0

    invoke-static {p1, p1, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 222
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 3

    .line 73
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/drivedeck/rear/CastGpuView;->surfaceActive:Z

    .line 74
    new-array p2, p1, [I

    .line 75
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 76
    aget p2, p2, v0

    iput p2, p0, Lcom/drivedeck/rear/CastGpuView;->textureId:I

    .line 77
    nop

    .line 78
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->textureId:I

    const v1, 0x8d65

    invoke-static {v1, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 79
    const/16 p2, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 80
    const/16 p2, 0x2800

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 81
    const/16 p2, 0x2802

    const v2, 0x812f

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 82
    const/16 p2, 0x2803

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 83
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result p2

    iput p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    .line 84
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const v1, 0x8b31

    const-string v2, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=vec2((pos.x+1.)*.5,(1.-pos.y)*.5);}"

    invoke-static {v1, v2}, Lcom/drivedeck/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {p2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 86
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform sampler2D palette; uniform mat4 transform; uniform vec2 size;uniform vec4 frame,clip; varying vec2 point;uniform vec2 cut;vec3 raw(vec2 uv){return texture2D(image,(transform*vec4(uv.x,1.-uv.y,0.,1.)).xy).rgb;}vec3 readAt(vec2 uv){if(cut.y<=0.)return raw(uv);return mix(raw(uv),raw(vec2(uv.x,uv.y+cut.y)),smoothstep(cut.x-.004,cut.x+.004,uv.y));}void main(){vec2 p=point*size; vec2 uv=(p-frame.xy)/frame.zw;float edge=max(frame.x,clip.x);if(p.y<max(frame.y,clip.y)||p.y>=min(frame.y+frame.w*(1.-cut.y),clip.w)||p.x>=min(frame.x+frame.z,clip.z)){gl_FragColor=vec4(vec3(0.),1.);return;}if(p.x>=edge){gl_FragColor=vec4(readAt(uv),1.);return;}float u=(edge-frame.x+.5)/frame.z;float distance=edge-p.x;float blend=smoothstep(0.,min(85.,max(edge,1.)),distance);vec3 edgeColor=readAt(vec2(u,uv.y));vec3 ambient=texture2D(palette,vec2(.5,1.-point.y)).rgb;gl_FragColor=vec4(mix(edgeColor,ambient,blend),1.);}"

    invoke-static {v1, v2}, Lcom/drivedeck/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {p2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 105
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 106
    new-array p1, p1, [I

    .line 107
    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    const v1, 0x8b82

    invoke-static {p2, v1, p1, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 108
    aget p1, p1, v0

    if-eqz p1, :cond_0

    .line 109
    invoke-direct {p0}, Lcom/drivedeck/rear/CastGpuView;->initPalette()V

    .line 110
    invoke-direct {p0}, Lcom/drivedeck/rear/CastGpuView;->releaseInput()V

    .line 111
    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->textureId:I

    invoke-direct {p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 112
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->sourceWidth:I

    iget v0, p0, Lcom/drivedeck/rear/CastGpuView;->sourceHeight:I

    invoke-virtual {p1, p2, v0}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 113
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    new-instance p2, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda3;-><init>(Lcom/drivedeck/rear/CastGpuView;)V

    invoke-virtual {p1, p2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 118
    new-instance p1, Landroid/view/Surface;

    iget-object p2, p0, Lcom/drivedeck/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    invoke-direct {p1, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 119
    iget-object p1, p0, Lcom/drivedeck/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 120
    new-instance p2, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p1}, Lcom/drivedeck/rear/CastGpuView$$ExternalSyntheticLambda4;-><init>(Lcom/drivedeck/rear/CastGpuView;Landroid/view/Surface;)V

    invoke-virtual {p0, p2}, Lcom/drivedeck/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    .line 121
    return-void

    .line 108
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    iget p2, p0, Lcom/drivedeck/rear/CastGpuView;->program:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
