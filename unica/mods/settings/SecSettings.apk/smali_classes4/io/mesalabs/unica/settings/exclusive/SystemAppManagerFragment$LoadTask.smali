.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final mCategory:Landroidx/preference/PreferenceCategory;

.field public final mContext:Landroid/content/Context;

.field public final mFilterMode:I

.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

.field public final mGeneration:I

.field public final mQuery:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Landroid/content/Context;Landroidx/preference/PreferenceCategory;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mContext:Landroid/content/Context;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mCategory:Landroidx/preference/PreferenceCategory;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mQuery:Ljava/lang/String;

    iput p5, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mFilterMode:I

    iput p6, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mGeneration:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mQuery:Ljava/lang/String;

    if-eqz v2, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    # MATCH_UNINSTALLED_PACKAGES (0x2000) | MATCH_DISABLED_COMPONENTS (0x200) = 0x2200
    const/16 v3, 0x2200

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/PackageInfo;

    iget-object v5, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v5, :cond_1

    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    # Check if system app: (flags & FLAG_SYSTEM) != 0
    and-int/lit8 v7, v6, 0x1

    # FLAG_INSTALLED = 0x800000
    const/high16 v8, 0x800000

    and-int/2addr v6, v8

    const/4 v8, 0x1

    if-eqz v6, :cond_2

    move v12, v8

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    :goto_2
    iget-boolean v13, v5, Landroid/content/pm/ApplicationInfo;->enabled:Z

    # Apply filterMode: 0=all, 1=user apps (non-system), 2=system apps, 3=enabled only, 4=disabled/uninstalled
    iget v6, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mFilterMode:I

    if-ne v6, v8, :cond_f2

    if-nez v7, :cond_1

    goto :cond_f_done

    :cond_f2
    const/4 v8, 0x2

    if-ne v6, v8, :cond_f3

    if-eqz v7, :cond_1

    goto :cond_f_done

    :cond_f3
    const/4 v8, 0x3

    if-ne v6, v8, :cond_f4

    if-eqz v12, :cond_1

    if-nez v13, :cond_f_done

    goto :goto_1

    :cond_f4
    const/4 v8, 0x4

    if-ne v6, v8, :cond_f_done

    if-eqz v12, :cond_f_done

    if-eqz v13, :cond_f_done

    goto :goto_1

    :cond_f_done
    iget-object v10, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :cond_5
    move-object v9, v10

    :goto_3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v10, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    :cond_6
    const/4 v11, 0x0

    :try_start_0
    invoke-virtual {v5, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    const/4 v11, 0x0

    :goto_4
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    invoke-direct/range {v8 .. v13}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZ)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ItemComparator;

    invoke-direct {v1}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ItemComparator;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mCategory:Landroidx/preference/PreferenceCategory;

    iget v5, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$LoadTask;->mGeneration:I

    invoke-direct {v2, v3, v4, v0, v5}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;-><init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Landroidx/preference/PreferenceCategory;Ljava/util/ArrayList;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
