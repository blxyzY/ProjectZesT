.class Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;
.super Ljava/lang/Object;
.source "ZestIosVolumeFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindPrefToggle(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 4

    .line 148
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 149
    if-eqz p1, :cond_24

    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_24

    .line 150
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;->val$key:Ljava/lang/String;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 151
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)V

    .line 153
    :cond_24
    const/4 p1, 0x1

    return p1
.end method
