.class public final Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemeClick;
.super Ljava/lang/Object;
.implements Landroidx/preference/Preference$OnPreferenceClickListener;

.field private final frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;

.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemeClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;
    return-void
.end method

.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 1
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemeClick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;
    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->showThemeDialog()V
    const/4 v0, 0x1
    return v0
.end method
