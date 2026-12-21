.class Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;
.super Ljava/lang/Object;
.source "ZestPerformanceFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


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

.field final synthetic val$coolPref:Landroidx/preference/TwoStatePreference;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Landroidx/preference/TwoStatePreference;)V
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

    .line 129
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->val$coolPref:Landroidx/preference/TwoStatePreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 132
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 133
    const-string p2, "0"

    if-eqz p1, :cond_21

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->val$coolPref:Landroidx/preference/TwoStatePreference;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->val$coolPref:Landroidx/preference/TwoStatePreference;

    invoke-virtual {v0}, Landroidx/preference/TwoStatePreference;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 134
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->val$coolPref:Landroidx/preference/TwoStatePreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 135
    const-string v0, "persist.sys.zest.cooling_mode"

    invoke-static {v0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$smsetProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    :cond_21
    if-eqz p1, :cond_25

    const-string p2, "1"

    :cond_25
    const-string v0, "persist.sys.zest.disable_thermal"

    invoke-static {v0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$smsetProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$5;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    if-eqz p1, :cond_31

    const-string p1, "Thermal throttling disabled (monitor temps!)"

    goto :goto_33

    :cond_31
    const-string p1, "Thermal throttling restored"

    :goto_33
    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$mtoast(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Ljava/lang/String;)V

    .line 139
    const/4 p1, 0x1

    return p1
.end method
