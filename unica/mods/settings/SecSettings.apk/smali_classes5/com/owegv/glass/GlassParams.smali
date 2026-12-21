.class public final Lcom/owegv/glass/GlassParams;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/owegv/glass/GlassParams$Builder;
    }
.end annotation


# instance fields
.field public final blur:F

.field public final blurEdge:F

.field public final blurMix:F

.field public final borderDark:I

.field public final borderLight:I

.field public final borderStrength:F

.field public final borderWidth:F

.field public final bottomLeft:F

.field public final bottomRight:F

.field public final brightness:F

.field public final contrast:F

.field public final highlightColor:I

.field public final highlightFalloff:F

.field public final highlightStrength:F

.field public final highlightWidth:F

.field public final lightAngle:F

.field public final opacity:F

.field public final radius:F

.field public final refraction:F

.field public final refractionCurve:F

.field public final saturation:F

.field public final shadowColor:I

.field public final shadowFalloff:F

.field public final shadowStrength:F

.field public final shadowWidth:F

.field public final thickness:F

.field public final tint:I

.field public final tintMix:F

.field public final topLeft:F

.field public final topRight:F


# direct methods
.method public constructor <init>(FFFFI)V
    .locals 1

    .line 2
    new-instance v0, Lcom/owegv/glass/GlassParams$Builder;

    invoke-direct {v0}, Lcom/owegv/glass/GlassParams$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    invoke-virtual {p1, p5}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/owegv/glass/GlassParams;-><init>(Lcom/owegv/glass/GlassParams$Builder;)V

    return-void
.end method

.method private constructor <init>(Lcom/owegv/glass/GlassParams$Builder;)V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->a(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->topLeft:F

    .line 5
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->b(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v1

    iput v1, p0, Lcom/owegv/glass/GlassParams;->topRight:F

    .line 6
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->m(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v1

    iput v1, p0, Lcom/owegv/glass/GlassParams;->bottomRight:F

    .line 7
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->w(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v1

    iput v1, p0, Lcom/owegv/glass/GlassParams;->bottomLeft:F

    .line 8
    iput v0, p0, Lcom/owegv/glass/GlassParams;->radius:F

    .line 9
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->x(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->thickness:F

    .line 10
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->y(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->refraction:F

    .line 11
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->z(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->blur:F

    .line 12
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->A(Lcom/owegv/glass/GlassParams$Builder;)I

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->tint:I

    .line 13
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->B(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->refractionCurve:F

    .line 14
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->C(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->blurMix:F

    .line 15
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->c(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->blurEdge:F

    .line 16
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->d(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->tintMix:F

    .line 17
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->e(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->saturation:F

    .line 18
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->f(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->brightness:F

    .line 19
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->g(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->contrast:F

    .line 20
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->h(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->opacity:F

    .line 21
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->i(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->lightAngle:F

    .line 22
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->j(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->highlightWidth:F

    .line 23
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->k(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->highlightStrength:F

    .line 24
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->l(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->highlightFalloff:F

    .line 25
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->n(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->shadowWidth:F

    .line 26
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->o(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->shadowStrength:F

    .line 27
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->p(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->shadowFalloff:F

    .line 28
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->q(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->borderWidth:F

    .line 29
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->r(Lcom/owegv/glass/GlassParams$Builder;)F

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->borderStrength:F

    .line 30
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->s(Lcom/owegv/glass/GlassParams$Builder;)I

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->highlightColor:I

    .line 31
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->t(Lcom/owegv/glass/GlassParams$Builder;)I

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->shadowColor:I

    .line 32
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->u(Lcom/owegv/glass/GlassParams$Builder;)I

    move-result v0

    iput v0, p0, Lcom/owegv/glass/GlassParams;->borderLight:I

    .line 33
    invoke-static {p1}, Lcom/owegv/glass/GlassParams$Builder;->v(Lcom/owegv/glass/GlassParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams;->borderDark:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/owegv/glass/GlassParams$Builder;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/owegv/glass/GlassParams;-><init>(Lcom/owegv/glass/GlassParams$Builder;)V

    return-void
.end method

.method public static builder()Lcom/owegv/glass/GlassParams$Builder;
    .locals 1

    .line 1
    new-instance v0, Lcom/owegv/glass/GlassParams$Builder;

    invoke-direct {v0}, Lcom/owegv/glass/GlassParams$Builder;-><init>()V

    return-object v0
.end method

.method public static clear(F)Lcom/owegv/glass/GlassParams;
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const v0, 0x10ffffff

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 2
    const v0, 0x3eb33333    # 0.35f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0
.end method

.method public static dark(FF)Lcom/owegv/glass/GlassParams;
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const p1, 0x7a1e242b

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0
.end method

.method public static frosted(F)Lcom/owegv/glass/GlassParams;
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const v0, 0x66ffffff

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 2
    const v0, 0x3f4ccccd    # 0.8f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0
.end method

.method public static liquid(F)Lcom/owegv/glass/GlassParams;
    .locals 1

    .line 1
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x42000000    # 32.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 2
    const v0, 0x25ffffff

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const v0, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toBuilder()Lcom/owegv/glass/GlassParams$Builder;
    .locals 1

    .line 1
    new-instance v0, Lcom/owegv/glass/GlassParams$Builder;

    invoke-direct {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;-><init>(Lcom/owegv/glass/GlassParams;)V

    return-object v0
.end method
