.class public final synthetic Ldev/colorcc/Panel$Sheet$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telephony/SubscriptionManager;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/SubscriptionManager;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/Panel$Sheet$12;->f$0:Landroid/telephony/SubscriptionManager;

    iput p2, p0, Ldev/colorcc/Panel$Sheet$12;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/colorcc/Panel$Sheet$12;->f$0:Landroid/telephony/SubscriptionManager;

    iget p0, p0, Ldev/colorcc/Panel$Sheet$12;->f$1:I

    invoke-static {v0, p0}, Ldev/colorcc/Panel$Sheet;->lambda$listSims$40(Landroid/telephony/SubscriptionManager;I)V

    return-void
.end method
