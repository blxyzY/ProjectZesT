.class public final Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;
.super Ljava/lang/Object;
.source "IoOneUiSettingsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field public final mContext:Landroid/content/Context;

.field public final mKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;->mKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget-object p0, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ToggleListener;->mKey:Ljava/lang/String;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p2, p0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return v0
.end method
