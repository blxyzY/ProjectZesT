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

.field final matched:Z

.field final startCorner:F

.field final startCx:F

.field final startCy:F

.field final startMs:J

.field final startScale:F

.field final startSpringProg:F


# direct methods
.method constructor <init>(ZJFFFFIIIIF)V
    .registers 13

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-boolean p1, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->matched:Z

    .line 46
    iput-wide p2, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startMs:J

    .line 47
    iput p4, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCx:F

    .line 48
    iput p5, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCy:F

    .line 49
    iput p6, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startScale:F

    .line 50
    iput p7, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startCorner:F

    .line 51
    iput p8, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropL:I

    .line 52
    iput p9, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropT:I

    .line 53
    iput p10, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropR:I

    .line 54
    iput p11, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->cropB:I

    .line 55
    iput p12, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$AnimState;->startSpringProg:F

    .line 56
    return-void
.end method
