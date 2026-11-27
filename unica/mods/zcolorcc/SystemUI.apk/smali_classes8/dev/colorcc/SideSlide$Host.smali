.class interface abstract Ldev/colorcc/SideSlide$Host;
.super Ljava/lang/Object;
.source "SideSlide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/SideSlide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract apply()V
.end method

.method public abstract drawn()Z
.end method

.method public abstract locked()Z
.end method

.method public abstract onAway()V
.end method

.method public abstract onSlideIn()V
.end method

.method public abstract pieces()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/colorcc/SideSlide$Piece;",
            ">;"
        }
    .end annotation
.end method

.method public abstract rootHeight()I
.end method

.method public abstract shown()Z
.end method

.method public abstract visible()Z
.end method
