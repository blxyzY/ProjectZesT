.class public Lio/mesalabs/unica/settings/exclusive/IoOneUiGenieFragment;
.super Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;
.source "IoOneUiGenieFragment.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/IoOneUiSettingsFragment;-><init>()V
    return-void
.end method

.method public getPreferenceScreenResId()I
    .locals 2
    const-string v0, "xml"
    const-string v1, "unica_ioneui_genie"
    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method
