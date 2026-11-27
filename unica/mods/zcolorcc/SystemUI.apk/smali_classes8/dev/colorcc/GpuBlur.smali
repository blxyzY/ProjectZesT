.class final Ldev/colorcc/GpuBlur;
.super Ljava/lang/Object;
.source "GpuBlur.java"


# static fields
.field private static final KEEP:I = 0x3


# instance fields
.field final height:I

.field private final held:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroid/media/Image;",
            ">;"
        }
    .end annotation
.end field

.field private final node:Landroid/graphics/RenderNode;

.field private final paint:Landroid/graphics/Paint;

.field private final reader:Landroid/media/ImageReader;

.field private final renderer:Landroid/graphics/HardwareRenderer;

.field private final whole:Landroid/graphics/Rect;

.field final width:I


# direct methods
.method constructor <init>(II)V
    .locals 10

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/graphics/HardwareRenderer;

    invoke-direct {v0}, Landroid/graphics/HardwareRenderer;-><init>()V

    iput-object v0, p0, Ldev/colorcc/GpuBlur;->renderer:Landroid/graphics/HardwareRenderer;

    .line 31
    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "ColorCC blur"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Ldev/colorcc/GpuBlur;->node:Landroid/graphics/RenderNode;

    .line 32
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ldev/colorcc/GpuBlur;->paint:Landroid/graphics/Paint;

    .line 34
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v2, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    .line 37
    iput p1, p0, Ldev/colorcc/GpuBlur;->width:I

    .line 38
    iput p2, p0, Ldev/colorcc/GpuBlur;->height:I

    .line 39
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Ldev/colorcc/GpuBlur;->whole:Landroid/graphics/Rect;

    const/4 v7, 0x4

    const-wide/16 v8, 0x300

    const/4 v6, 0x1

    move v4, p1

    move v5, p2

    .line 40
    invoke-static/range {v4 .. v9}, Landroid/media/ImageReader;->newInstance(IIIIJ)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Ldev/colorcc/GpuBlur;->reader:Landroid/media/ImageReader;

    .line 42
    invoke-virtual {v1, v3, v3, v4, v5}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 43
    invoke-virtual {v0, v1}, Landroid/graphics/HardwareRenderer;->setContentRoot(Landroid/graphics/RenderNode;)V

    .line 44
    invoke-virtual {p1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Bitmap;FLandroid/graphics/ColorFilter;)Landroid/graphics/Bitmap;
    .locals 3

    .line 49
    iget-object v0, p0, Ldev/colorcc/GpuBlur;->node:Landroid/graphics/RenderNode;

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p2, p2, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v2

    :goto_0
    invoke-virtual {v0, p2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 50
    iget-object p2, p0, Ldev/colorcc/GpuBlur;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 51
    iget-object p2, p0, Ldev/colorcc/GpuBlur;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object p2

    .line 52
    iget-object p3, p0, Ldev/colorcc/GpuBlur;->whole:Landroid/graphics/Rect;

    iget-object v0, p0, Ldev/colorcc/GpuBlur;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1, v2, p3, v0}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 53
    iget-object p1, p0, Ldev/colorcc/GpuBlur;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 54
    iget-object p1, p0, Ldev/colorcc/GpuBlur;->renderer:Landroid/graphics/HardwareRenderer;

    invoke-virtual {p1}, Landroid/graphics/HardwareRenderer;->createRenderRequest()Landroid/graphics/HardwareRenderer$FrameRenderRequest;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/HardwareRenderer$FrameRenderRequest;->setWaitForPresent(Z)Landroid/graphics/HardwareRenderer$FrameRenderRequest;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/HardwareRenderer$FrameRenderRequest;->syncAndDraw()I

    .line 55
    iget-object p1, p0, Ldev/colorcc/GpuBlur;->reader:Landroid/media/ImageReader;

    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v2

    .line 57
    :cond_1
    iget-object p2, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 58
    :goto_1
    iget-object p2, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    const/4 p3, 0x3

    if-le p2, p3, :cond_2

    iget-object p2, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/Image;

    invoke-virtual {p2}, Landroid/media/Image;->close()V

    goto :goto_1

    .line 59
    :cond_2
    invoke-virtual {p1}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object p0

    invoke-static {p0, v2}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method release()V
    .locals 2

    .line 63
    iget-object v0, p0, Ldev/colorcc/GpuBlur;->renderer:Landroid/graphics/HardwareRenderer;

    invoke-virtual {v0}, Landroid/graphics/HardwareRenderer;->destroy()V

    .line 64
    iget-object v0, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/Image;

    invoke-virtual {v1}, Landroid/media/Image;->close()V

    goto :goto_0

    .line 65
    :cond_0
    iget-object v0, p0, Ldev/colorcc/GpuBlur;->held:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 66
    iget-object p0, p0, Ldev/colorcc/GpuBlur;->reader:Landroid/media/ImageReader;

    invoke-virtual {p0}, Landroid/media/ImageReader;->close()V

    return-void
.end method
