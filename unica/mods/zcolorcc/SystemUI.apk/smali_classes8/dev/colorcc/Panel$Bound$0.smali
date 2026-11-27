.class public final synthetic Ldev/colorcc/Panel$Bound$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Ldev/colorcc/Panel$Bound;


# direct methods
.method public synthetic constructor <init>(Ldev/colorcc/Panel$Bound;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Bound$0;->f$0:Ldev/colorcc/Panel$Bound;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Ldev/colorcc/Panel$Bound$0;->f$0:Ldev/colorcc/Panel$Bound;

    invoke-virtual {p0, p1, p2, p3}, Ldev/colorcc/Panel$Bound;->lambda$new$2$dev-colorcc-Panel$Bound(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
