.class final Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;
.super Ljava/lang/Object;
.source "DynamicXCloseHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActiveFrame"
.end annotation


# instance fields
.field final progress:F

.field final screenH:I

.field final screenW:I

.field final targetCx:F

.field final targetCy:F

.field final targetH:F

.field final targetW:F

.field final updateInfo:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;FFFFFII)V
    .registers 9

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    .line 32
    iput p2, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetCx:F

    .line 33
    iput p3, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetCy:F

    .line 34
    iput p4, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetW:F

    .line 35
    iput p5, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->targetH:F

    .line 36
    iput p6, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->progress:F

    .line 37
    iput p7, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenW:I

    .line 38
    iput p8, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->screenH:I

    .line 39
    return-void
.end method
