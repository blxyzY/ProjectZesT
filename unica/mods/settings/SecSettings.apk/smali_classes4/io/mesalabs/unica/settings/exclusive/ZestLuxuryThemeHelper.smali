.class public final Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;
.super Ljava/lang/Object;
.source "ZestLuxuryThemeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;,
        Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;
    }
.end annotation


# static fields
.field private static final DARK_PALETTES:[[I

.field private static final LIGHT_PALETTES:[[I

.field public static final THEME_COUNT:I = 0x6


# direct methods
.method static bridge synthetic -$$Nest$smwithAlpha(II)I
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 11

    .line 30
    const/16 v0, 0x9

    new-array v1, v0, [I

    fill-array-data v1, :array_9e

    new-array v2, v0, [I

    fill-array-data v2, :array_b4

    new-array v3, v0, [I

    fill-array-data v3, :array_ca

    new-array v4, v0, [I

    fill-array-data v4, :array_e0

    new-array v5, v0, [I

    fill-array-data v5, :array_f6

    new-array v6, v0, [I

    fill-array-data v6, :array_10c

    filled-new-array/range {v1 .. v6}, [[I

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->DARK_PALETTES:[[I

    .line 39
    const v0, 0x4038bdf8

    const v1, 0x2e0ea5e9

    const v2, -0x190b02

    const v3, -0xf0601

    const v4, -0x170c04

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v5

    const v0, 0x4260a5fa

    const v1, 0x30818cf8

    const v2, -0x171002

    const v3, -0xd0a01

    const v4, -0x140f03

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v6

    const v0, 0x3e34d399

    const v1, 0x2c10b981

    const v2, -0x1b0811

    const v3, -0xf040a

    const v4, -0x180a12

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v7

    const v0, 0x42f59e0b

    const v1, 0x2eea580c

    const v2, -0x10c1e

    const/16 v3, -0x712

    const v4, -0x20f24

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v8

    const v0, 0x42a855f7    # 84.1679f

    const v1, 0x2e7e22ce

    const v2, -0xc1501

    const v3, -0x70c01

    const v4, -0xf1902

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v9

    const v0, 0x289ca3af

    const v1, 0x206b7280

    const v2, -0x131310

    const v3, -0xa0a09

    const v4, -0x151511

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v10

    filled-new-array/range {v5 .. v10}, [[I

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->LIGHT_PALETTES:[[I

    return-void

    :array_9e
    .array-data 4
        -0xf8e1ca
        -0xf3b592
        -0xf76e4e
        -0xc74208
        -0xfcf4ea
        -0xf8e4d0
        -0xfdf8f0
        0x4438bdf8
        0x330ea5e9
    .end array-data

    :array_b4
    .array-data 4
        -0xebd8b2
        -0xdbb376
        -0xb07010
        -0x822c04
        -0xf8f4e6
        -0xefdfbe
        -0xfaf7ee
        0x4460a5fa
        0x38818cf8
    .end array-data

    :array_ca
    .array-data 4
        -0xfadbe6
        -0xf5abc5
        -0xef467f
        -0xcb2c67
        -0xfdeff5
        -0xf9d9e5
        -0xfdf6fa
        0x4434d399
        0x33059669
    .end array-data

    :array_e0
    .array-data 4
        -0xcce7f9
        -0x73bcf2
        -0xa61f5
        -0x440dc
        -0xebf6fd
        -0xd7ecfa
        -0xf4fafe
        0x44f59e0b
        0x33ea580c
    .end array-data

    :array_f6
    .array-data 4
        -0xe0f3c5
        -0xa7e379
        -0x57aa09
        -0x274b02
        -0xf2fae8
        -0xe0f3c8
        -0xf7fcf0
        0x48c084fc    # 394279.88f
        0x387e22ce
    .end array-data

    :array_10c
    .array-data 4
        -0xe9e9e5
        -0xd5d5cd
        -0xbcbcb0
        -0x1b1b19
        -0x1000000
        -0xeeeeea
        -0x1000000
        0x30ffffff
        0x22a1a1aa
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V
    .registers 15

    .line 135
    if-nez p0, :cond_3

    return-void

    .line 137
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 138
    if-nez v0, :cond_a

    return-void

    .line 139
    :cond_a
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    .line 142
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->isCustomEnabled(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6d

    .line 143
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomAccent(Landroid/content/Context;)I

    move-result v2

    .line 144
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgTop(Landroid/content/Context;)I

    move-result v4

    .line 145
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgBottom(Landroid/content/Context;)I

    move-result v5

    .line 146
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomGlowPercent(Landroid/content/Context;)I

    move-result v0

    .line 147
    if-eqz v1, :cond_32

    .line 148
    nop

    .line 149
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v4, v5, v1}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v1

    .line 150
    move v6, v5

    move v5, v1

    move v1, v4

    goto :goto_4e

    .line 152
    :cond_32
    const v1, -0x90704

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v1, v2, v5}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v1

    .line 153
    const/4 v5, -0x1

    const v6, 0x3da3d70a    # 0.08f

    invoke-static {v5, v2, v6}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v5

    .line 154
    const v6, -0xd0a06

    const v7, 0x3df5c28f    # 0.12f

    invoke-static {v6, v4, v7}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v6

    .line 156
    :goto_4e
    int-to-float v0, v0

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v0, v7

    const/high16 v7, 0x42dc0000    # 110.0f

    mul-float/2addr v7, v0

    float-to-int v7, v7

    .line 157
    const/high16 v8, 0x42a00000    # 80.0f

    mul-float/2addr v0, v8

    float-to-int v0, v0

    .line 158
    invoke-static {v2, v7}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->withAlpha(II)I

    move-result v7

    .line 159
    const v8, 0x3eb33333    # 0.35f

    invoke-static {v2, v4, v8}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v2

    invoke-static {v2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->withAlpha(II)I

    move-result v0

    .line 160
    move v13, v0

    move v10, v5

    move v12, v7

    goto :goto_9f

    .line 161
    :cond_6d
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getThemeIndex(Landroid/content/Context;)I

    move-result v0

    .line 162
    const/4 v2, 0x4

    if-eqz v1, :cond_8b

    .line 163
    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->DARK_PALETTES:[[I

    aget-object v0, v1, v0

    .line 164
    aget v1, v0, v2

    .line 165
    const/4 v2, 0x5

    aget v5, v0, v2

    .line 166
    const/4 v2, 0x6

    aget v6, v0, v2

    .line 167
    const/4 v2, 0x7

    aget v7, v0, v2

    .line 168
    const/16 v2, 0x8

    aget v0, v0, v2

    .line 169
    move v13, v0

    move v10, v5

    move v12, v7

    goto :goto_9f

    .line 170
    :cond_8b
    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->LIGHT_PALETTES:[[I

    aget-object v0, v1, v0

    .line 171
    aget v1, v0, v3

    .line 172
    const/4 v4, 0x1

    aget v5, v0, v4

    .line 173
    const/4 v4, 0x2

    aget v6, v0, v4

    .line 174
    const/4 v4, 0x3

    aget v7, v0, v4

    .line 175
    aget v0, v0, v2

    move v13, v0

    move v10, v5

    move v12, v7

    .line 179
    :goto_9f
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;

    move-object v8, v0

    move v9, v1

    move v11, v6

    invoke-direct/range {v8 .. v13}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;-><init>(IIIII)V

    .line 180
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 181
    if-eqz v2, :cond_c9

    .line 182
    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 183
    if-eqz v2, :cond_c9

    .line 184
    invoke-virtual {v2, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    invoke-virtual {v2, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 186
    invoke-virtual {v2, v6}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 187
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 188
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_c9

    .line 189
    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, v3}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V

    .line 193
    :cond_c9
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getView()Landroid/view/View;

    move-result-object p0

    .line 194
    if-eqz p0, :cond_d2

    .line 195
    invoke-virtual {p0, v3}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_d2
    .catchall {:try_start_3 .. :try_end_d2} :catchall_d3

    .line 198
    :cond_d2
    goto :goto_d4

    .line 197
    :catchall_d3
    move-exception p0

    .line 199
    :goto_d4
    return-void
.end method

.method private static blend(IIF)I
    .registers 7

    .line 121
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 122
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 123
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 124
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    .line 125
    invoke-static {v1, v2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V
    .registers 8

    .line 202
    if-eqz p0, :cond_4f

    const/4 v0, 0x7

    if-le p1, v0, :cond_6

    goto :goto_4f

    .line 203
    :cond_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 204
    const/4 v1, 0x0

    move v2, v1

    :goto_c
    if-ge v2, v0, :cond_4e

    .line 205
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 206
    if-nez v3, :cond_15

    goto :goto_4b

    .line 207
    :cond_15
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 208
    const-string v5, "AppBarLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3d

    const-string v5, "CollapsingToolbarLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3d

    .line 209
    const-string v5, "CoordinatorLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3d

    const-string v5, "Toolbar"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_40

    .line 210
    :cond_3d
    invoke-virtual {v3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 212
    :cond_40
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4b

    .line 213
    check-cast v3, Landroid/view/ViewGroup;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V

    .line 204
    :cond_4b
    :goto_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 216
    :cond_4e
    return-void

    .line 202
    :cond_4f
    :goto_4f
    return-void
.end method

.method public static getCustomAccent(Landroid/content/Context;)I
    .registers 3

    .line 78
    const v0, -0xc74208

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_theme_accent"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_11

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    .line 79
    :catchall_11
    move-exception p0

    .line 80
    return v0
.end method

.method public static getCustomBadgeText(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 113
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "zest_theme_badge_text"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 114
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    return-object p0

    .line 116
    :cond_1b
    goto :goto_1d

    .line 115
    :catchall_1c
    move-exception p0

    .line 117
    :goto_1d
    const-string p0, "Custom Theme"

    return-object p0
.end method

.method public static getCustomBgBottom(Landroid/content/Context;)I
    .registers 3

    .line 94
    const v0, -0xfcf4ea

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_theme_bg_bottom"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_11

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    .line 95
    :catchall_11
    move-exception p0

    .line 96
    return v0
.end method

.method public static getCustomBgTop(Landroid/content/Context;)I
    .registers 3

    .line 86
    const v0, -0xf8e1ca

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_theme_bg_top"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_11

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    .line 87
    :catchall_11
    move-exception p0

    .line 88
    return v0
.end method

.method public static getCustomGlowPercent(Landroid/content/Context;)I
    .registers 3

    .line 102
    const/16 v0, 0x46

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_theme_glow_alpha"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_15

    .line 103
    if-gez p0, :cond_f

    const/4 p0, 0x0

    .line 104
    :cond_f
    const/16 v0, 0x64

    if-le p0, v0, :cond_14

    move p0, v0

    .line 105
    :cond_14
    return p0

    .line 106
    :catchall_15
    move-exception p0

    .line 107
    return v0
.end method

.method public static getThemeIndex(Landroid/content/Context;)I
    .registers 3

    .line 57
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 59
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_exclusive_theme"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_16

    .line 60
    if-ltz p0, :cond_15

    const/4 v1, 0x6

    if-lt p0, v1, :cond_14

    goto :goto_15

    .line 61
    :cond_14
    return p0

    .line 60
    :cond_15
    :goto_15
    return v0

    .line 62
    :catchall_16
    move-exception p0

    .line 63
    return v0
.end method

.method public static isCustomEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 68
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 70
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_theme_custom_enabled"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_13

    const/4 v1, 0x1

    if-ne p0, v1, :cond_12

    move v0, v1

    :cond_12
    return v0

    .line 71
    :catchall_13
    move-exception p0

    .line 72
    return v0
.end method

.method public static isDarkMode(Landroid/content/Context;)Z
    .registers 3

    .line 51
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 52
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    .line 53
    const/16 v1, 0x20

    if-ne p0, v1, :cond_15

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method public static styleHeroCard(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Ljava/lang/String;I)V
    .registers 14

    .line 219
    if-nez p0, :cond_3

    return-void

    .line 222
    :cond_3
    nop

    .line 223
    :try_start_4
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->isCustomEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 224
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomAccent(Landroid/content/Context;)I

    move-result p3

    .line 225
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgTop(Landroid/content/Context;)I

    move-result p4

    .line 226
    const v0, 0x3eb33333    # 0.35f

    invoke-static {p4, p3, v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v0

    .line 227
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBgBottom(Landroid/content/Context;)I

    move-result v1

    const v2, 0x3f0ccccd    # 0.55f

    invoke-static {v1, p3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->blend(IIF)I

    move-result v1

    .line 228
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getCustomBadgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    move v4, p4

    move v5, v0

    move v6, v1

    goto :goto_47

    .line 230
    :cond_2c
    const/4 v0, 0x0

    if-ltz p4, :cond_32

    const/4 v1, 0x6

    if-lt p4, v1, :cond_33

    :cond_32
    move p4, v0

    .line 231
    :cond_33
    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->DARK_PALETTES:[[I

    aget-object p4, v1, p4

    .line 232
    aget v0, p4, v0

    .line 233
    const/4 v1, 0x1

    aget v1, p4, v1

    .line 234
    const/4 v2, 0x2

    aget v2, p4, v2

    .line 235
    const/4 v3, 0x3

    aget p4, p4, v3

    move v4, v0

    move v5, v1

    move v6, v2

    move-object v2, p3

    move p3, p4

    .line 237
    :goto_47
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 238
    if-eqz p1, :cond_61

    .line 239
    new-instance p4, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float v8, p0, v0

    move-object v3, p4

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;-><init>(IIIIF)V

    invoke-virtual {p1, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    :cond_61
    instance-of p1, p2, Landroid/widget/TextView;

    if-eqz p1, :cond_93

    .line 242
    check-cast p2, Landroid/widget/TextView;

    .line 243
    if-eqz v2, :cond_6c

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    :cond_6c
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 245
    const/high16 p4, 0x41800000    # 16.0f

    mul-float/2addr p4, p0

    invoke-virtual {p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 246
    const/16 p4, 0x34

    invoke-static {p3, p4}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->withAlpha(II)I

    move-result p4

    invoke-virtual {p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 247
    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    float-to-int p0, p0

    const/16 p4, 0x8c

    invoke-static {p3, p4}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->withAlpha(II)I

    move-result p3

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 248
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_93
    .catchall {:try_start_4 .. :try_end_93} :catchall_94

    .line 251
    :cond_93
    goto :goto_95

    .line 250
    :catchall_94
    move-exception p0

    .line 252
    :goto_95
    return-void
.end method

.method private static withAlpha(II)I
    .registers 3

    .line 129
    if-gez p1, :cond_3

    const/4 p1, 0x0

    .line 130
    :cond_3
    const/16 v0, 0xff

    if-le p1, v0, :cond_8

    move p1, v0

    .line 131
    :cond_8
    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
