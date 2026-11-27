.class final Ldev/colorcc/SideSlide$Piece;
.super Ljava/lang/Object;
.source "SideSlide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/SideSlide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Piece"
.end annotation


# instance fields
.field centerY:F

.field lead:F

.field topY:F

.field x:F


# direct methods
.method constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 38
    iput v0, p0, Ldev/colorcc/SideSlide$Piece;->x:F

    return-void
.end method
