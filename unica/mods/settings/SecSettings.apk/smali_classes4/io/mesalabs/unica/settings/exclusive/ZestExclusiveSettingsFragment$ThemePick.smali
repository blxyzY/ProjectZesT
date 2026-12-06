.class public final Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemePick;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;

.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemePick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemePick;->frag:Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :dismiss
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "zest_exclusive_theme"
    invoke-static {v1, v2, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyTheme()V
    :dismiss
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
