.class public final Lcom/owegv/glass/GlassParams$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/owegv/glass/GlassParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private A:I

.field private B:I

.field private C:I

.field private a:F

.field private b:F

.field private c:F

.field private d:F

.field private e:F

.field private f:F

.field private g:F

.field private h:I

.field private i:F

.field private j:F

.field private k:F

.field private l:F

.field private m:F

.field private n:F

.field private o:F

.field private p:F

.field private q:F

.field private r:F

.field private s:F

.field private t:F

.field private u:F

.field private v:F

.field private w:F

.field private x:F

.field private y:F

.field private z:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    const/high16 v0, 0x41e00000    # 28.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->a:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->b:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->c:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->d:F

    .line 3
    const/high16 v0, 0x42180000    # 38.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->e:F

    const/high16 v0, 0x41b00000    # 22.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->f:F

    const/high16 v0, 0x40400000    # 3.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->g:F

    .line 4
    const v0, 0x6bffffff

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->h:I

    .line 5
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->i:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->j:F

    const v1, 0x3f19999a    # 0.6f

    iput v1, p0, Lcom/owegv/glass/GlassParams$Builder;->k:F

    const v1, 0x3f0ccccd    # 0.55f

    iput v1, p0, Lcom/owegv/glass/GlassParams$Builder;->l:F

    .line 6
    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->m:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->n:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->o:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->p:F

    .line 7
    const/high16 v0, 0x43870000    # 270.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->q:F

    const/high16 v0, 0x41800000    # 16.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->r:F

    const v1, 0x3e8f5c29    # 0.28f

    iput v1, p0, Lcom/owegv/glass/GlassParams$Builder;->s:F

    const v1, 0x40266666    # 2.6f

    iput v1, p0, Lcom/owegv/glass/GlassParams$Builder;->t:F

    .line 8
    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->u:F

    const v0, 0x3e23d70a    # 0.16f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->v:F

    const v0, 0x400ccccd    # 2.2f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->w:F

    .line 9
    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->x:F

    const v0, 0x3eb33333    # 0.35f

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->y:F

    .line 10
    const/4 v0, -0x1

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->z:I

    const/high16 v1, -0x1000000

    iput v1, p0, Lcom/owegv/glass/GlassParams$Builder;->A:I

    .line 11
    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->B:I

    const v0, -0x8c8c8d

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->C:I

    return-void
.end method

