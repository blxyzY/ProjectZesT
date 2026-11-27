.class public final synthetic Ldev/colorcc/Panel$Editor$30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Disc;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Disc;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Editor$30;->f$0:Ldev/colorcc/Panel$Disc;

    iput-object p2, p0, Ldev/colorcc/Panel$Editor$30;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Editor$30;->f$0:Ldev/colorcc/Panel$Disc;

    iget-object p0, p0, Ldev/colorcc/Panel$Editor$30;->f$1:Landroid/widget/TextView;

    invoke-static {v0, p0, p1}, Ldev/colorcc/Panel$Editor;->lambda$addCell$42(Ldev/colorcc/Panel$Disc;Landroid/widget/TextView;Ljava/lang/Object;)V

    return-void
.end method
