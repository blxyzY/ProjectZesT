.class Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;
.super Ljava/lang/Object;
.source "ZestIosVolumeFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindHeightSlider(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$sb:Landroidx/preference/SeekBarPreference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 231
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->val$sb:Landroidx/preference/SeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    .line 234
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 235
    if-eqz p1, :cond_40

    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_40

    .line 236
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 237
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->val$key:Ljava/lang/String;

    int-to-float v1, p2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 238
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->val$sb:Landroidx/preference/SeekBarPreference;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "%"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 239
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;)V

    .line 241
    :cond_40
    const/4 p1, 0x1

    return p1
.end method
