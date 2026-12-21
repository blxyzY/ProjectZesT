.class public final Lcom/owegv/glass/internal/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/owegv/glass/internal/b;

.field public final b:J


# direct methods
.method public constructor <init>(Lcom/owegv/glass/internal/b;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/owegv/glass/internal/a;->a:Lcom/owegv/glass/internal/b;

    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/owegv/glass/internal/b;->d:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/owegv/glass/internal/a;->b:J

    return-void
.end method
