.class public Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "DeviceSpooferFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Active ✓ • "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment$ItemClick;

    invoke-direct {v1, p0, p1}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment$ItemClick;-><init>(Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method public final bindAll()V
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zest_device_spoof_profile"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const-string v0, "off"

    :cond_2
    const-string v1, "off"
    const-string v2, "Disable custom device spoofing"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "s26u"
    const-string v2, "SM-S948B (Galaxy S26 Ultra)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "s25u"
    const-string v2, "SM-S938B (Galaxy S25 Ultra)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "s24u"
    const-string v2, "SM-S928B (Galaxy S24 Ultra)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "fold7"
    const-string v2, "SM-F966B (Galaxy Z Fold 7)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pixel10"
    const-string v2, "Pixel 10 Pro XL (Google)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "rog9"
    const-string v2, "ASUS_AI2501 (ROG Phone 9 Pro)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "mi15u"
    const-string v2, "25010PN30G (Xiaomi 15 Ultra)"
    invoke-virtual {p0, v1, v2, v0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final selectProfile(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zest_device_spoof_profile"

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :try_start_0
    const-string v1, "persist.sys.zest.spoof_profile"

    invoke-static {v1, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindAll()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Device Spoofer set to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (restart target apps to apply)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public final getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "DeviceSpooferFragment"

    return-object p0
.end method

.method public final getMetricsCategory()I
    .locals 0

    const/16 p0, 0x2e8

    return p0
.end method

.method public final getPreferenceScreenResId()I
    .locals 1

    const-string p0, "xml"

    const-string v0, "zest_device_spoofer_settings"

    invoke-static {p0, v0}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/settings/SettingsPreferenceFragment;->setAnimationAllowed(Z)V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindAll()V

    return-void
.end method

.method public final onResume()V
    .locals 0

    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/DeviceSpooferFragment;->bindAll()V

    return-void
.end method
