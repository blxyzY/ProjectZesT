.class final Ldev/colorcc/Glass;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# static fields
.field private static final BAND:[F

.field static final COLOUR:I = 0x5

.field private static final CURVED_SATURATION:F = 1.1999999f

.field private static final DARK_EXTRA:I = 0xc

.field static final DEPTH:I = 0x6

.field private static final DIFFUSE:[F

.field private static final FADE_MS:J = 0xb4L

.field private static final FLOOD_LIGHT:I = -0x1

.field private static final FLOOD_SHADE:I = -0x14120e

.field private static final FROST:I = 0x8

.field static final FROSTED:I = 0x1

.field private static final FROST_ALONE:I = 0x20

.field static final GLOW:I = 0x3

.field private static final GLOW_LIFT:[F

.field private static final LENS:Ljava/lang/String; = "uniform shader backdrop;\nuniform shader soft;\nuniform shader before;\nuniform shader beforeSoft;\nuniform float beforeScale;\nuniform float softScale;\nuniform float beforeSoftScale;\nuniform float blend;\nuniform float4 box;\nuniform float radius;\nuniform float2 origin;\nuniform float scale;\nuniform float zoom;\nuniform float seen;\nuniform float widen;\nuniform float band;\nuniform float stroke;\nuniform float4 look;\nuniform float4 depth;\nuniform float2 light;\nuniform float vivid;\nuniform float thick;\nlayout(color) uniform half4 wash;\nhalf3 softAt(float2 q) {\n  return (soft.eval(q + float2(-0.5, -0.5)).rgb + soft.eval(q + float2(0.5, -0.5)).rgb\n      + soft.eval(q + float2(-0.5, 0.5)).rgb + soft.eval(q + float2(0.5, 0.5)).rgb) * 0.25;\n}\nhalf4 main(float2 xy) {\n  float2 h = box.zw * 0.5;\n  float2 p = xy - box.xy - h;\n  float r = min(radius, min(h.x, h.y));\n  float2 q = abs(p) - h + r;\n  float d = min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n  half cover = half(clamp(0.5 - d, 0.0, 1.0));\n  if (cover <= 0.0) { return half4(0.0); }\n  float2 n = (q.x > 0.0 && q.y > 0.0) ? normalize(q) : (q.x > q.y ? float2(1.0, 0.0) : float2(0.0, 1.0));\n  n *= float2(p.x < 0.0 ? -1.0 : 1.0, p.y < 0.0 ? -1.0 : 1.0);\n  half3 env = half3(1.0);\n  if (seen > 0.5) {\n    float2 base = origin + (box.xy + h + p * widen) * zoom;\n    float2 at = base * scale;\n    env = backdrop.eval(at).rgb;\n    if (depth.z > 0.0) { env = mix(env, softAt(at * softScale), half(depth.z)); }\n    if (blend < 1.0) {\n      float2 bt = base * beforeScale;\n      half3 old = before.eval(bt).rgb;\n      if (depth.z > 0.0) { old = mix(old, beforeSoft.eval(bt * beforeSoftScale).rgb, half(depth.z)); }\n      env = mix(old, env, half(blend));\n    }\n    half l = dot(env, half3(0.299, 0.587, 0.114));\n    env = clamp(mix(half3(l), env, half(vivid)), 0.0, 1.0);\n    env = env + (1.0 - env) * half(look.w);\n  }\n  half4 w = half4(wash.rgb * wash.a, wash.a);\n  half f = half(look.x * seen);\n  half3 c = w.rgb + env * f * (1.0 - w.a);\n  half a = w.a + f * (1.0 - w.a);\n  float t = clamp(1.0 + d / band, 0.0, 1.0);\n  half g = half(look.y * t * t * (seen > 0.5 ? 1.0 : 0.3));\n  c = (env + (1.0 - env) * half(depth.w)) * g + c * (1.0 - g);\n  a = g + a * (1.0 - g);\n  float lit = dot(n, light);\n  float top = clamp((1.0 - dot(p / h, light)) / 1.1, 0.0, 1.0);\n  half sheen = half(depth.x * (1.0 - top) * (1.0 - top));\n  c = half3(sheen) + c * (1.0 - sheen);\n  a = sheen + a * (1.0 - sheen);\n  float inner = clamp(1.0 + d / (stroke * 5.0), 0.0, 1.0);\n  half shade = half(abs(depth.y) * inner * inner * max(depth.y > 0.0 ? lit : -lit, 0.0));\n  c = c * (1.0 - shade);\n  a = shade + a * (1.0 - shade);\n  half th = half(thick * clamp(dot(p / h, light), -1.0, 1.0));\n  c = th > 0.0 ? c + (a - c) * th : c * (1.0 + th);\n  float3 n3 = fract(floor(xy).xyx * 0.1031);\n  n3 += float3(dot(n3, n3.yzx + 33.33));\n  half dither = half((fract((n3.x + n3.y) * n3.z) - 0.5) / 255.0);\n  float s = max(stroke * 0.5, 0.8);\n  half line = half(clamp(1.0 - abs(d + s) / (s + 0.5), 0.0, 1.0) * look.z * (0.4 + 0.6 * abs(lit)));\n  c = mix(env, half3(1.0), 0.55) * line + c * (1.0 - line);\n  a = line + a * (1.0 - line);\n  return half4(clamp(c + dither * a, 0.0, a), a) * cover;\n}\n"

.field static final LIQUID:I = 0x0

.field private static final LIQUID_WASH:F = 0.4f

.field static final LIVE_COLOURS:Landroid/graphics/ColorFilter;

.field static final LIVE_FROM_SCREEN:Landroid/graphics/ColorFilter;

.field private static final LOOK:[[F

.field private static final NOTHING:Landroid/graphics/Shader;

.field static final OLD_STEPS:[F

.field static final OPAQUE:I = 0x2

.field private static final OPAQUE_BASE:I = 0xc

.field private static final OPAQUE_CURVE:D = 1.6

.field private static final PILL_MAX:F = 34.0f

.field static final PLAIN:I = 0x3

.field private static final PLAIN_DARK:I = 0x33

.field private static final PLAIN_EDGE:I = 0x4dffffff

.field private static final RAISED:F = 0.16f

.field static final RIM:I = 0x2

.field static final ROUND:F = -2.0f

.field static final SCATTER:I = 0x4

.field static final SHADE_COLOURS:Landroid/graphics/ColorFilter;

.field static final SHADE_FROM_SCREEN:Landroid/graphics/ColorFilter;

.field private static final SHADE_SATURATION:F = 1.8f

.field private static final SHEEN:[F

.field static final SHINE:I = 0x1

.field static final SOFT_OF_SCREEN:I = 0xc

.field private static final SOFT_PASSES:I = 0x20

.field private static final STREAM_GAP_MS:J = 0x1f4L

.field private static final THICK:[F

.field static final TINT:I = 0x0

.field static final TUNES:I = 0x7

.field static final TUNE_RANGE:[[F

.field private static final VIVID:[F

.field private static final WELL:F = 0.3f

.field private static final WIDEN:[F

.field private static backdrop:Landroid/graphics/Shader;

.field private static backdropScale:F

.field private static before:Landroid/graphics/Shader;

.field private static beforeScale:F

.field private static beforeSoft:Landroid/graphics/Shader;

.field private static beforeSoftScale:F

.field static bendRoot:Landroid/view/View;

.field private static changedAt:J

.field private static copied:Landroid/graphics/Bitmap;

.field private static copiedFrom:Landroid/graphics/Bitmap;

.field static dark:Z

.field private static lens:Landroid/graphics/RuntimeShader;

.field private static lensBroken:Z

.field private static lightX:F

.field private static lightY:F

.field static look:I

.field static menuRoot:Landroid/view/View;

.field static moving:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static noteRoot:Landroid/view/View;

.field private static picture:Landroid/graphics/Bitmap;

.field private static pictureScale:F

.field static previewRoot:Landroid/view/View;

.field static slideRoot:Landroid/view/View;

.field private static soft:Landroid/graphics/Shader;

.field private static softScale:F

.field private static stale:Z

.field static final tune:[[F

.field private static unseenLogs:I


# instance fields
.field private final active:I

.field private alpha:I

.field private final at:[F

.field private final body:Landroid/graphics/Paint;

.field private final centerX:F

.field private final centerY:F

.field private final edge:Landroid/graphics/Paint;

.field private final flood:Landroid/graphics/Paint;

.field private final glass:Landroid/graphics/Paint;

.field private final idle:I

.field private final inset:Landroid/graphics/RectF;

.field private level:F

.field private notes:Z

.field private final pictureFill:Landroid/graphics/Paint;

.field private pictureOf:Landroid/graphics/Bitmap;

.field private pictureShader:Landroid/graphics/Shader;

.field private final place:Landroid/graphics/Matrix;

.field private final radius:F

.field private recessed:Z

.field private final rect:Landroid/graphics/RectF;

.field private final shape:Landroid/graphics/Path;

.field private steady:Z

.field private underlay:Landroid/graphics/drawable/Drawable;

.field private final unit:F


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x4

    .line 172
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Ldev/colorcc/Glass;->LOOK:[[F

    const/4 v0, 0x3

    .line 179
    new-array v1, v0, [F

    fill-array-data v1, :array_3

    sput-object v1, Ldev/colorcc/Glass;->BAND:[F

    .line 180
    new-array v1, v0, [F

    fill-array-data v1, :array_4

    sput-object v1, Ldev/colorcc/Glass;->GLOW_LIFT:[F

    const/4 v1, 0x2

    .line 191
    new-array v2, v1, [F

    fill-array-data v2, :array_5

    new-array v3, v1, [F

    fill-array-data v3, :array_6

    new-array v4, v1, [F

    fill-array-data v4, :array_7

    new-array v5, v1, [F

    fill-array-data v5, :array_8

    new-array v6, v1, [F

    fill-array-data v6, :array_9

    new-array v7, v1, [F

    fill-array-data v7, :array_a

    new-array v8, v1, [F

    fill-array-data v8, :array_b

    filled-new-array/range {v2 .. v8}, [[F

    move-result-object v1

    sput-object v1, Ldev/colorcc/Glass;->TUNE_RANGE:[[F

    const/4 v1, 0x0

    const/4 v2, 0x7

    .line 192
    invoke-static {v1, v0, v2}, Ldev/colorcc/Logic;->tunes(Ljava/lang/String;II)[[F

    move-result-object v1

    sput-object v1, Ldev/colorcc/Glass;->tune:[[F

    .line 194
    new-array v1, v0, [F

    fill-array-data v1, :array_c

    sput-object v1, Ldev/colorcc/Glass;->OLD_STEPS:[F

    const/4 v1, 0x5

    .line 214
    sput v1, Ldev/colorcc/Glass;->unseenLogs:I

    .line 224
    new-array v1, v0, [F

    fill-array-data v1, :array_d

    sput-object v1, Ldev/colorcc/Glass;->SHEEN:[F

    .line 229
    new-array v1, v0, [F

    fill-array-data v1, :array_e

    sput-object v1, Ldev/colorcc/Glass;->THICK:[F

    .line 233
    new-array v1, v0, [F

    fill-array-data v1, :array_f

    sput-object v1, Ldev/colorcc/Glass;->DIFFUSE:[F

    .line 243
    new-array v1, v0, [F

    fill-array-data v1, :array_10

    sput-object v1, Ldev/colorcc/Glass;->VIVID:[F

    .line 245
    new-array v0, v0, [F

    fill-array-data v0, :array_11

    sput-object v0, Ldev/colorcc/Glass;->WIDEN:[F

    .line 250
    new-instance v0, Landroid/graphics/BitmapShader;

    const/4 v1, 0x1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    sput-object v0, Ldev/colorcc/Glass;->NOTHING:Landroid/graphics/Shader;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 259
    sput v0, Ldev/colorcc/Glass;->pictureScale:F

    .line 265
    sput v0, Ldev/colorcc/Glass;->softScale:F

    sput v0, Ldev/colorcc/Glass;->beforeSoftScale:F

    .line 281
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    sput-object v1, Ldev/colorcc/Glass;->moving:Ljava/util/Set;

    .line 347
    invoke-static {}, Ldev/colorcc/Glass;->shadeColours()Landroid/graphics/ColorFilter;

    move-result-object v1

    sput-object v1, Ldev/colorcc/Glass;->SHADE_COLOURS:Landroid/graphics/ColorFilter;

    .line 375
    invoke-static {}, Ldev/colorcc/Glass;->liveColours()Landroid/graphics/ColorFilter;

    move-result-object v1

    sput-object v1, Ldev/colorcc/Glass;->LIVE_COLOURS:Landroid/graphics/ColorFilter;

    const v1, 0x3f999999    # 1.1999999f

    const v2, 0x3f3e76c9    # 0.744f

    .line 394
    invoke-static {v1, v2}, Ldev/colorcc/Glass;->fromScreen(FF)Landroid/graphics/ColorFilter;

    move-result-object v1

    sput-object v1, Ldev/colorcc/Glass;->SHADE_FROM_SCREEN:Landroid/graphics/ColorFilter;

    const v1, 0x3f19999a    # 0.6f

    .line 395
    invoke-static {v0, v1}, Ldev/colorcc/Glass;->fromScreen(FF)Landroid/graphics/ColorFilter;

    move-result-object v0

    sput-object v0, Ldev/colorcc/Glass;->LIVE_FROM_SCREEN:Landroid/graphics/ColorFilter;

    const/4 v0, 0x0

    .line 506
    sput v0, Ldev/colorcc/Glass;->lightX:F

    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/colorcc/Glass;->lightY:F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3d23d70a    # 0.04f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3e19999a    # 0.15f
        0x3f666666    # 0.9f
        0x3e23d70a    # 0.16f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_3
    .array-data 4
        0x40a00000    # 5.0f
        0x40400000    # 3.0f
        0x40400000    # 3.0f
    .end array-data

    :array_4
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3e99999a    # 0.3f
        0x3e99999a    # 0.3f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x40200000    # 2.5f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x40000000    # 2.0f
    .end array-data

    :array_7
    .array-data 4
        0x3ecccccd    # 0.4f
        0x400ccccd    # 2.2f
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x40000000    # 2.0f
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x3fcccccd    # 1.6f
    .end array-data

    :array_a
    .array-data 4
        0x3e99999a    # 0.3f
        0x3fd9999a    # 1.7f
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x40200000    # 2.5f
    .end array-data

    :array_c
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3fcccccd    # 1.6f
    .end array-data

    :array_d
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3df5c28f    # 0.12f
        0x3e0f5c29    # 0.14f
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x3d8f5c29    # 0.07f
        0x3d75c28f    # 0.06f
    .end array-data

    :array_f
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_10
    .array-data 4
        0x3f933333    # 1.15f
        0x3fa66666    # 1.3f
        0x3fb33333    # 1.4f
    .end array-data

    :array_11
    .array-data 4
        0x3fa66666    # 1.3f
        0x3f8ccccd    # 1.1f
        0x3f99999a    # 1.2f
    .end array-data
.end method

.method constructor <init>(FIIFF)V
    .locals 4

    .line 306
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 289
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    .line 290
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    .line 291
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/colorcc/Glass;->edge:Landroid/graphics/Paint;

    .line 292
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Ldev/colorcc/Glass;->glass:Landroid/graphics/Paint;

    .line 293
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    .line 294
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/colorcc/Glass;->inset:Landroid/graphics/RectF;

    .line 295
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/colorcc/Glass;->shape:Landroid/graphics/Path;

    const/4 v1, 0x3

    .line 297
    new-array v3, v1, [F

    fill-array-data v3, :array_0

    iput-object v3, p0, Ldev/colorcc/Glass;->at:[F

    const/16 v3, 0xff

    .line 303
    iput v3, p0, Ldev/colorcc/Glass;->alpha:I

    .line 746
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, p0, Ldev/colorcc/Glass;->place:Landroid/graphics/Matrix;

    .line 747
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Ldev/colorcc/Glass;->pictureFill:Landroid/graphics/Paint;

    .line 307
    iput p1, p0, Ldev/colorcc/Glass;->radius:F

    .line 308
    iput p2, p0, Ldev/colorcc/Glass;->idle:I

    .line 309
    iput p3, p0, Ldev/colorcc/Glass;->active:I

    .line 310
    iput p4, p0, Ldev/colorcc/Glass;->centerX:F

    .line 311
    iput p5, p0, Ldev/colorcc/Glass;->centerY:F

    .line 312
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 313
    iget p3, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p3, 0x43b40000    # 360.0f

    div-float/2addr p1, p3

    iput p1, p0, Ldev/colorcc/Glass;->unit:F

    .line 314
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p0, 0x3f19999a    # 0.6f

    mul-float/2addr p1, p0

    .line 315
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p0, 0x4dffffff    # 5.3687088E8f

    .line 316
    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 317
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static bending()Z
    .locals 1

    .line 488
    sget-object v0, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static blending()Z
    .locals 6

    .line 422
    sget-object v0, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 423
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Ldev/colorcc/Glass;->changedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xb4

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    .line 424
    sput-object v0, Ldev/colorcc/Glass;->beforeSoft:Landroid/graphics/Shader;

    sput-object v0, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    return v1
.end method

.method private cornerRadius()F
    .locals 2

    .line 549
    iget-object v0, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Ldev/colorcc/Glass;->cornerFor(FF)F

    move-result p0

    return p0
.end method

.method private darkWash()Z
    .locals 1

    .line 417
    sget-boolean v0, Ldev/colorcc/Glass;->dark:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Ldev/colorcc/Glass;->steady:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private drawLens(Landroid/graphics/Canvas;Landroid/graphics/RuntimeShader;FZFFFFFIZ)V
    .locals 12

    .line 644
    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 645
    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v6

    const-string v2, "box"

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 646
    const-string v2, "radius"

    invoke-virtual {p2, v2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 647
    iget-object v2, p0, Ldev/colorcc/Glass;->at:[F

    const/4 v8, 0x0

    aget v3, v2, v8

    const/4 v9, 0x1

    aget v2, v2, v9

    const-string v4, "origin"

    invoke-virtual {p2, v4, v3, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 648
    const-string v2, "scale"

    sget v3, Ldev/colorcc/Glass;->backdropScale:F

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 649
    iget-object v2, p0, Ldev/colorcc/Glass;->at:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    const-string v4, "zoom"

    invoke-virtual {p2, v4, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    if-eqz p4, :cond_0

    move v2, v10

    goto :goto_0

    :cond_0
    move v2, v11

    .line 650
    :goto_0
    const-string v4, "seen"

    invoke-virtual {p2, v4, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 651
    sget-object v2, Ldev/colorcc/Glass;->WIDEN:[F

    sget v4, Ldev/colorcc/Glass;->look:I

    aget v2, v2, v4

    const-string v4, "widen"

    invoke-virtual {p2, v4, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v7, v2

    .line 654
    iget v2, p0, Ldev/colorcc/Glass;->unit:F

    sget-object v4, Ldev/colorcc/Glass;->BAND:[F

    sget v5, Ldev/colorcc/Glass;->look:I

    aget v4, v4, v5

    mul-float/2addr v2, v4

    invoke-static {v3}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const-string v3, "band"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 655
    iget v2, p0, Ldev/colorcc/Glass;->unit:F

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    const-string v3, "stroke"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 657
    invoke-static {v9}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v2

    mul-float v2, v2, p7

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-direct {p0}, Ldev/colorcc/Glass;->darkWash()Z

    move-result v2

    if-eqz v2, :cond_1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float v2, v2, p8

    move v6, v2

    goto :goto_1

    :cond_1
    move/from16 v6, p8

    :goto_1
    const-string v2, "look"

    move-object v1, p2

    move/from16 v3, p5

    move/from16 v4, p6

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    if-eqz p11, :cond_2

    .line 659
    iget-boolean v1, p0, Ldev/colorcc/Glass;->recessed:Z

    if-nez v1, :cond_2

    sget-object v1, Ldev/colorcc/Glass;->SHEEN:[F

    sget v2, Ldev/colorcc/Glass;->look:I

    aget v1, v1, v2

    invoke-static {v9}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v2

    mul-float/2addr v1, v2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v11

    :goto_2
    const/4 v7, 0x6

    if-eqz p11, :cond_4

    iget-boolean v1, p0, Ldev/colorcc/Glass;->recessed:Z

    if-eqz v1, :cond_3

    const v1, 0x3e99999a    # 0.3f

    goto :goto_3

    :cond_3
    const v1, -0x41dc28f6    # -0.16f

    :goto_3
    invoke-static {v7}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v2

    mul-float/2addr v1, v2

    move v4, v1

    goto :goto_4

    :cond_4
    move v4, v11

    :goto_4
    if-eqz p4, :cond_5

    .line 660
    sget-object v1, Ldev/colorcc/Glass;->DIFFUSE:[F

    sget v2, Ldev/colorcc/Glass;->look:I

    aget v1, v1, v2

    const/4 v2, 0x4

    invoke-static {v2}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    move v5, v1

    goto :goto_5

    :cond_5
    move v5, v11

    :goto_5
    sget-object v1, Ldev/colorcc/Glass;->GLOW_LIFT:[F

    sget v2, Ldev/colorcc/Glass;->look:I

    aget v6, v1, v2

    .line 659
    const-string v2, "depth"

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    if-eqz p4, :cond_6

    .line 661
    sget-object v2, Ldev/colorcc/Glass;->soft:Landroid/graphics/Shader;

    goto :goto_6

    :cond_6
    sget-object v2, Ldev/colorcc/Glass;->NOTHING:Landroid/graphics/Shader;

    :goto_6
    const-string v3, "soft"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    if-eqz p4, :cond_7

    .line 662
    sget-object v2, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    if-eqz v2, :cond_7

    move v8, v9

    :cond_7
    if-eqz v8, :cond_8

    .line 663
    sget-object v2, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    goto :goto_7

    :cond_8
    sget-object v2, Ldev/colorcc/Glass;->NOTHING:Landroid/graphics/Shader;

    :goto_7
    const-string v3, "before"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    if-eqz v8, :cond_9

    .line 664
    sget-object v2, Ldev/colorcc/Glass;->beforeSoft:Landroid/graphics/Shader;

    goto :goto_8

    :cond_9
    sget-object v2, Ldev/colorcc/Glass;->NOTHING:Landroid/graphics/Shader;

    :goto_8
    const-string v3, "beforeSoft"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 665
    const-string v2, "beforeScale"

    sget v3, Ldev/colorcc/Glass;->beforeScale:F

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 666
    const-string v2, "softScale"

    sget v3, Ldev/colorcc/Glass;->softScale:F

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 667
    const-string v2, "beforeSoftScale"

    sget v3, Ldev/colorcc/Glass;->beforeSoftScale:F

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    if-eqz v8, :cond_a

    .line 668
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Ldev/colorcc/Glass;->changedAt:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x43340000    # 180.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v10

    :cond_a
    const-string v2, "blend"

    invoke-virtual {p2, v2, v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 669
    sget v2, Ldev/colorcc/Glass;->lightX:F

    sget v3, Ldev/colorcc/Glass;->lightY:F

    const-string v4, "light"

    invoke-virtual {p2, v4, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 670
    const-string v2, "vivid"

    move/from16 v3, p9

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    if-eqz p11, :cond_c

    .line 671
    iget-boolean v2, p0, Ldev/colorcc/Glass;->recessed:Z

    if-eqz v2, :cond_b

    sget-object v2, Ldev/colorcc/Glass;->THICK:[F

    sget v3, Ldev/colorcc/Glass;->look:I

    aget v2, v2, v3

    neg-float v2, v2

    goto :goto_9

    :cond_b
    sget-object v2, Ldev/colorcc/Glass;->THICK:[F

    sget v3, Ldev/colorcc/Glass;->look:I

    aget v2, v2, v3

    :goto_9
    invoke-static {v7}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v3

    mul-float v11, v2, v3

    :cond_c
    const-string v2, "thick"

    invoke-virtual {p2, v2, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 672
    const-string v2, "wash"

    move/from16 v3, p10

    invoke-virtual {p2, v2, v3}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    if-eqz p4, :cond_d

    .line 673
    sget-object v2, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    goto :goto_a

    :cond_d
    sget-object v2, Ldev/colorcc/Glass;->NOTHING:Landroid/graphics/Shader;

    :goto_a
    const-string v3, "backdrop"

    invoke-virtual {p2, v3, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 674
    iget-object v2, p0, Ldev/colorcc/Glass;->glass:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 675
    iget-object v1, p0, Ldev/colorcc/Glass;->glass:Landroid/graphics/Paint;

    iget v2, p0, Ldev/colorcc/Glass;->alpha:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 676
    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/colorcc/Glass;->glass:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawLevel(Landroid/graphics/Canvas;)V
    .locals 6

    .line 633
    iget v0, p0, Ldev/colorcc/Glass;->level:F

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 634
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 635
    iget-object v1, p0, Ldev/colorcc/Glass;->shape:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 636
    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-double v1, v1

    iget-object v3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iget v2, p0, Ldev/colorcc/Glass;->level:F

    mul-float/2addr v1, v2

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v2

    .line 637
    iget-object v2, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget v4, p0, Ldev/colorcc/Glass;->centerX:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    iget v5, p0, Ldev/colorcc/Glass;->centerY:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget-object p0, p0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 638
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_0
    return-void
.end method

.method private drawPicture(Landroid/graphics/Canvas;F)Z
    .locals 5

    .line 705
    invoke-static {}, Ldev/colorcc/Glass;->readable()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 707
    :cond_0
    iget-object v2, p0, Ldev/colorcc/Glass;->pictureShader:Landroid/graphics/Shader;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldev/colorcc/Glass;->pictureOf:Landroid/graphics/Bitmap;

    if-eq v2, v0, :cond_2

    .line 708
    :cond_1
    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v0, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Ldev/colorcc/Glass;->pictureShader:Landroid/graphics/Shader;

    .line 709
    iput-object v0, p0, Ldev/colorcc/Glass;->pictureOf:Landroid/graphics/Bitmap;

    .line 711
    :cond_2
    iget-object v0, p0, Ldev/colorcc/Glass;->at:[F

    invoke-direct {p0, v0}, Ldev/colorcc/Glass;->restPosition([F)Z

    .line 713
    iget-object v0, p0, Ldev/colorcc/Glass;->place:Landroid/graphics/Matrix;

    iget-object v2, p0, Ldev/colorcc/Glass;->at:[F

    aget v1, v2, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 714
    iget-object v0, p0, Ldev/colorcc/Glass;->place:Landroid/graphics/Matrix;

    sget v1, Ldev/colorcc/Glass;->pictureScale:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 715
    iget-object v0, p0, Ldev/colorcc/Glass;->place:Landroid/graphics/Matrix;

    invoke-virtual {v0, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 716
    iget-object v0, p0, Ldev/colorcc/Glass;->pictureShader:Landroid/graphics/Shader;

    iget-object v1, p0, Ldev/colorcc/Glass;->place:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 717
    iget-object v0, p0, Ldev/colorcc/Glass;->pictureFill:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/colorcc/Glass;->pictureShader:Landroid/graphics/Shader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 718
    iget-object v0, p0, Ldev/colorcc/Glass;->pictureFill:Landroid/graphics/Paint;

    iget v1, p0, Ldev/colorcc/Glass;->alpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 719
    iget-object v0, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget-object p0, p0, Ldev/colorcc/Glass;->pictureFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return v3
.end method

.method private drawPlain(Landroid/graphics/Canvas;F)V
    .locals 1

    const/4 v0, 0x0

    .line 751
    invoke-direct {p0, p1, p2, v0}, Ldev/colorcc/Glass;->drawPlain(Landroid/graphics/Canvas;FZ)V

    return-void
.end method

.method private drawPlain(Landroid/graphics/Canvas;FZ)V
    .locals 5

    .line 755
    invoke-direct {p0, p3}, Ldev/colorcc/Glass;->washColour(Z)I

    move-result p3

    .line 756
    iget-object v0, p0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 757
    iget-object v0, p0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-direct {p0, p3}, Ldev/colorcc/Glass;->scaled(I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 758
    iget-object p3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 759
    iget-object p3, p0, Ldev/colorcc/Glass;->edge:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p3

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    .line 760
    iget-object v0, p0, Ldev/colorcc/Glass;->inset:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, p3

    iget-object v2, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, p3

    iget-object v3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, p3

    iget-object v4, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, p3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v0, 0x0

    sub-float/2addr p2, p3

    .line 761
    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 762
    iget-object p3, p0, Ldev/colorcc/Glass;->edge:Landroid/graphics/Paint;

    const v0, 0x4dffffff    # 5.3687088E8f

    invoke-direct {p0, v0}, Ldev/colorcc/Glass;->scaled(I)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 763
    iget-object p3, p0, Ldev/colorcc/Glass;->inset:Landroid/graphics/RectF;

    iget-object p0, p0, Ldev/colorcc/Glass;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p2, p0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static fromScreen(FF)Landroid/graphics/ColorFilter;
    .locals 4

    .line 398
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 399
    invoke-virtual {v0, p0}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 400
    new-instance p0, Landroid/graphics/ColorMatrix;

    const/16 v1, 0x14

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v2, 0x2

    aput v3, v1, v2

    const/4 v2, 0x3

    aput v3, v1, v2

    const/4 v2, 0x4

    aput v3, v1, v2

    const/4 v2, 0x5

    aput v3, v1, v2

    const/4 v2, 0x6

    aput p1, v1, v2

    const/4 v2, 0x7

    aput v3, v1, v2

    const/16 v2, 0x8

    aput v3, v1, v2

    const/16 v2, 0x9

    aput v3, v1, v2

    const/16 v2, 0xa

    aput v3, v1, v2

    const/16 v2, 0xb

    aput v3, v1, v2

    const/16 v2, 0xc

    aput p1, v1, v2

    const/16 p1, 0xd

    aput v3, v1, p1

    const/16 p1, 0xe

    aput v3, v1, p1

    const/16 p1, 0xf

    aput v3, v1, p1

    const/16 p1, 0x10

    aput v3, v1, p1

    const/16 p1, 0x11

    aput v3, v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    const/16 v2, 0x12

    aput p1, v1, v2

    const/16 p1, 0x13

    aput v3, v1, p1

    invoke-direct {p0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-virtual {v0, p0}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 405
    new-instance p0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {p0, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    return-object p0
.end method

.method private static lens()Landroid/graphics/RuntimeShader;
    .locals 3

    .line 326
    sget-object v0, Ldev/colorcc/Glass;->lens:Landroid/graphics/RuntimeShader;

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/colorcc/Glass;->lensBroken:Z

    if-nez v0, :cond_0

    .line 328
    :try_start_0
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform shader backdrop;\nuniform shader soft;\nuniform shader before;\nuniform shader beforeSoft;\nuniform float beforeScale;\nuniform float softScale;\nuniform float beforeSoftScale;\nuniform float blend;\nuniform float4 box;\nuniform float radius;\nuniform float2 origin;\nuniform float scale;\nuniform float zoom;\nuniform float seen;\nuniform float widen;\nuniform float band;\nuniform float stroke;\nuniform float4 look;\nuniform float4 depth;\nuniform float2 light;\nuniform float vivid;\nuniform float thick;\nlayout(color) uniform half4 wash;\nhalf3 softAt(float2 q) {\n  return (soft.eval(q + float2(-0.5, -0.5)).rgb + soft.eval(q + float2(0.5, -0.5)).rgb\n      + soft.eval(q + float2(-0.5, 0.5)).rgb + soft.eval(q + float2(0.5, 0.5)).rgb) * 0.25;\n}\nhalf4 main(float2 xy) {\n  float2 h = box.zw * 0.5;\n  float2 p = xy - box.xy - h;\n  float r = min(radius, min(h.x, h.y));\n  float2 q = abs(p) - h + r;\n  float d = min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n  half cover = half(clamp(0.5 - d, 0.0, 1.0));\n  if (cover <= 0.0) { return half4(0.0); }\n  float2 n = (q.x > 0.0 && q.y > 0.0) ? normalize(q) : (q.x > q.y ? float2(1.0, 0.0) : float2(0.0, 1.0));\n  n *= float2(p.x < 0.0 ? -1.0 : 1.0, p.y < 0.0 ? -1.0 : 1.0);\n  half3 env = half3(1.0);\n  if (seen > 0.5) {\n    float2 base = origin + (box.xy + h + p * widen) * zoom;\n    float2 at = base * scale;\n    env = backdrop.eval(at).rgb;\n    if (depth.z > 0.0) { env = mix(env, softAt(at * softScale), half(depth.z)); }\n    if (blend < 1.0) {\n      float2 bt = base * beforeScale;\n      half3 old = before.eval(bt).rgb;\n      if (depth.z > 0.0) { old = mix(old, beforeSoft.eval(bt * beforeSoftScale).rgb, half(depth.z)); }\n      env = mix(old, env, half(blend));\n    }\n    half l = dot(env, half3(0.299, 0.587, 0.114));\n    env = clamp(mix(half3(l), env, half(vivid)), 0.0, 1.0);\n    env = env + (1.0 - env) * half(look.w);\n  }\n  half4 w = half4(wash.rgb * wash.a, wash.a);\n  half f = half(look.x * seen);\n  half3 c = w.rgb + env * f * (1.0 - w.a);\n  half a = w.a + f * (1.0 - w.a);\n  float t = clamp(1.0 + d / band, 0.0, 1.0);\n  half g = half(look.y * t * t * (seen > 0.5 ? 1.0 : 0.3));\n  c = (env + (1.0 - env) * half(depth.w)) * g + c * (1.0 - g);\n  a = g + a * (1.0 - g);\n  float lit = dot(n, light);\n  float top = clamp((1.0 - dot(p / h, light)) / 1.1, 0.0, 1.0);\n  half sheen = half(depth.x * (1.0 - top) * (1.0 - top));\n  c = half3(sheen) + c * (1.0 - sheen);\n  a = sheen + a * (1.0 - sheen);\n  float inner = clamp(1.0 + d / (stroke * 5.0), 0.0, 1.0);\n  half shade = half(abs(depth.y) * inner * inner * max(depth.y > 0.0 ? lit : -lit, 0.0));\n  c = c * (1.0 - shade);\n  a = shade + a * (1.0 - shade);\n  half th = half(thick * clamp(dot(p / h, light), -1.0, 1.0));\n  c = th > 0.0 ? c + (a - c) * th : c * (1.0 + th);\n  float3 n3 = fract(floor(xy).xyx * 0.1031);\n  n3 += float3(dot(n3, n3.yzx + 33.33));\n  half dither = half((fract((n3.x + n3.y) * n3.z) - 0.5) / 255.0);\n  float s = max(stroke * 0.5, 0.8);\n  half line = half(clamp(1.0 - abs(d + s) / (s + 0.5), 0.0, 1.0) * look.z * (0.4 + 0.6 * abs(lit)));\n  c = mix(env, half3(1.0), 0.55) * line + c * (1.0 - line);\n  a = line + a * (1.0 - line);\n  return half4(clamp(c + dither * a, 0.0, a), a) * cover;\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/colorcc/Glass;->lens:Landroid/graphics/RuntimeShader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    .line 330
    sput-boolean v1, Ldev/colorcc/Glass;->lensBroken:Z

    .line 331
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "glass shader not compiled, plain glass instead: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 334
    :cond_0
    :goto_0
    sget-object v0, Ldev/colorcc/Glass;->lens:Landroid/graphics/RuntimeShader;

    return-object v0
.end method

.method private lit()Z
    .locals 2

    .line 681
    iget v0, p0, Ldev/colorcc/Glass;->level:F

    const v1, 0x3f7fbe77    # 0.999f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget p0, p0, Ldev/colorcc/Glass;->active:I

    ushr-int/lit8 p0, p0, 0x18

    const/16 v0, 0xf0

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static liveColours()Landroid/graphics/ColorFilter;
    .locals 3

    .line 378
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 380
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 381
    new-instance v1, Landroid/graphics/ColorMatrix;

    const/16 v2, 0x14

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 386
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    return-object v1

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x3dec0000    # -37.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x3dec0000    # -37.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x3dec0000    # -37.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method static pillRadius(FF)F
    .locals 1

    .line 566
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 567
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    iget p1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x43b40000    # 360.0f

    div-float/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static prepare()V
    .locals 0

    .line 322
    invoke-static {}, Ldev/colorcc/Glass;->lens()Landroid/graphics/RuntimeShader;

    return-void
.end method

.method private static readable()Landroid/graphics/Bitmap;
    .locals 4

    .line 728
    sget-object v0, Ldev/colorcc/Glass;->picture:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 729
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 730
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-eq v2, v3, :cond_1

    return-object v0

    .line 731
    :cond_1
    sget-object v2, Ldev/colorcc/Glass;->copiedFrom:Landroid/graphics/Bitmap;

    if-eq v2, v0, :cond_2

    .line 732
    sput-object v0, Ldev/colorcc/Glass;->copiedFrom:Landroid/graphics/Bitmap;

    .line 734
    :try_start_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Ldev/colorcc/Glass;->copied:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 737
    :catchall_0
    sput-object v1, Ldev/colorcc/Glass;->copied:Landroid/graphics/Bitmap;

    .line 740
    :cond_2
    :goto_0
    sget-object v0, Ldev/colorcc/Glass;->copied:Landroid/graphics/Bitmap;

    return-object v0

    :cond_3
    :goto_1
    return-object v1
.end method

.method private restPosition([F)Z
    .locals 13

    .line 777
    invoke-virtual {p0}, Ldev/colorcc/Glass;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p0

    .line 778
    :goto_0
    instance-of v0, p0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p0

    goto :goto_0

    .line 779
    :cond_0
    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object p0, v1

    :goto_1
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v5, p0

    move v6, v2

    move v7, v6

    move v4, v3

    move v3, v0

    :goto_2
    const/4 v8, 0x1

    if-eqz v5, :cond_c

    .line 787
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    .line 788
    sget-object v10, Ldev/colorcc/Glass;->slideRoot:Landroid/view/View;

    if-ne v5, v10, :cond_2

    move v7, v8

    :cond_2
    if-nez v7, :cond_4

    .line 790
    sget-object v10, Ldev/colorcc/Glass;->moving:Ljava/util/Set;

    invoke-interface {v10, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_3

    :cond_3
    move v10, v2

    goto :goto_4

    :cond_4
    :goto_3
    move v10, v8

    :goto_4
    if-eq v5, p0, :cond_5

    if-nez v10, :cond_5

    .line 794
    invoke-virtual {v5}, Landroid/view/View;->getPivotX()F

    move-result v11

    invoke-virtual {v5}, Landroid/view/View;->getPivotX()F

    move-result v12

    sub-float/2addr v0, v12

    invoke-virtual {v5}, Landroid/view/View;->getScaleX()F

    move-result v12

    mul-float/2addr v0, v12

    add-float/2addr v0, v11

    .line 795
    invoke-virtual {v5}, Landroid/view/View;->getPivotY()F

    move-result v11

    invoke-virtual {v5}, Landroid/view/View;->getPivotY()F

    move-result v12

    sub-float/2addr v3, v12

    invoke-virtual {v5}, Landroid/view/View;->getScaleY()F

    move-result v12

    mul-float/2addr v3, v12

    add-float/2addr v3, v11

    .line 796
    invoke-virtual {v5}, Landroid/view/View;->getScaleX()F

    move-result v11

    mul-float/2addr v4, v11

    .line 798
    :cond_5
    instance-of v11, v9, Landroid/view/View;

    if-eqz v11, :cond_6

    move-object v12, v9

    check-cast v12, Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    instance-of v12, v12, Landroid/widget/HorizontalScrollView;

    if-eqz v12, :cond_6

    goto :goto_5

    .line 799
    :cond_6
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v0, v12

    :goto_5
    if-nez v10, :cond_7

    .line 801
    invoke-virtual {v5}, Landroid/view/View;->getTranslationX()F

    move-result v10

    add-float/2addr v0, v10

    .line 802
    invoke-virtual {v5}, Landroid/view/View;->getTranslationY()F

    move-result v10

    add-float/2addr v3, v10

    .line 805
    :cond_7
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v10

    if-eqz v11, :cond_8

    if-nez v7, :cond_8

    move-object v12, v9

    check-cast v12, Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getScrollY()I

    move-result v12

    goto :goto_6

    :cond_8
    move v12, v2

    :goto_6
    sub-int/2addr v10, v12

    int-to-float v10, v10

    add-float/2addr v3, v10

    .line 806
    sget-object v10, Ldev/colorcc/Glass;->bendRoot:Landroid/view/View;

    if-eq v5, v10, :cond_9

    sget-object v10, Ldev/colorcc/Glass;->menuRoot:Landroid/view/View;

    if-eq v5, v10, :cond_9

    sget-object v10, Ldev/colorcc/Glass;->noteRoot:Landroid/view/View;

    if-eq v5, v10, :cond_9

    sget-object v10, Ldev/colorcc/Glass;->previewRoot:Landroid/view/View;

    if-ne v5, v10, :cond_a

    :cond_9
    move v6, v8

    :cond_a
    if-eqz v11, :cond_b

    .line 807
    check-cast v9, Landroid/view/View;

    move-object v5, v9

    goto/16 :goto_2

    :cond_b
    move-object v5, v1

    goto/16 :goto_2

    .line 809
    :cond_c
    aput v0, p1, v2

    .line 810
    aput v3, p1, v8

    const/4 p0, 0x2

    .line 811
    aput v4, p1, p0

    return v6
.end method

.method private scaled(I)I
    .locals 0

    ushr-int/lit8 p1, p1, 0x18

    .line 816
    iget p0, p0, Ldev/colorcc/Glass;->alpha:I

    mul-int/2addr p1, p0

    int-to-float p0, p1

    const/high16 p1, 0x437f0000    # 255.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Z
    .locals 10

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 430
    sget-object v1, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    if-nez v1, :cond_0

    return v0

    .line 431
    :cond_0
    sget-boolean v1, Ldev/colorcc/Glass;->stale:Z

    .line 432
    sput-boolean v0, Ldev/colorcc/Glass;->stale:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p0, :cond_1

    .line 434
    sput-object v3, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    .line 435
    sput-object v3, Ldev/colorcc/Glass;->soft:Landroid/graphics/Shader;

    .line 436
    sput-object v3, Ldev/colorcc/Glass;->picture:Landroid/graphics/Bitmap;

    .line 437
    sput-object v3, Ldev/colorcc/Glass;->beforeSoft:Landroid/graphics/Shader;

    sput-object v3, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    return v2

    .line 444
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    if-nez v1, :cond_2

    .line 445
    sget-wide v6, Ldev/colorcc/Glass;->changedAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x1f4

    cmp-long v1, v6, v8

    if-lez v1, :cond_2

    move v0, v2

    :cond_2
    if-eqz v0, :cond_3

    .line 446
    sget-object v1, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    goto :goto_0

    :cond_3
    move-object v1, v3

    :goto_0
    sput-object v1, Ldev/colorcc/Glass;->before:Landroid/graphics/Shader;

    if-eqz v0, :cond_4

    .line 447
    sget-object v3, Ldev/colorcc/Glass;->soft:Landroid/graphics/Shader;

    :cond_4
    sput-object v3, Ldev/colorcc/Glass;->beforeSoft:Landroid/graphics/Shader;

    .line 448
    sget v0, Ldev/colorcc/Glass;->backdropScale:F

    sput v0, Ldev/colorcc/Glass;->beforeScale:F

    .line 449
    sget v0, Ldev/colorcc/Glass;->softScale:F

    sput v0, Ldev/colorcc/Glass;->beforeSoftScale:F

    .line 450
    sput-wide v4, Ldev/colorcc/Glass;->changedAt:J

    .line 451
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p0, v1, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    const/4 v1, 0x2

    .line 452
    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 453
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, p1, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 454
    invoke-virtual {v3, v1}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 455
    sput-object v0, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    .line 456
    sput-object v3, Ldev/colorcc/Glass;->soft:Landroid/graphics/Shader;

    .line 457
    sput p2, Ldev/colorcc/Glass;->backdropScale:F

    .line 458
    sput-object p0, Ldev/colorcc/Glass;->picture:Landroid/graphics/Bitmap;

    .line 459
    sput p2, Ldev/colorcc/Glass;->pictureScale:F

    .line 460
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p1, p0

    sput p1, Ldev/colorcc/Glass;->softScale:F

    return v2
.end method

.method static setLight(FF)Z
    .locals 4

    float-to-double v0, p0

    float-to-double v2, p1

    .line 510
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v0, v1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return v2

    :cond_0
    div-float/2addr p0, v0

    div-float/2addr p1, v0

    .line 515
    sget v0, Ldev/colorcc/Glass;->lightX:F

    mul-float/2addr v0, p0

    sget v1, Ldev/colorcc/Glass;->lightY:F

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    const v1, 0x3f7fd8ae    # 0.9994f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    return v2

    .line 516
    :cond_1
    sput p0, Ldev/colorcc/Glass;->lightX:F

    .line 517
    sput p1, Ldev/colorcc/Glass;->lightY:F

    const/4 p0, 0x1

    return p0
.end method

.method private static shadeColours()Landroid/graphics/ColorFilter;
    .locals 3

    .line 358
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const v1, 0x3f999999    # 1.1999999f

    .line 359
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 361
    new-instance v1, Landroid/graphics/ColorMatrix;

    const/16 v2, 0x14

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 366
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    return-object v1

    :array_0
    .array-data 4
        0x3f9eb852    # 1.24f
        0x0
        0x0
        0x0
        -0x3dc80000    # -46.0f
        0x0
        0x3f9eb852    # 1.24f
        0x0
        0x0
        -0x3dc80000    # -46.0f
        0x0
        0x0
        0x3f9eb852    # 1.24f
        0x0
        -0x3dc80000    # -46.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method static soften(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 10

    .line 471
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0xc

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 472
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v2, p1

    div-int/lit8 v2, v2, 0xc

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 474
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    if-lt p1, v5, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    if-lt p1, v9, :cond_0

    .line 475
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-static {p0, p1, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    .line 477
    :cond_0
    invoke-static {p0, v5, v9, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    mul-int p0, v5, v9

    .line 478
    new-array v3, p0, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v8, v5

    .line 479
    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x0

    :goto_1
    const/16 p1, 0x20

    if-ge p0, p1, :cond_1

    .line 480
    invoke-static {v3, v5, v9}, Ldev/colorcc/Logic;->smooth([III)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 481
    :cond_1
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v5, v9, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static staleBackdrop()V
    .locals 1

    .line 499
    sget-object v0, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Ldev/colorcc/Glass;->stale:Z

    return-void
.end method

.method private static tuned(I)F
    .locals 2

    .line 198
    sget v0, Ldev/colorcc/Glass;->look:I

    if-ltz v0, :cond_0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    sget-object v1, Ldev/colorcc/Glass;->tune:[[F

    aget-object v0, v1, v0

    aget p0, v0, p0

    return p0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private washColour(Z)I
    .locals 5

    .line 686
    sget v0, Ldev/colorcc/Glass;->look:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 687
    iget p0, p0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 p0, p0, 0x18

    int-to-double p0, p0

    const-wide v0, 0x406fe00000000000L    # 255.0

    div-double/2addr p0, v0

    const-wide v0, 0x3ff999999999999aL    # 1.6

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide v0, 0x406e600000000000L    # 243.0

    mul-double/2addr p0, v0

    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    add-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    shl-int/lit8 p1, p0, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    shl-int/lit8 v0, p0, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xff

    const/16 v4, 0xf0

    if-ne v0, v1, :cond_2

    .line 693
    iget v0, p0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 v0, v0, 0x18

    add-int/lit8 v0, v0, 0x8

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    const/16 p1, 0x20

    :goto_0
    add-int/2addr v0, p1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_1

    :cond_2
    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    .line 695
    iget-boolean p1, p0, Ldev/colorcc/Glass;->steady:Z

    if-nez p1, :cond_3

    iget p1, p0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 v0, p1, 0x18

    if-ge v0, v4, :cond_3

    ushr-int/lit8 p1, p1, 0x18

    int-to-float p1, p1

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_1

    :cond_3
    iget p1, p0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 p1, p1, 0x18

    .line 696
    :goto_1
    iget-boolean v0, p0, Ldev/colorcc/Glass;->steady:Z

    if-nez v0, :cond_4

    if-ge p1, v4, :cond_4

    int-to-float p1, p1

    invoke-static {v2}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0xef

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 699
    :cond_4
    invoke-direct {p0}, Ldev/colorcc/Glass;->darkWash()Z

    move-result v0

    if-eqz v0, :cond_5

    if-ge p1, v4, :cond_5

    add-int/lit8 p1, p1, 0xc

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    shl-int/lit8 p0, p0, 0x18

    return p0

    :cond_5
    shl-int/lit8 p1, p1, 0x18

    .line 700
    iget p0, p0, Ldev/colorcc/Glass;->idle:I

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method cornerFor(FF)F
    .locals 2

    .line 554
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 555
    iget p0, p0, Ldev/colorcc/Glass;->radius:F

    const/high16 v1, -0x40000000    # -2.0f

    cmpl-float v1, p0, v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    cmpg-float v1, p0, v1

    if-gez v1, :cond_1

    invoke-static {p1, p2}, Ldev/colorcc/Glass;->pillRadius(FF)F

    move-result p0

    return p0

    :cond_1
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 581
    iget-object v2, v0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    iget v2, v0, Ldev/colorcc/Glass;->alpha:I

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 582
    :cond_0
    invoke-direct {v0}, Ldev/colorcc/Glass;->cornerRadius()F

    move-result v3

    .line 584
    iget-object v2, v0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    iget v4, v0, Ldev/colorcc/Glass;->active:I

    invoke-direct {v0, v4}, Ldev/colorcc/Glass;->scaled(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 585
    invoke-virtual {v1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Ldev/colorcc/Glass;->lens()Landroid/graphics/RuntimeShader;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x0

    const/4 v12, 0x1

    if-eqz v2, :cond_4

    .line 588
    sget-object v5, Ldev/colorcc/Glass;->backdrop:Landroid/graphics/Shader;

    if-eqz v5, :cond_4

    sget-boolean v5, Ldev/colorcc/Glass;->stale:Z

    if-eqz v5, :cond_2

    iget-boolean v5, v0, Ldev/colorcc/Glass;->notes:Z

    if-eqz v5, :cond_4

    :cond_2
    iget-object v5, v0, Ldev/colorcc/Glass;->at:[F

    invoke-direct {v0, v5}, Ldev/colorcc/Glass;->restPosition([F)Z

    move-result v5

    if-nez v5, :cond_3

    iget-boolean v5, v0, Ldev/colorcc/Glass;->notes:Z

    if-eqz v5, :cond_4

    :cond_3
    move v13, v12

    goto :goto_1

    :cond_4
    move v13, v4

    .line 590
    :goto_1
    iget-boolean v5, v0, Ldev/colorcc/Glass;->notes:Z

    if-eqz v5, :cond_5

    if-nez v2, :cond_5

    sget v5, Ldev/colorcc/Glass;->unseenLogs:I

    if-lez v5, :cond_5

    sub-int/2addr v5, v12

    .line 591
    sput v5, Ldev/colorcc/Glass;->unseenLogs:I

    .line 592
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "notification glass drawn without the background: hardware "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 598
    :cond_5
    invoke-direct {v0}, Ldev/colorcc/Glass;->lit()Z

    move-result v5

    if-nez v5, :cond_f

    iget v5, v0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 v5, v5, 0x18

    const/16 v6, 0xf0

    if-lt v5, v6, :cond_6

    goto/16 :goto_4

    .line 603
    :cond_6
    sget v5, Ldev/colorcc/Glass;->look:I

    const/4 v14, 0x3

    if-ne v5, v14, :cond_9

    .line 604
    iget-object v2, v0, Ldev/colorcc/Glass;->underlay:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_7

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 606
    :cond_7
    sget-boolean v2, Ldev/colorcc/Glass;->dark:Z

    if-eqz v2, :cond_8

    iget v2, v0, Ldev/colorcc/Glass;->idle:I

    ushr-int/lit8 v4, v2, 0x18

    if-ge v4, v6, :cond_8

    ushr-int/lit8 v2, v2, 0x18

    add-int/lit8 v2, v2, 0x33

    const/16 v4, 0xff

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    goto :goto_2

    :cond_8
    iget v2, v0, Ldev/colorcc/Glass;->idle:I

    .line 607
    :goto_2
    iget-object v4, v0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 608
    iget-object v4, v0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Ldev/colorcc/Glass;->scaled(I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 609
    iget-object v2, v0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 610
    invoke-direct/range {p0 .. p1}, Ldev/colorcc/Glass;->drawLevel(Landroid/graphics/Canvas;)V

    return-void

    .line 613
    :cond_9
    sget-object v6, Ldev/colorcc/Glass;->LOOK:[[F

    aget-object v15, v6, v5

    .line 620
    iget-object v6, v0, Ldev/colorcc/Glass;->underlay:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_c

    if-eqz v6, :cond_a

    .line 615
    invoke-virtual {v6, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 618
    :cond_a
    iget-boolean v2, v0, Ldev/colorcc/Glass;->notes:Z

    if-eqz v2, :cond_b

    sget-object v2, Ldev/colorcc/Glass;->picture:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_b

    invoke-direct {v0, v1, v3}, Ldev/colorcc/Glass;->drawPicture(Landroid/graphics/Canvas;F)Z

    move-result v2

    if-eqz v2, :cond_b

    move v4, v12

    .line 619
    :cond_b
    invoke-direct {v0, v1, v3, v4}, Ldev/colorcc/Glass;->drawPlain(Landroid/graphics/Canvas;FZ)V

    goto :goto_3

    :cond_c
    const/16 v16, 0x2

    const/16 v17, 0x5

    if-eqz v6, :cond_e

    if-eqz v13, :cond_d

    move v6, v5

    .line 622
    aget v5, v15, v4

    aget v8, v15, v14

    sget-object v4, Ldev/colorcc/Glass;->VIVID:[F

    aget v4, v4, v6

    invoke-static/range {v17 .. v17}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v6

    mul-float v9, v4, v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v11}, Ldev/colorcc/Glass;->drawLens(Landroid/graphics/Canvas;Landroid/graphics/RuntimeShader;FZFFFFFIZ)V

    .line 623
    :cond_d
    iget-object v4, v0, Ldev/colorcc/Glass;->underlay:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 624
    aget v4, v15, v12

    invoke-static {v14}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v5

    mul-float v6, v4, v5

    aget v7, v15, v16

    aget v8, v15, v14

    sget-object v4, Ldev/colorcc/Glass;->VIVID:[F

    sget v5, Ldev/colorcc/Glass;->look:I

    aget v4, v4, v5

    invoke-static/range {v17 .. v17}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v5

    mul-float v9, v4, v5

    invoke-direct {v0, v13}, Ldev/colorcc/Glass;->washColour(Z)I

    move-result v10

    const/4 v11, 0x1

    const/4 v5, 0x0

    move v4, v13

    invoke-direct/range {v0 .. v11}, Ldev/colorcc/Glass;->drawLens(Landroid/graphics/Canvas;Landroid/graphics/RuntimeShader;FZFFFFFIZ)V

    move-object/from16 v1, p1

    goto :goto_3

    :cond_e
    move v1, v4

    move v4, v13

    .line 626
    aget v5, v15, v1

    aget v1, v15, v12

    invoke-static {v14}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v6

    mul-float/2addr v6, v1

    aget v7, v15, v16

    aget v8, v15, v14

    sget-object v1, Ldev/colorcc/Glass;->VIVID:[F

    sget v9, Ldev/colorcc/Glass;->look:I

    aget v1, v1, v9

    invoke-static/range {v17 .. v17}, Ldev/colorcc/Glass;->tuned(I)F

    move-result v9

    mul-float/2addr v9, v1

    invoke-direct {v0, v4}, Ldev/colorcc/Glass;->washColour(Z)I

    move-result v10

    const/4 v11, 0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v11}, Ldev/colorcc/Glass;->drawLens(Landroid/graphics/Canvas;Landroid/graphics/RuntimeShader;FZFFFFFIZ)V

    .line 628
    :goto_3
    invoke-direct/range {p0 .. p1}, Ldev/colorcc/Glass;->drawLevel(Landroid/graphics/Canvas;)V

    return-void

    .line 600
    :cond_f
    :goto_4
    iget-object v2, v0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_10
    :goto_5
    return-void
.end method

.method forNotes()Ldev/colorcc/Glass;
    .locals 1

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p0, Ldev/colorcc/Glass;->notes:Z

    return-object p0
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 837
    invoke-virtual {p0}, Ldev/colorcc/Glass;->invalidateSelf()V

    return-void
.end method

.method level()F
    .locals 0

    .line 535
    iget p0, p0, Ldev/colorcc/Glass;->level:F

    return p0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 9

    .line 571
    iget-object v0, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 572
    invoke-direct {p0}, Ldev/colorcc/Glass;->cornerRadius()F

    move-result v0

    .line 573
    iget-object v1, p0, Ldev/colorcc/Glass;->shape:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 574
    iget-object v1, p0, Ldev/colorcc/Glass;->shape:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 575
    iget-object v0, p0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Ldev/colorcc/Glass;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const v7, -0x14120e

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, -0x1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 577
    iget-object p0, p0, Ldev/colorcc/Glass;->underlay:Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method recessed()Ldev/colorcc/Glass;
    .locals 1

    const/4 v0, 0x1

    .line 523
    iput-boolean v0, p0, Ldev/colorcc/Glass;->recessed:Z

    return-object p0
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 841
    invoke-virtual {p0, p2, p3, p4}, Ldev/colorcc/Glass;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 820
    iput p1, p0, Ldev/colorcc/Glass;->alpha:I

    .line 821
    invoke-virtual {p0}, Ldev/colorcc/Glass;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 825
    iget-object v0, p0, Ldev/colorcc/Glass;->body:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 826
    iget-object v0, p0, Ldev/colorcc/Glass;->flood:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 827
    iget-object v0, p0, Ldev/colorcc/Glass;->edge:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 828
    iget-object v0, p0, Ldev/colorcc/Glass;->glass:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 829
    invoke-virtual {p0}, Ldev/colorcc/Glass;->invalidateSelf()V

    return-void
.end method

.method setLevel(F)V
    .locals 1

    .line 539
    invoke-static {p1}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p1

    .line 540
    iget v0, p0, Ldev/colorcc/Glass;->level:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 541
    :cond_0
    iput p1, p0, Ldev/colorcc/Glass;->level:F

    .line 542
    invoke-virtual {p0}, Ldev/colorcc/Glass;->invalidateSelf()V

    return-void
.end method

.method setUnderlay(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 528
    iput-object p1, p0, Ldev/colorcc/Glass;->underlay:Landroid/graphics/drawable/Drawable;

    .line 529
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 530
    invoke-virtual {p0}, Ldev/colorcc/Glass;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method steady()Ldev/colorcc/Glass;
    .locals 1

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Ldev/colorcc/Glass;->steady:Z

    return-object p0
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 845
    invoke-virtual {p0, p2}, Ldev/colorcc/Glass;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
