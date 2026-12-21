.class Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$2;
.super Ljava/lang/Object;
.source "ZestPerformanceFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 2

    .line 87
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$mcleanRamNow(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V

    .line 88
    const/4 p1, 0x1

    return p1
.end method
