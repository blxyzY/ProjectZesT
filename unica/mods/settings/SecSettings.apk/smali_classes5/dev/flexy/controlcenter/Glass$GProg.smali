.class final Ldev/flexy/controlcenter/Glass$GProg;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GProg"
.end annotation


# instance fields
.field bound:I

.field final names:[Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field final shader:Landroid/graphics/RuntimeShader;

.field final v:[[F


# direct methods
.method constructor <init>(Ljava/lang/String;[Ljava/lang/String;Landroid/graphics/BlendMode;)V
    .locals 3

    .prologue
    .line 2205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2199
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    .line 2203
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->bound:I

    .line 2206
    new-instance v0, Landroid/graphics/RuntimeShader;

    invoke-direct {v0, p1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    .line 2207
    iput-object p2, p0, Ldev/flexy/controlcenter/Glass$GProg;->names:[Ljava/lang/String;

    .line 2208
    array-length v0, p2

    new-array v0, v0, [[F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->v:[[F

    .line 2209
    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 2210
    iget-object v2, p0, Ldev/flexy/controlcenter/Glass$GProg;->v:[[F

    aget-object v1, p2, v0

    invoke-static {v1}, Ldev/flexy/controlcenter/Glass;->access$400(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x14

    :goto_1
    new-array v1, v1, [F

    aput-object v1, v2, v0

    .line 2211
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$GProg;->v:[[F

    aget-object v1, v1, v0

    const/high16 v2, 0x7fc00000    # Float.NaN

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 2209
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2210
    :cond_0
    const/4 v1, 0x4

    goto :goto_1

    .line 2213
    :cond_1
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2214
    if-eqz p3, :cond_2

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 2215
    :cond_2
    return-void
.end method


# virtual methods
.method set(IFFFF)V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 2219
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->v:[[F

    aget-object v0, v0, p1

    .line 2220
    aget v1, v0, v2

    cmpl-float v1, v1, p2

    if-nez v1, :cond_0

    aget v1, v0, v3

    cmpl-float v1, v1, p3

    if-nez v1, :cond_0

    aget v1, v0, v4

    cmpl-float v1, v1, p4

    if-nez v1, :cond_0

    aget v1, v0, v5

    cmpl-float v1, v1, p5

    if-nez v1, :cond_0

    .line 2226
    :goto_0
    return-void

    .line 2221
    :cond_0
    aput p2, v0, v2

    .line 2222
    aput p3, v0, v3

    .line 2223
    aput p4, v0, v4

    .line 2224
    aput p5, v0, v5

    .line 2225
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$GProg;->names:[Ljava/lang/String;

    aget-object v1, v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    goto :goto_0
.end method

.method set(I[F)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 2230
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->v:[[F

    aget-object v2, v0, p1

    .line 2231
    array-length v3, v2

    move v0, v1

    .line 2233
    :goto_0
    if-ge v0, v3, :cond_0

    aget v4, v2, v0

    aget v5, p2, v0

    cmpl-float v4, v4, v5

    if-nez v4, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2234
    :cond_0
    if-ne v0, v3, :cond_1

    .line 2237
    :goto_1
    return-void

    .line 2235
    :cond_1
    invoke-static {p2, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2236
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$GProg;->names:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;[F)V

    goto :goto_1
.end method
