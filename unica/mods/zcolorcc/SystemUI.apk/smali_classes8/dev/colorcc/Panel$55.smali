.class public final synthetic Ldev/colorcc/Panel$55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:Landroid/graphics/Bitmap;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;Landroid/graphics/Bitmap;JJLandroid/graphics/Bitmap;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$55;->f$0:Ldev/colorcc/Panel;

    iput-object p2, p0, Ldev/colorcc/Panel$55;->f$1:Landroid/graphics/Bitmap;

    iput-wide p3, p0, Ldev/colorcc/Panel$55;->f$2:J

    iput-wide p5, p0, Ldev/colorcc/Panel$55;->f$3:J

    iput-object p7, p0, Ldev/colorcc/Panel$55;->f$4:Landroid/graphics/Bitmap;

    iput p8, p0, Ldev/colorcc/Panel$55;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$55;->f$0:Ldev/colorcc/Panel;

    iget-object v1, p0, Ldev/colorcc/Panel$55;->f$1:Landroid/graphics/Bitmap;

    iget-wide v2, p0, Ldev/colorcc/Panel$55;->f$2:J

    iget-wide v4, p0, Ldev/colorcc/Panel$55;->f$3:J

    iget-object v6, p0, Ldev/colorcc/Panel$55;->f$4:Landroid/graphics/Bitmap;

    iget v7, p0, Ldev/colorcc/Panel$55;->f$5:I

    invoke-virtual/range {v0 .. v7}, Ldev/colorcc/Panel;->lambda$captureBackdrop$56$dev-colorcc-Panel(Landroid/graphics/Bitmap;JJLandroid/graphics/Bitmap;I)V

    return-void
.end method
