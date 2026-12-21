.class public final Lcom/owegv/glass/Glass;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile a:Lcom/owegv/glass/internal/a;


# direct methods
.method private static a(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, p1, Landroid/graphics/RectF;->left:F

    .line 3
    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v3

    const-string v4, "panelSize"

    invoke-virtual {p0, v4, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 7
    iget v2, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    const-string v3, "panelOrigin"

    invoke-virtual {p0, v3, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 8
    iget v2, p2, Lcom/owegv/glass/GlassParams;->topLeft:F

    iget v3, p2, Lcom/owegv/glass/GlassParams;->topRight:F

    iget v4, p2, Lcom/owegv/glass/GlassParams;->bottomRight:F

    iget v5, p2, Lcom/owegv/glass/GlassParams;->bottomLeft:F

    const-string v1, "cornerRadii"

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 9
    iget v1, p2, Lcom/owegv/glass/GlassParams;->thickness:F

    const-string v2, "edgeWidth"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 10
    iget v1, p2, Lcom/owegv/glass/GlassParams;->refraction:F

    const-string v2, "refractPx"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 11
    iget v1, p2, Lcom/owegv/glass/GlassParams;->blur:F

    const-string v2, "blurPx"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 12
    iget v1, p2, Lcom/owegv/glass/GlassParams;->tint:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    iget v3, p2, Lcom/owegv/glass/GlassParams;->tint:I

    .line 13
    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget v4, p2, Lcom/owegv/glass/GlassParams;->tint:I

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget v5, p2, Lcom/owegv/glass/GlassParams;->tint:I

    .line 14
    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v2

    .line 15
    move v2, v1

    const-string v1, "tintColor"

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 18
    iget v1, p2, Lcom/owegv/glass/GlassParams;->refractionCurve:F

    const-string v2, "refractionCurve"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 19
    iget v1, p2, Lcom/owegv/glass/GlassParams;->blurMix:F

    const-string v2, "blurMix"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 20
    iget v1, p2, Lcom/owegv/glass/GlassParams;->blurEdge:F

    const-string v2, "blurEdge"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 21
    iget v1, p2, Lcom/owegv/glass/GlassParams;->tintMix:F

    const-string v2, "tintMix"

    invoke-virtual {p0, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 22
    iget v2, p2, Lcom/owegv/glass/GlassParams;->saturation:F

    iget v3, p2, Lcom/owegv/glass/GlassParams;->brightness:F

    iget v4, p2, Lcom/owegv/glass/GlassParams;->contrast:F

    iget v5, p2, Lcom/owegv/glass/GlassParams;->opacity:F

    const-string v1, "colorControls"

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 23
    iget v1, p2, Lcom/owegv/glass/GlassParams;->lightAngle:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    .line 24
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "lightDirection"

    invoke-virtual {p0, v2, v3, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 25
    iget v1, p2, Lcom/owegv/glass/GlassParams;->highlightWidth:F

    iget v2, p2, Lcom/owegv/glass/GlassParams;->highlightStrength:F

    iget v3, p2, Lcom/owegv/glass/GlassParams;->highlightFalloff:F

    const-string v4, "highlightControls"

    invoke-virtual {p0, v4, v1, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 26
    iget v1, p2, Lcom/owegv/glass/GlassParams;->shadowWidth:F

    iget v2, p2, Lcom/owegv/glass/GlassParams;->shadowStrength:F

    iget v3, p2, Lcom/owegv/glass/GlassParams;->shadowFalloff:F

    const-string v4, "shadowControls"

    invoke-virtual {p0, v4, v1, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    .line 27
    iget v1, p2, Lcom/owegv/glass/GlassParams;->borderWidth:F

    iget v2, p2, Lcom/owegv/glass/GlassParams;->borderStrength:F

    const-string v3, "borderControls"

    invoke-virtual {p0, v3, v1, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 28
    iget v1, p2, Lcom/owegv/glass/GlassParams;->highlightColor:I

    const-string v2, "highlightColor"

    invoke-static {p0, v2, v1}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Ljava/lang/String;I)V

    .line 29
    iget v1, p2, Lcom/owegv/glass/GlassParams;->shadowColor:I

    const-string v2, "shadowColor"

    invoke-static {p0, v2, v1}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Ljava/lang/String;I)V

    .line 30
    iget v1, p2, Lcom/owegv/glass/GlassParams;->borderLight:I

    const-string v2, "borderLight"

    invoke-static {p0, v2, v1}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Ljava/lang/String;I)V

    .line 31
    iget v1, p2, Lcom/owegv/glass/GlassParams;->borderDark:I

    const-string v2, "borderDark"

    invoke-static {p0, v2, v1}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Ljava/lang/String;I)V

    return-void

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid glass bounds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static a(Landroid/graphics/RuntimeShader;Ljava/lang/String;I)V
    .locals 8

    .line 33
    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float v4, v0, v1

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v0

    int-to-float v0, v0

    div-float v5, v0, v1

    .line 34
    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-float v0, v0

    div-float v6, v0, v1

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result p2

    int-to-float p2, p2

    div-float v7, p2, v1

    .line 35
    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    return-void
.end method

.method public static apply(Landroid/graphics/RenderNode;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RenderEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    return-void
.end method

.method public static declared-synchronized clearLicense()V
    .locals 2

    const-class v0, Lcom/owegv/glass/Glass;

    monitor-enter v0

    .line 1
    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lcom/owegv/glass/Glass;->a:Lcom/owegv/glass/internal/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 1
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized createActivationRequest(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-class v0, Lcom/owegv/glass/Glass;

    monitor-enter v0

    .line 1
    :try_start_0
    invoke-static {p0}, Lcom/owegv/glass/internal/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 1
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static createEffect(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RenderEffect;
    .locals 0

    .line 4
    invoke-static {p0, p1}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object p0

    invoke-static {p0}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public static createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/Glass;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    const-string v0, "background"

    invoke-static {p0, v0}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0

    .line 3
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Glass license unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;
    .locals 5

    .line 1
    sget-object v0, Lcom/owegv/glass/Glass;->a:Lcom/owegv/glass/internal/a;

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Lcom/owegv/glass/internal/a;->a:Lcom/owegv/glass/internal/b;

    iget-wide v3, v3, Lcom/owegv/glass/internal/b;->d:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/owegv/glass/internal/a;->b:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 4
    :try_start_0
    iget-object v0, v0, Lcom/owegv/glass/internal/a;->a:Lcom/owegv/glass/internal/b;

    invoke-virtual {v0}, Lcom/owegv/glass/internal/b;->a()Ljava/lang/String;

    move-result-object v0

    .line 5
    new-instance v1, Landroid/graphics/RuntimeShader;

    invoke-direct {v1, v0}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-static {v1, p0, p1}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Glass shader unavailable"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 6
    :catch_1
    move-exception p0

    .line 8
    throw p0

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Glass license unavailable"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createShader(Landroid/graphics/Shader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/Shader;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object p1

    .line 2
    const-string p2, "background"

    invoke-virtual {p1, p2, p0}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    return-object p1
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/graphics/Shader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 3
    invoke-static {p1, p2, p3}, Lcom/owegv/glass/Glass;->createShader(Landroid/graphics/Shader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/Shader;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4
    invoke-virtual {p0, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    .line 5
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Hardware canvas required"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized initializeOffline(Ljava/lang/String;)V
    .locals 14

    const-class v1, Lcom/owegv/glass/Glass;

    monitor-enter v1

    if-eqz p0, :cond_7

    .line 1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x30d40

    if-gt v0, v2, :cond_7

    .line 2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 3
    const-string p0, "payload"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 4
    const/4 v2, 0x0

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 5
    const-string v3, "signature"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 7
    const-string v3, "RSA"

    invoke-static {v3}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v3

    new-instance v4, Ljava/security/spec/X509EncodedKeySpec;

    const-string v5, "MIIBojANBgkqhkiG9w0BAQEFAAOCAY8AMIIBigKCAYEA6MsJMCPQUkqVVO/vvH8ngaUP0lIEWG71b/INJoRfIdburjFJtC3TNbhupofvi2SH3CRi8g+oxA3NyU7QC/TKmw5Of/kmBiW8b0JacMzDN+AllswvNdE1OULCWpKDBSq+ssaqApaPMu390PFpWlfh6bLXu5eepyUorwz/UBFzgtetolIn/hZqPhfPyyp+poVESyvOZOABW477/qeYNw98yPIPlqmRCZ/oGXPn8Tim3VpQMOYQLYJcHThiDZ0pSOHlFebqVIBkAcnUNTewnlsGdP/Y7qAAjtgaqdk1vdWR4fW8bHHr0QbSIk2Y3djBOR9SgwilDVnNI2fHDFiQmRHmKrs8F9CNB+5lERZG9PV7T0+MajOVtSXLneh8KIOzzaemcc0n0NUwaDBQREUUjg09R6UrbbzSQCYX9dazMb5TgSgE51VvWWMU6gvdXpXBhaTwVHObv7ndpRXCgY89omChfTJnLXrRzGmNT7eJYarKZbUtcQFKRAokcxItk7Fu7w9tAgMBAAE="

    .line 8
    invoke-static {v5, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    .line 9
    invoke-direct {v4, v5}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 10
    invoke-virtual {v3, v4}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v3

    .line 12
    const-string v4, "SHA256withRSA"

    invoke-static {v4}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v4

    .line 13
    invoke-virtual {v4, v3}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 14
    invoke-virtual {v4, p0}, Ljava/security/Signature;->update([B)V

    .line 15
    invoke-virtual {v4, v0}, Ljava/security/Signature;->verify([B)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 17
    new-instance v0, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 18
    const-string p0, "version"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    const/4 v3, 0x4

    if-ne p0, v3, :cond_5

    .line 19
    const-string p0, "id"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 20
    const-string v3, "[a-f0-9]{24}(\\.[A-Za-z0-9_-]{43})?"

    invoke-virtual {p0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 22
    const/16 v3, 0x18

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 24
    const-string v5, "issued"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 25
    const-string v7, "expires"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/32 v7, 0x493e0

    add-long/2addr v7, v3

    cmp-long v7, v5, v7

    if-gtz v7, :cond_3

    cmp-long v3, v12, v3

    if-lez v3, :cond_3

    cmp-long v3, v12, v5

    if-lez v3, :cond_3

    sub-long v3, v12, v5

    const-wide v5, 0x1cf7c5800L

    cmp-long v3, v3, v5

    if-gtz v3, :cond_3

    .line 29
    const/4 v3, 0x0

    invoke-static {p0, v3}, Lcom/owegv/glass/internal/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyStore$PrivateKeyEntry;

    move-result-object p0

    .line 30
    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    invoke-virtual {p0}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificate()Ljava/security/cert/Certificate;

    move-result-object v4

    invoke-virtual {v4}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v4

    invoke-interface {v4}, Ljava/security/Key;->getEncoded()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    .line 31
    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x40

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 32
    array-length v5, v3

    move v6, v2

    :goto_0
    if-ge v6, v5, :cond_0

    aget-byte v7, v3, v6

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v9, "%02x"

    invoke-static {v8, v9, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fingerprint"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 34
    const-string v3, "RSA/ECB/OAEPWithSHA-1AndMGF1Padding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 35
    invoke-virtual {p0}, Ljava/security/KeyStore$PrivateKeyEntry;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object p0

    new-instance v4, Ljavax/crypto/spec/OAEPParameterSpec;

    sget-object v5, Ljava/security/spec/MGF1ParameterSpec;->SHA1:Ljava/security/spec/MGF1ParameterSpec;

    sget-object v6, Ljavax/crypto/spec/PSource$PSpecified;->DEFAULT:Ljavax/crypto/spec/PSource$PSpecified;

    const-string v7, "SHA-1"

    const-string v8, "MGF1"

    invoke-direct {v4, v7, v8, v5, v6}, Ljavax/crypto/spec/OAEPParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Ljavax/crypto/spec/PSource;)V

    const/4 v5, 0x2

    invoke-virtual {v3, v5, p0, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 37
    const-string p0, "key"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 38
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 39
    invoke-virtual {v3, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    :try_start_1
    const-string p0, "iv"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 42
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v10

    .line 43
    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 44
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v11

    .line 45
    array-length p0, v9

    const/16 v0, 0x20

    if-ne p0, v0, :cond_1

    array-length p0, v10

    const/16 v0, 0xc

    if-ne p0, v0, :cond_1

    array-length p0, v11

    const v0, 0x10010

    if-gt p0, v0, :cond_1

    array-length p0, v11

    const/16 v0, 0x10

    if-lt p0, v0, :cond_1

    .line 47
    new-instance v8, Lcom/owegv/glass/internal/b;

    invoke-direct/range {v8 .. v13}, Lcom/owegv/glass/internal/b;-><init>([B[B[BJ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    :try_start_2
    invoke-virtual {v8}, Lcom/owegv/glass/internal/b;->a()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object v2

    .line 49
    new-instance v3, Landroid/graphics/RuntimeShader;

    invoke-direct {v3, p0}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    .line 50
    invoke-static {v3, v0, v2}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 51
    new-instance p0, Lcom/owegv/glass/internal/a;

    invoke-direct {p0, v8}, Lcom/owegv/glass/internal/a;-><init>(Lcom/owegv/glass/internal/b;)V

    sput-object p0, Lcom/owegv/glass/Glass;->a:Lcom/owegv/glass/internal/a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v1

    return-void

    .line 52
    :cond_1
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid encrypted shader"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 51
    :catch_0
    move-exception v0

    move-object p0, v0

    .line 52
    nop

    .line 55
    :try_start_4
    invoke-static {v9, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 56
    throw p0

    .line 57
    :cond_2
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "License belongs to another installation"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 58
    :cond_3
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "License expired or invalid device date"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 59
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid activation code or license ID"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unsupported license version"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 61
    :cond_6
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Invalid license signature"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid license"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 0
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method public static isReady()Z
    .locals 5

    .line 1
    sget-object v0, Lcom/owegv/glass/Glass;->a:Lcom/owegv/glass/internal/a;

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Lcom/owegv/glass/internal/a;->a:Lcom/owegv/glass/internal/b;

    iget-wide v3, v3, Lcom/owegv/glass/internal/b;->d:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/owegv/glass/internal/a;->b:J

    cmp-long v0, v1, v3

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/Glass;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {p0, p1, p2}, Lcom/owegv/glass/Glass;->a(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    return-void

    .line 3
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Glass license unavailable"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
