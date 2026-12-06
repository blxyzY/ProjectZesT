.class public Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestExclusiveSettingsFragment.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V
    return-void
.end method

.method public final getLogTag()Ljava/lang/String;
    .locals 1
    const-string v0, "ZestExclusiveSettingsFragment"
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
    const-string v1, "zest_exclusive_settings"
    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getThemeNames()[Ljava/lang/String;
    .locals 3
    const/4 v0, 0x6
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0x0
    const-string v2, "Ocean Cyan"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "iOS 26 Liquid Glass"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "ColorOS Emerald"
    aput-object v2, v0, v1
    const/4 v1, 0x3
    const-string v2, "Sunset Amber"
    aput-object v2, v0, v1
    const/4 v1, 0x4
    const-string v2, "Amethyst Purple"
    aput-object v2, v0, v1
    const/4 v1, 0x5
    const-string v2, "Monochrome OLED"
    aput-object v2, v0, v1
    return-object v0
.end method

.method public static getThemeColors(I)[I
    .locals 4
    # returns [startColor, endColor, accentColor]
    const/4 v0, 0x3
    new-array v0, v0, [I
    const/4 v1, 0x1
    if-ne p0, v1, :chk2
    # 1: iOS 26 Liquid Glass (deep sapphire -> ice blue, bright sky accent)
    const v2, -0xe5d4b4
    const v3, -0xcf9b60
    const v1, -0xc16601
    goto :fill
    :chk2
    const/4 v1, 0x2
    if-ne p0, v1, :chk3
    # 2: ColorOS Emerald (deep forest -> rich emerald, neon emerald accent)
    const v2, -0xf4d1da
    const v3, -0xee8a9c
    const v1, -0xef467f
    goto :fill
    :chk3
    const/4 v1, 0x3
    if-ne p0, v1, :chk4
    # 3: Sunset Amber (deep espresso -> warm orange, golden amber accent)
    const v2, -0xc4e2f2
    const v3, -0x6ab4f0
    const v1, -0xa61f5
    goto :fill
    :chk4
    const/4 v1, 0x4
    if-ne p0, v1, :chk5
    # 4: Amethyst Purple (deep plum -> vibrant violet, lilac purple accent)
    const v2, -0xd9ecb9
    const v3, -0x95c84a
    const v1, -0x57aa09
    goto :fill
    :chk5
    const/4 v1, 0x5
    if-ne p0, v1, :def0
    # 5: Monochrome OLED (pure black -> graphite, crisp white accent)
    const v2, -0xfafafb
    const v3, -0xd8d8d6
    const v1, -0x1b1b19
    goto :fill
    :def0
    # 0: Ocean Cyan (deep navy -> ocean teal, bright cyan accent)
    const v2, -0xf3d2b8
    const v3, -0xf09668
    const v1, -0xc74208
    :fill
    const/4 p0, 0x0
    aput v2, v0, p0
    const/4 p0, 0x1
    aput v3, v0, p0
    const/4 p0, 0x2
    aput v1, v0, p0
    return-object v0
.end method

.method public static applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V
    .locals 5
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :ctx_ok
    return-void
    :ctx_ok
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "zest_exclusive_theme"
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-ltz v1, :reset
    const/4 v2, 0x6
    if-lt v1, v2, :ok
    :reset
    const/4 v1, 0x0
    :ok
    invoke-static {v1}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->getThemeColors(I)[I
    move-result-object v2
    const/4 v3, 0x2
    aget v3, v2, v3
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v4
    if-eqz v4, :done
    invoke-static {v4, v3}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->tintGroup(Landroidx/preference/PreferenceGroup;I)V
    :done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public onResume()V
    .locals 2
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V
    const-string v0, "zest_exclusive_theme_pref"
    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v0
    if-eqz v0, :skip_click
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemeClick;
    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemeClick;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;)V
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V
    :skip_click
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyTheme()V
    return-void
.end method

.method public applyTheme()V
    .locals 10
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :ctx_ok
    return-void

    :ctx_ok
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "zest_exclusive_theme"
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-ltz v1, :reset_idx
    const/4 v2, 0x6
    if-lt v1, v2, :idx_ok
    :reset_idx
    const/4 v1, 0x0

    :idx_ok
    invoke-static {v1}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->getThemeColors(I)[I
    move-result-object v2
    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->getThemeNames()[Ljava/lang/String;
    move-result-object v3
    aget-object v3, v3, v1

    # Update theme preference summary
    const-string v4, "zest_exclusive_theme_pref"
    invoke-virtual {p0, v4}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v4
    if-eqz v4, :no_tpref
    invoke-virtual {v4, v3}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :no_tpref
    # Style Hero Banner card via LayoutPreference.mRootView
    const-string v4, "zest_exclusive_logo"
    invoke-virtual {p0, v4}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    move-result-object v4
    instance-of v5, v4, Lcom/android/settingslib/widget/LayoutPreference;
    if-eqz v5, :tint_icons
    check-cast v4, Lcom/android/settingslib/widget/LayoutPreference;
    iget-object v9, v4, Lcom/android/settingslib/widget/LayoutPreference;->mRootView:Landroid/view/View;
    if-eqz v9, :tint_icons

    const-string v5, "id"
    const-string v6, "zest_hero_card"
    invoke-static {v5, v6}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    if-lez v6, :hero_badge
    invoke-virtual {v9, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :hero_badge

    const/4 v7, 0x2
    new-array v7, v7, [I
    const/4 v8, 0x0
    aget v1, v2, v8
    aput v1, v7, v8
    const/4 v8, 0x1
    aget v1, v2, v8
    aput v1, v7, v8
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;
    invoke-direct {v1, v8, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v7
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v7
    iget v7, v7, Landroid/util/DisplayMetrics;->density:F
    const/high16 v8, 0x41c00000    # 24.0f
    mul-float/2addr v8, v7
    invoke-virtual {v1, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v8, 0x3fc00000    # 1.5f
    mul-float/2addr v8, v7
    float-to-int v8, v8
    const/4 v7, 0x2
    aget v7, v2, v7
    invoke-virtual {v1, v8, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v6, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :hero_badge
    const-string v6, "zest_hero_theme_badge"
    invoke-static {v5, v6}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    if-lez v6, :invalidate_hero
    invoke-virtual {v9, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v6
    instance-of v7, v6, Landroid/widget/TextView;
    if-eqz v7, :invalidate_hero
    check-cast v6, Landroid/widget/TextView;
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v7, 0x33ffffff
    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v7, 0x42200000    # 40.0f
    invoke-virtual {v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v7, 0x2
    aget v7, v2, v7
    const/4 v8, 0x3
    invoke-virtual {v1, v8, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :invalidate_hero
    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    :tint_icons
    # Tint all preference icons recursively with theme accent
    const/4 v4, 0x2
    aget v4, v2, v4
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;
    move-result-object v5
    if-eqz v5, :done
    invoke-static {v5, v4}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->tintGroup(Landroidx/preference/PreferenceGroup;I)V
    :done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static tintGroup(Landroidx/preference/PreferenceGroup;I)V
    .locals 0
    # Self-contained full-color One UI squircle icons preserve their native colors and crisp white glyphs
    return-void
.end method

.method public showThemeDialog()V
    .locals 5
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :ok
    return-void
    :ok
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "zest_exclusive_theme"
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1

    new-instance v2, Landroid/app/AlertDialog$Builder;
    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v3, "string"
    const-string v4, "zest_theme_title"
    invoke-static {v3, v4}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-lez v3, :fb_title
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;
    goto :set_items
    :fb_title
    const-string v3, "ZesT Exclusive Theme"
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    :set_items
    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->getThemeNames()[Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemePick;
    invoke-direct {v4, p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment$ThemePick;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;)V
    invoke-virtual {v2, v3, v1, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const/high16 v1, 0x1040000
    const/4 v3, 0x0
    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
