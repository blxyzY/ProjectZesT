.class public Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# static fields
.field private static final BOOL_DEFAULTS:[Z

.field private static final BOOL_KEYS:[Ljava/lang/String;

.field private static final SECURE_KEY:Ljava/lang/String; = "unica_dynamicx_prefs"


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0x10

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "show_as_notch"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "hide_in_landscape"

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "keep_position_in_landscape"

    aput-object v5, v1, v4

    const/4 v5, 0x3

    const-string v6, "hide_when_idle"

    aput-object v6, v1, v5

    const/4 v6, 0x4

    const-string v7, "bubble_ios_behavior"

    aput-object v7, v1, v6

    const/4 v7, 0x5

    const-string v8, "smart_ios_behavior"

    aput-object v8, v1, v7

    const/4 v8, 0x6

    const-string v9, "iphone_18_behavior"

    aput-object v9, v1, v8

    const/4 v9, 0x7

    const-string v10, "triple_island_enabled"

    aput-object v10, v1, v9

    const/16 v10, 0x8

    const-string v11, "bubble_direct_expand"

    aput-object v11, v1, v10

    const/16 v11, 0x9

    const-string v12, "open_app_in_compact"

    aput-object v12, v1, v11

    const/16 v12, 0xa

    const-string v13, "suppress_when_app_open"

    aput-object v13, v1, v12

    const/16 v13, 0xb

    const-string v14, "hide_during_system_panels"

    aput-object v14, v1, v13

    const/16 v14, 0xc

    const-string v15, "media_gradient_enabled"

    aput-object v15, v1, v14

    const/16 v15, 0xd

    const-string v14, "media_glow_enabled"

    aput-object v14, v1, v15

    const/16 v14, 0xe

    const-string v15, "media_auto_close_enabled"

    aput-object v15, v1, v14

    const/16 v14, 0xf

    const-string v15, "plugin_lock_screen_enabled"

    aput-object v15, v1, v14

    sput-object v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->BOOL_KEYS:[Ljava/lang/String;

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->BOOL_DEFAULTS:[Z

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private loadJson()Lorg/json/JSONObject;
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamicx_prefs"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private bindPreferences()V
    .locals 8

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "unica_dynamic_island"

    invoke-virtual {p0, v1}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    instance-of v3, v2, Landroidx/preference/TwoStatePreference;

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move-object v0, v2

    check-cast v0, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v0, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    invoke-virtual {v2, p0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    :cond_2
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->loadJson()Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->BOOL_KEYS:[Ljava/lang/String;

    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->BOOL_DEFAULTS:[Z

    array-length v3, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v5, v1, v4

    invoke-virtual {p0, v5}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    instance-of v7, v6, Landroidx/preference/TwoStatePreference;

    if-eqz v7, :cond_3

    check-cast v6, Landroidx/preference/TwoStatePreference;

    aget-boolean v7, v2, v4

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {v6, v7}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    invoke-virtual {v6, p0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method


# virtual methods
.method public final getLogTag()Ljava/lang/String;
    .locals 1

    const-string v0, "ZestDynamicIslandFragment"

    return-object v0
.end method

.method public final getMetricsCategory()I
    .locals 1

    const/16 v0, 0x2e8

    return v0
.end method

.method public final getPreferenceScreenResId()I
    .locals 2

    const-string v0, "xml"

    const-string v1, "zest_dynamic_island_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    instance-of v2, p2, Ljava/lang/Boolean;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string v2, "unica_dynamic_island"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v2, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return v1

    :cond_1
    :try_start_0
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->loadJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "unica_dynamicx_prefs"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    return v1

    :cond_2
    :goto_1
    return v1
.end method

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindPreferences()V

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    return-void
.end method
