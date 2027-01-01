.class Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;
.super Ljava/lang/Object;
.source "ZestIosStatusBarFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->bindReset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 148
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 149
    const/4 v0, 0x0

    if-nez p1, :cond_a

    return v0

    .line 150
    :cond_a
    const-string v1, "zest_sb_offset_x"

    invoke-static {p1, v1, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 151
    const-string v1, "zest_sb_offset_y"

    invoke-static {p1, v1, v0}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 152
    const-string v0, "zest_sb_scale"

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$smwriteSystemInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 153
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;->-$$Nest$mrefreshSummaries(Lio/mesalabs/unica/settings/exclusive/ZestIosStatusBarFragment;)V

    .line 154
    const/4 p1, 0x1

    return p1
.end method
