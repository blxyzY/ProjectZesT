.class public final Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ResetListener;
.super Ljava/lang/Object;
.source "IoOneUiSettingsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ResetListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment$ResetListener;->mFragment:Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;->restoreDefaults()V

    const/4 v0, 0x1

    return v0
.end method