.method constructor <init>(Lcom/owegv/glass/GlassParams;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iget v0, p1, Lcom/owegv/glass/GlassParams;->topLeft:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->a:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->topRight:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->b:F

    .line 14
    iget v0, p1, Lcom/owegv/glass/GlassParams;->bottomRight:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->c:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->bottomLeft:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->d:F

    .line 15
    iget v0, p1, Lcom/owegv/glass/GlassParams;->thickness:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->e:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->refraction:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->f:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->blur:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->g:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->tint:I

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->h:I

    .line 16
    iget v0, p1, Lcom/owegv/glass/GlassParams;->refractionCurve:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->i:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->blurMix:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->j:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->blurEdge:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->k:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->tintMix:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->l:F

    .line 17
    iget v0, p1, Lcom/owegv/glass/GlassParams;->saturation:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->m:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->brightness:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->n:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->contrast:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->o:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->opacity:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->p:F

    .line 18
    iget v0, p1, Lcom/owegv/glass/GlassParams;->lightAngle:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->q:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->highlightWidth:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->r:F

    .line 19
    iget v0, p1, Lcom/owegv/glass/GlassParams;->highlightStrength:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->s:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->highlightFalloff:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->t:F

    .line 20
    iget v0, p1, Lcom/owegv/glass/GlassParams;->shadowWidth:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->u:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->shadowStrength:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->v:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->shadowFalloff:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->w:F

    .line 21
    iget v0, p1, Lcom/owegv/glass/GlassParams;->borderWidth:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->x:F

    iget v0, p1, Lcom/owegv/glass/GlassParams;->borderStrength:F

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->y:F

    .line 22
    iget v0, p1, Lcom/owegv/glass/GlassParams;->highlightColor:I

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->z:I

    iget v0, p1, Lcom/owegv/glass/GlassParams;->shadowColor:I

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->A:I

    .line 23
    iget v0, p1, Lcom/owegv/glass/GlassParams;->borderLight:I

    iput v0, p0, Lcom/owegv/glass/GlassParams$Builder;->B:I

    iget p1, p1, Lcom/owegv/glass/GlassParams;->borderDark:I

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->C:I

    return-void
.end method

.method static synthetic A(Lcom/owegv/glass/GlassParams$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->h:I

    return p0
.end method

.method static synthetic B(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->i:F

    return p0
.end method

.method static synthetic C(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->j:F

    return p0
.end method

.method private static a(FFF)F
    .locals 2

    .line 2
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    cmpg-float v0, p0, p1

    if-ltz v0, :cond_0

    cmpl-float v0, p0, p2

    if-gtz v0, :cond_0

    return p0

    .line 3
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected value in ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic a(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->a:F

    return p0
.end method

.method static synthetic b(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->b:F

    return p0
.end method

.method static synthetic c(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->k:F

    return p0
.end method

.method static synthetic d(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->l:F

    return p0
.end method

.method static synthetic e(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->m:F

    return p0
.end method

.method static synthetic f(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->n:F

    return p0
.end method

.method static synthetic g(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->o:F

    return p0
.end method

.method static synthetic h(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->p:F

    return p0
.end method

.method static synthetic i(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->q:F

    return p0
.end method

.method static synthetic j(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->r:F

    return p0
.end method

.method static synthetic k(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->s:F

    return p0
.end method

.method static synthetic l(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->t:F

    return p0
.end method

.method static synthetic m(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->c:F

    return p0
.end method

.method static synthetic n(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->u:F

    return p0
.end method

.method static synthetic o(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->v:F

    return p0
.end method

.method static synthetic p(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->w:F

    return p0
.end method

.method static synthetic q(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->x:F

    return p0
.end method

.method static synthetic r(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->y:F

    return p0
.end method

.method static synthetic s(Lcom/owegv/glass/GlassParams$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->z:I

    return p0
.end method

.method static synthetic t(Lcom/owegv/glass/GlassParams$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->A:I

    return p0
.end method

.method static synthetic u(Lcom/owegv/glass/GlassParams$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->B:I

    return p0
.end method

.method static synthetic v(Lcom/owegv/glass/GlassParams$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->C:I

    return p0
.end method

.method static synthetic w(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->d:F

    return p0
.end method

.method static synthetic x(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->e:F

    return p0
.end method

.method static synthetic y(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->f:F

    return p0
.end method

.method static synthetic z(Lcom/owegv/glass/GlassParams$Builder;)F
    .locals 0

    .line 1
    iget p0, p0, Lcom/owegv/glass/GlassParams$Builder;->g:F

    return p0
.end method


# virtual methods
.method public blur(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->g:F

    return-object p0
.end method

.method public blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->k:F

    return-object p0
.end method

.method public blurMix(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->j:F

    return-object p0
.end method

.method public borderColors(II)Lcom/owegv/glass/GlassParams$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->B:I

    iput p2, p0, Lcom/owegv/glass/GlassParams$Builder;->C:I

    return-object p0
.end method

.method public borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->y:F

    return-object p0
.end method

.method public borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->x:F

    return-object p0
.end method

.method public brightness(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->n:F

    return-object p0
.end method

.method public build()Lcom/owegv/glass/GlassParams;
    .locals 2

    .line 1
    new-instance v0, Lcom/owegv/glass/GlassParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/owegv/glass/GlassParams;-><init>(Lcom/owegv/glass/GlassParams$Builder;I)V

    return-object v0
.end method

.method public contrast(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->o:F

    return-object p0
.end method

.method public corners(FFFF)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->a:F

    invoke-static {p2, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->b:F

    .line 2
    invoke-static {p3, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->c:F

    invoke-static {p4, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->d:F

    return-object p0
.end method

.method public highlightColor(I)Lcom/owegv/glass/GlassParams$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->z:I

    return-object p0
.end method

.method public highlightFalloff(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->t:F

    return-object p0
.end method

.method public highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->s:F

    return-object p0
.end method

.method public highlightWidth(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->r:F

    return-object p0
.end method

.method public lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/high16 v0, -0x3c4c0000    # -360.0f

    const/high16 v1, 0x43b40000    # 360.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->q:F

    return-object p0
.end method

.method public opacity(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->p:F

    return-object p0
.end method

.method public radius(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/owegv/glass/GlassParams$Builder;->corners(FFFF)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    return-object p1
.end method

.method public refraction(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->f:F

    return-object p0
.end method

.method public refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->i:F

    return-object p0
.end method

.method public saturation(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->m:F

    return-object p0
.end method

.method public shadowColor(I)Lcom/owegv/glass/GlassParams$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->A:I

    return-object p0
.end method

.method public shadowFalloff(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->w:F

    return-object p0
.end method

.method public shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->v:F

    return-object p0
.end method

.method public shadowWidth(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->u:F

    return-object p0
.end method

.method public thickness(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->e:F

    return-object p0
.end method

.method public tint(I)Lcom/owegv/glass/GlassParams$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->h:I

    return-object p0
.end method

.method public tintMix(F)Lcom/owegv/glass/GlassParams$Builder;
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->a(FFF)F

    move-result p1

    iput p1, p0, Lcom/owegv/glass/GlassParams$Builder;->l:F

    return-object p0
.end method
