.class public final synthetic Ldev/colorcc/Slider$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/colorcc/Motion$Listener;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Slider;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Slider;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Slider$1;->f$0:Ldev/colorcc/Slider;

    return-void
.end method


# virtual methods
.method public final onValue(FF)V
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Slider$1;->f$0:Ldev/colorcc/Slider;

    invoke-virtual {p0, p1, p2}, Ldev/colorcc/Slider;->lambda$new$0$dev-colorcc-Slider(FF)V

    return-void
.end method
