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
.method static constructor <clinit>()V
    .registers 11

    .line 32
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

    .line 48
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

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyScreenBackdrop(Landroidx/preference/PreferenceFragmentCompat;)V
    .registers 16

    .line 76
    if-nez p0, :cond_3

    return-void

    .line 78
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 79
    if-nez v0, :cond_a

    return-void

    .line 81
    :cond_a
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->getThemeIndex(Landroid/content/Context;)I

    move-result v1

    .line 82
    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    .line 83
    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->DARK_PALETTES:[[I

    aget-object v2, v2, v1

    .line 84
    sget-object v3, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->LIGHT_PALETTES:[[I

    aget-object v1, v3, v1

    .line 86
    const/4 v3, 0x4

    const/4 v4, 0x0

    if-eqz v0, :cond_21

    aget v5, v2, v3

    goto :goto_23

    :cond_21
    aget v5, v1, v4

    .line 87
    :goto_23
    if-eqz v0, :cond_29

    const/4 v6, 0x5

    aget v6, v2, v6

    goto :goto_2c

    :cond_29
    const/4 v6, 0x1

    aget v6, v1, v6

    :goto_2c
    move v12, v6

    .line 88
    if-eqz v0, :cond_33

    const/4 v6, 0x6

    aget v6, v2, v6

    goto :goto_36

    :cond_33
    const/4 v6, 0x2

    aget v6, v1, v6

    :goto_36
    move v13, v6

    .line 89
    if-eqz v0, :cond_3d

    const/4 v6, 0x7

    aget v6, v2, v6

    goto :goto_40

    :cond_3d
    const/4 v6, 0x3

    aget v6, v1, v6

    :goto_40
    move v14, v6

    .line 90
    if-eqz v0, :cond_48

    const/16 v0, 0x8

    aget v0, v2, v0

    goto :goto_4a

    :cond_48
    aget v0, v1, v3

    .line 92
    :goto_4a
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;

    move-object v6, v1

    move v7, v5

    move v8, v12

    move v9, v13

    move v10, v14

    move v11, v0

    invoke-direct/range {v6 .. v11}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;-><init>(IIIII)V

    .line 94
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getView()Landroid/view/View;

    move-result-object v2

    .line 95
    if-eqz v2, :cond_5e

    .line 96
    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    :cond_5e
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getListView()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    .line 100
    if-eqz v1, :cond_67

    .line 101
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setBackgroundColor(I)V

    .line 104
    :cond_67
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 105
    if-eqz p0, :cond_94

    .line 106
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 107
    if-eqz p0, :cond_94

    .line 108
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;

    move-object v6, v1

    move v7, v5

    move v8, v12

    move v9, v13

    move v10, v14

    move v11, v0

    invoke-direct/range {v6 .. v11}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryBackdropDrawable;-><init>(IIIII)V

    invoke-virtual {p0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 109
    invoke-virtual {p0, v5}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 110
    invoke-virtual {p0, v13}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 112
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 113
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_94

    .line 114
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v4}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V
    :try_end_94
    .catchall {:try_start_3 .. :try_end_94} :catchall_95

    .line 119
    :cond_94
    goto :goto_96

    .line 118
    :catchall_95
    move-exception p0

    .line 120
    :goto_96
    return-void
.end method

.method private static clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V
    .registers 8

    .line 123
    if-eqz p0, :cond_50

    const/16 v0, 0x8

    if-le p1, v0, :cond_7

    goto :goto_50

    .line 124
    :cond_7
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 125
    const/4 v1, 0x0

    move v2, v1

    :goto_d
    if-ge v2, v0, :cond_4f

    .line 126
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 127
    if-nez v3, :cond_16

    goto :goto_4c

    .line 128
    :cond_16
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 129
    const-string v5, "AppBarLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3e

    const-string v5, "CollapsingToolbarLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3e

    .line 130
    const-string v5, "CoordinatorLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3e

    const-string v5, "NestedScrollView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 131
    :cond_3e
    invoke-virtual {v3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 133
    :cond_41
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4c

    .line 134
    check-cast v3, Landroid/view/ViewGroup;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->clearAppBarBackgrounds(Landroid/view/ViewGroup;I)V

    .line 125
    :cond_4c
    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 137
    :cond_4f
    return-void

    .line 123
    :cond_50
    :goto_50
    return-void
.end method

.method public static getThemeIndex(Landroid/content/Context;)I
    .registers 3

    .line 60
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 62
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "zest_exclusive_theme"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_15

    .line 63
    if-ltz p0, :cond_14

    const/4 v1, 0x6

    if-ge p0, v1, :cond_14

    move v0, p0

    :cond_14
    return v0

    .line 64
    :catchall_15
    move-exception p0

    .line 65
    return v0
.end method

.method public static isDarkMode(Landroid/content/Context;)Z
    .registers 3

    .line 70
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 71
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    .line 72
    const/16 v1, 0x20

    if-ne p0, v1, :cond_15

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method public static styleHeroCard(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Ljava/lang/String;I)V
    .registers 15

    .line 140
    if-eqz p0, :cond_73

    if-nez p1, :cond_5

    goto :goto_73

    .line 142
    :cond_5
    const/4 v0, 0x0

    if-ltz p4, :cond_b

    const/4 v1, 0x6

    if-lt p4, v1, :cond_c

    :cond_b
    move p4, v0

    .line 143
    :cond_c
    :try_start_c
    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper;->DARK_PALETTES:[[I

    aget-object p4, v1, p4

    .line 144
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 146
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;

    aget v2, p4, v0

    const/4 v0, 0x1

    aget v3, p4, v0

    const/4 v1, 0x2

    aget v4, p4, v1

    const/4 v9, 0x3

    aget v5, p4, v9

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float v6, p0, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v7, p0, v1

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lio/mesalabs/unica/settings/exclusive/ZestLuxuryThemeHelper$LuxuryHeroDrawable;-><init>(IIIIFF)V

    .line 150
    invoke-virtual {p1, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 151
    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, p0

    invoke-virtual {p1, v1}, Landroid/view/View;->setElevation(F)V

    .line 153
    instance-of p1, p2, Landroid/widget/TextView;

    if-eqz p1, :cond_70

    .line 154
    check-cast p2, Landroid/widget/TextView;

    .line 155
    if-eqz p3, :cond_47

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    :cond_47
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 157
    const p3, 0x3dffffff    # 0.12499999f

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 158
    const/high16 p3, 0x42200000    # 40.0f

    mul-float/2addr p3, p0

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 159
    const p3, 0x3f99999a    # 1.2f

    mul-float/2addr p0, p3

    float-to-int p0, p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget p3, p4, v9

    const p4, 0xffffff

    and-int/2addr p3, p4

    const/high16 p4, -0x45000000    # -0.001953125f

    or-int/2addr p3, p4

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 160
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_70
    .catchall {:try_start_c .. :try_end_70} :catchall_71

    .line 163
    :cond_70
    goto :goto_72

    .line 162
    :catchall_71
    move-exception p0

    .line 164
    :goto_72
    return-void

    .line 140
    :cond_73
    :goto_73
    return-void
.end method
