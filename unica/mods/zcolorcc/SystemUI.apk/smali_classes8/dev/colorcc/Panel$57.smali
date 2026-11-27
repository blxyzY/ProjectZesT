.class public final synthetic Ldev/colorcc/Panel$57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel;

.field public final synthetic f$1:Z

.field public final synthetic f$10:Landroid/graphics/ColorFilter;

.field public final synthetic f$2:Z

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/lang/ClassLoader;

.field public final synthetic f$6:I

.field public final synthetic f$7:I

.field public final synthetic f$8:Landroid/graphics/ColorFilter;

.field public final synthetic f$9:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel;ZZIILjava/lang/ClassLoader;IILandroid/graphics/ColorFilter;Landroid/content/Context;Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$57;->f$0:Ldev/colorcc/Panel;

    iput-boolean p2, p0, Ldev/colorcc/Panel$57;->f$1:Z

    iput-boolean p3, p0, Ldev/colorcc/Panel$57;->f$2:Z

    iput p4, p0, Ldev/colorcc/Panel$57;->f$3:I

    iput p5, p0, Ldev/colorcc/Panel$57;->f$4:I

    iput-object p6, p0, Ldev/colorcc/Panel$57;->f$5:Ljava/lang/ClassLoader;

    iput p7, p0, Ldev/colorcc/Panel$57;->f$6:I

    iput p8, p0, Ldev/colorcc/Panel$57;->f$7:I

    iput-object p9, p0, Ldev/colorcc/Panel$57;->f$8:Landroid/graphics/ColorFilter;

    iput-object p10, p0, Ldev/colorcc/Panel$57;->f$9:Landroid/content/Context;

    iput-object p11, p0, Ldev/colorcc/Panel$57;->f$10:Landroid/graphics/ColorFilter;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$57;->f$0:Ldev/colorcc/Panel;

    iget-boolean v1, p0, Ldev/colorcc/Panel$57;->f$1:Z

    iget-boolean v2, p0, Ldev/colorcc/Panel$57;->f$2:Z

    iget v3, p0, Ldev/colorcc/Panel$57;->f$3:I

    iget v4, p0, Ldev/colorcc/Panel$57;->f$4:I

    iget-object v5, p0, Ldev/colorcc/Panel$57;->f$5:Ljava/lang/ClassLoader;

    iget v6, p0, Ldev/colorcc/Panel$57;->f$6:I

    iget v7, p0, Ldev/colorcc/Panel$57;->f$7:I

    iget-object v8, p0, Ldev/colorcc/Panel$57;->f$8:Landroid/graphics/ColorFilter;

    iget-object v9, p0, Ldev/colorcc/Panel$57;->f$9:Landroid/content/Context;

    iget-object v10, p0, Ldev/colorcc/Panel$57;->f$10:Landroid/graphics/ColorFilter;

    invoke-virtual/range {v0 .. v10}, Ldev/colorcc/Panel;->lambda$captureBackdrop$58$dev-colorcc-Panel(ZZIILjava/lang/ClassLoader;IILandroid/graphics/ColorFilter;Landroid/content/Context;Landroid/graphics/ColorFilter;)V

    return-void
.end method
