.class public Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestThemeEditorFragment.java"


# static fields
.field private static final PRESET_NAMES:[Ljava/lang/String;

.field private static final SWATCH_COLORS:[I

.field private static final SWATCH_NAMES:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mbindAll(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableCustomAndRefresh(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->enableCustomAndRefresh(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowHexInputDialog(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->showHexInputDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetPRESET_NAMES()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->PRESET_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSWATCH_COLORS()[I
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->SWATCH_COLORS:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSWATCH_NAMES()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->SWATCH_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smtoHex(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->toHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 10

    .line 20
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "Ocean Cyan"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "iOS 26 Liquid Glass"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "ColorOS Emerald"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "Sunset Amber"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "Amethyst Purple"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "Monochrome OLED"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    sput-object v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->PRESET_NAMES:[Ljava/lang/String;

    .line 25
    const/16 v1, 0xc

    new-array v2, v1, [Ljava/lang/String;

    const-string v9, "Custom Hex (#RRGGBB)..."

    aput-object v9, v2, v3

    const-string v3, "Sky Cyan (#38BDF8)"

    aput-object v3, v2, v4

    const-string v3, "iOS Blue (#0A84FF)"

    aput-object v3, v2, v5

    const-string v3, "Emerald (#10B981)"

    aput-object v3, v2, v6

    const-string v3, "Sunset Gold (#F59E0B)"

    aput-object v3, v2, v7

    const-string v3, "Amethyst (#A855F7)"

    aput-object v3, v2, v8

    const-string v3, "Rose Pink (#F43F5E)"

    aput-object v3, v2, v0

    const/4 v0, 0x7

    const-string v3, "Crimson Red (#EF4444)"

    aput-object v3, v2, v0

    const/16 v0, 0x8

    const-string v3, "Deep Navy (#071E36)"

    aput-object v3, v2, v0

    const/16 v0, 0x9

    const-string v3, "Midnight Indigo (#0F172A)"

    aput-object v3, v2, v0

    const/16 v0, 0xa

    const-string v3, "Deep Forest (#05241A)"

    aput-object v3, v2, v0

    const/16 v0, 0xb

    const-string v3, "Pure OLED Black (#000000)"

    aput-object v3, v2, v0

    sput-object v2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->SWATCH_NAMES:[Ljava/lang/String;

    .line 40
    new-array v0, v1, [I

    fill-array-data v0, :array_6a

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->SWATCH_COLORS:[I

    return-void

    :array_6a
    .array-data 4
        0x0
        -0xc74208
        -0xf57b01
        -0xef467f
        -0xa61f5
        -0x57aa09
        -0xbc0a2
        -0x10bbbc
        -0xf8e1ca
        -0xf0e8d6
        -0xfadbe6
        -0x1000000
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 12

    .line 94
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 95
    if-nez v6, :cond_7

    return-void

    .line 96
    :cond_7
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 99
    const-string v0, "theme_preset"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 100
    if-eqz v0, :cond_26

    .line 101
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getThemeIndex(Landroid/content/Context;)I

    move-result v1

    .line 102
    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 103
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;

    invoke-direct {v1, p0, v6, v7}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Landroid/content/ContentResolver;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 127
    :cond_26
    const-string v0, "zest_theme_custom_enabled"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 128
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-eqz v1, :cond_42

    .line 129
    move-object v1, v0

    check-cast v1, Landroidx/preference/TwoStatePreference;

    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->isCustomEnabled(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 130
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;

    invoke-direct {v1, p0, v7}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 142
    :cond_42
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomAccent(Landroid/content/Context;)I

    move-result v8

    .line 143
    const-string v3, "Accent Color"

    const-string v4, "zest_theme_accent"

    const-string v2, "zest_theme_accent_hex"

    move-object v0, p0

    move-object v1, v6

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindColorPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 144
    const-string v0, "zest_theme_accent_r"

    invoke-static {v8}, Landroid/graphics/Color;->red(I)I

    move-result v1

    const/4 v9, 0x0

    invoke-direct {p0, v6, v0, v9, v1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindRgbSeek(Landroid/content/Context;Ljava/lang/String;II)V

    .line 145
    const-string v0, "zest_theme_accent_g"

    invoke-static {v8}, Landroid/graphics/Color;->green(I)I

    move-result v1

    const/4 v10, 0x1

    invoke-direct {p0, v6, v0, v10, v1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindRgbSeek(Landroid/content/Context;Ljava/lang/String;II)V

    .line 146
    const/4 v0, 0x2

    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    const-string v2, "zest_theme_accent_b"

    invoke-direct {p0, v6, v2, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindRgbSeek(Landroid/content/Context;Ljava/lang/String;II)V

    .line 149
    nop

    .line 150
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgTop(Landroid/content/Context;)I

    move-result v5

    .line 149
    const-string v2, "zest_theme_bg_top"

    const-string v3, "Background Top Color"

    const-string v4, "zest_theme_bg_top"

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindColorPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 151
    nop

    .line 152
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgBottom(Landroid/content/Context;)I

    move-result v5

    .line 151
    const-string v2, "zest_theme_bg_bottom"

    const-string v3, "Background Bottom Color"

    const-string v4, "zest_theme_bg_bottom"

    invoke-direct/range {v0 .. v5}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindColorPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 155
    const-string v0, "zest_theme_glow_alpha"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 156
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-eqz v1, :cond_c7

    .line 157
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 158
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomGlowPercent(Landroid/content/Context;)I

    move-result v1

    .line 159
    invoke-virtual {v0, v9}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 160
    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 161
    invoke-virtual {v0, v1, v10}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 163
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;

    invoke-direct {v1, p0, v7, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;Landroidx/preference/SeekBarPreference;)V

    invoke-virtual {v0, v1}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 177
    :cond_c7
    const-string v0, "zest_theme_badge_text"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 178
    if-eqz v0, :cond_de

    .line 179
    invoke-static {v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBadgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 181
    new-instance v2, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;

    invoke-direct {v2, p0, v6, v1, v7}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentResolver;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 207
    :cond_de
    const-string v0, "zest_theme_reset"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 208
    if-eqz v0, :cond_ee

    .line 209
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;

    invoke-direct {v1, p0, v7, v6}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/ContentResolver;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 226
    :cond_ee
    return-void
.end method

.method private bindColorPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 13

    .line 262
    invoke-virtual {p0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    .line 263
    if-nez p2, :cond_7

    return-void

    .line 264
    :cond_7
    invoke-static {p5}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->toHex(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 265
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$7;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 286
    return-void
.end method

.method private bindRgbSeek(Landroid/content/Context;Ljava/lang/String;II)V
    .registers 6

    .line 229
    invoke-virtual {p0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    .line 230
    instance-of v0, p2, Landroidx/preference/SeekBarPreference;

    if-nez v0, :cond_9

    return-void

    .line 231
    :cond_9
    check-cast p2, Landroidx/preference/SeekBarPreference;

    .line 232
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 233
    const/16 v0, 0xff

    invoke-virtual {p2, v0}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 234
    const/4 v0, 0x1

    invoke-virtual {p2, p4, v0}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 235
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 236
    new-instance p4, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;

    invoke-direct {p4, p0, p1, p3, p2}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/content/Context;ILandroidx/preference/SeekBarPreference;)V

    invoke-virtual {p2, p4}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 259
    return-void
.end method

.method private enableCustomAndRefresh(Landroid/content/Context;)V
    .registers 4

    .line 88
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "zest_theme_custom_enabled"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 89
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindAll()V

    .line 90
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 91
    return-void
.end method

.method private showHexInputDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 289
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 290
    const/16 v1, 0x1001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 291
    invoke-static {p4}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->toHex(I)Ljava/lang/String;

    move-result-object p4

    .line 292
    invoke-virtual {v0, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 293
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    invoke-virtual {v0, p4}, Landroid/widget/EditText;->setSelection(I)V

    .line 294
    new-instance p4, Landroid/app/AlertDialog$Builder;

    invoke-direct {p4, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " (#RRGGBB)"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 295
    invoke-virtual {p4, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 296
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;

    invoke-direct {p4, p0, v0, p1, p3}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment$8;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    const p1, 0x104000a

    invoke-virtual {p2, p1, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 311
    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 313
    return-void
.end method

.method private static toHex(I)Ljava/lang/String;
    .registers 2

    .line 84
    const v0, 0xffffff

    and-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%06X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, "ZestThemeEditor"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 62
    const/16 v0, 0x2e8

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 3

    .line 67
    const-string v0, "xml"

    const-string v1, "zest_theme_editor_settings"

    invoke-static {v0, v1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 72
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 73
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindAll()V

    .line 74
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 78
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 79
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestThemeEditorFragment;->bindAll()V

    .line 80
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 81
    return-void
.end method
