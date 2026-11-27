.class final Ldev/flexy/controlcenter/Glass$Lite;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lite"
.end annotation


# instance fields
.field final add:Landroid/graphics/RuntimeShader;

.field final addPaint:Landroid/graphics/Paint;

.field final av:[F

.field colorsSet:Z

.field edgeBound:I

.field final erase:Landroid/graphics/RuntimeShader;

.field final erasePaint:Landroid/graphics/Paint;

.field final ev:[F

.field ground:I

.field surface:I

.field tint:I


# direct methods
.method constructor <init>()V
    .locals 3

    .prologue
    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 1425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1412
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nuniform float eraseAmt;\nhalf4 main(float2 coord) {\n    float a = sdRound(coord - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    float sd = a;\n    float e = eraseAmt;\n    if (mrg.x > 0.0) {\n        float b = sdRound(coord - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n    }\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    return half4(0.0, 0.0, 0.0, clamp(e, 0.0, 1.0) * cov);\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->erase:Landroid/graphics/RuntimeShader;

    .line 1413
    new-instance v0, Landroid/graphics/RuntimeShader;

    const-string v1, "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nlayout(color) uniform half4 ground;\nlayout(color) uniform half4 tint;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float4 light;\nuniform float4 edge;\nuniform float4 shade;\nuniform float2 innerShade;\nuniform float4 press;\nuniform float4 misc;\nuniform shader edgeTex;\nuniform float4 edgeMap;\nuniform float4 refr;\nfloat sdFast(float2 p, float2 hs, float r) {\n    float2 q = abs(p) - (hs - float2(r));\n    return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n}\nhalf4 main(float2 coord) {\n    float2 cA = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float sd = sdFast(coord - cA, hs, corner.y);\n    if (mrg.x > 0.0) {\n        float2 cB = (box2.xy + box2.zw) * 0.5;\n        float2 hsB = (box2.zw - box2.xy) * 0.5;\n        sd = min(sd, sdFast(coord - cB, hsB, corner2.y));\n    }\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float4 gr = float4(ground);\n    float3 col = gr.rgb * gr.a;\n    float al = gr.a;\n    float4 tn = float4(tint);\n    if (tn.a > 0.0) {\n        float ta = 0.8 * tn.a;\n        col = col * (1.0 - ta) + tn.rgb * ta;\n        al = al * (1.0 - ta) + ta;\n    }\n    float4 sf = float4(surface);\n    col = col * (1.0 - sf.a) + sf.rgb * sf.a;\n    al = al * (1.0 - sf.a) + sf.a;\n    float t = max(-sd, 0.0);\n    float glow = rim.z * 0.45 * clamp(1.0 - t / max(rim.x + 1.0, 1.5), 0.0, 1.0) + press.z * 0.14;\n    glow = clamp(glow, 0.0, 0.65);\n    col = col * (1.0 - glow) + float3(glow);\n    al = al * (1.0 - glow) + glow;\n    return half4(float4(col * cov, al * cov));\n}\n"

    invoke-direct {v0, v1}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    .line 1414
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->erasePaint:Landroid/graphics/Paint;

    .line 1415
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->addPaint:Landroid/graphics/Paint;

    .line 1416
    invoke-static {}, Ldev/flexy/controlcenter/Glass;->access$200()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->ev:[F

    .line 1417
    invoke-static {}, Ldev/flexy/controlcenter/Glass;->access$300()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->av:[F

    .line 1423
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->edgeBound:I

    .line 1426
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->ev:[F

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 1427
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->av:[F

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 1428
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->erasePaint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$Lite;->erase:Landroid/graphics/RuntimeShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1429
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->erasePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/BlendMode;->DST_OUT:Landroid/graphics/BlendMode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 1430
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Lite;->addPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1431
    return-void
.end method
