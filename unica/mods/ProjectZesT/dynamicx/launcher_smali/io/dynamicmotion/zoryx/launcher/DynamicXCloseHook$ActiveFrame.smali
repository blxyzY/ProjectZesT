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
.field final scaleX:F

.field final scaleY:F

.field final tx:F

.field final ty:F

.field final updateInfo:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;FFFF)V
    .registers 6

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    .line 78
    iput p2, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scaleX:F

    .line 79
    iput p3, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scaleY:F

    .line 80
    iput p4, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->tx:F

    .line 81
    iput p5, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->ty:F

    .line 82
    return-void
.end method
