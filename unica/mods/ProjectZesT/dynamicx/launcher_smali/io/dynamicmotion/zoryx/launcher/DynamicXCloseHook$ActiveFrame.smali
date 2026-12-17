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
.field final scale:F

.field final tx:F

.field final ty:F

.field final updateInfo:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;FFF)V
    .registers 5

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->updateInfo:Ljava/lang/Object;

    .line 67
    iput p2, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->scale:F

    .line 68
    iput p3, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->tx:F

    .line 69
    iput p4, p0, Lio/dynamicmotion/zoryx/launcher/DynamicXCloseHook$ActiveFrame;->ty:F

    .line 70
    return-void
.end method
