.class final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnimState"
.end annotation


# instance fields
.field bounceSent:Z

.field final cropB:I

.field final cropL:I

.field final cropR:I

.field final cropT:I

.field lastFrameMs:J

.field final matched:Z

.field final startCorner:F

.field final startCx:F

.field final startCy:F

.field final startMs:J

.field final startScale:F

.field final startSpringProg:F

.field final style:I


# direct methods
.method constructor <init>(ZIJFFFFIIIIF)V
    .registers 14

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-boolean p1, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->matched:Z

    .line 54
    iput p2, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->style:I

    .line 55
    iput-wide p3, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startMs:J

    .line 56
    iput-wide p3, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->lastFrameMs:J

    .line 57
    iput p5, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    .line 58
    iput p6, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    .line 59
    iput p7, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    .line 60
    iput p8, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCorner:F

    .line 61
    iput p9, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    .line 62
    iput p10, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    .line 63
    iput p11, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    .line 64
    iput p12, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    .line 65
    iput p13, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startSpringProg:F

    .line 66
    return-void
.end method
