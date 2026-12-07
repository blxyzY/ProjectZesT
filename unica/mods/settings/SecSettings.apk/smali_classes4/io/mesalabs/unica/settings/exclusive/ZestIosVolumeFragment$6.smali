.class Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;
.super Ljava/lang/Object;
.source "ZestIosVolumeFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->bindAppPicker(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$p:Landroidx/preference/Preference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V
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

    .line 250
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->val$p:Landroidx/preference/Preference;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 253
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->val$p:Landroidx/preference/Preference;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment$6;->val$key:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;->-$$Nest$mshowAppPickerDialog(Lio/mesalabs/unica/settings/exclusive/ZestIosVolumeFragment;Landroidx/preference/Preference;Ljava/lang/String;)V

    .line 254
    const/4 p1, 0x1

    return p1
.end method
