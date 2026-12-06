.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final mCategory:Landroidx/preference/PreferenceCategory;

.field public final mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

.field public final mGeneration:I

.field public final mItems:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Landroidx/preference/PreferenceCategory;Ljava/util/ArrayList;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mCategory:Landroidx/preference/PreferenceCategory;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mItems:Ljava/util/ArrayList;

    iput p4, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mGeneration:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mFragment:Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget v1, v0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;->mGeneration:I

    iget v2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mGeneration:I

    if-eq v1, v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mCategory:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v2}, Landroidx/preference/PreferenceGroup;->removeAll()V

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$RenderTask;->mItems:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Your apps ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_6

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    new-instance v7, Lcom/android/settingslib/widget/AppPreference;

    invoke-direct {v7, v1}, Lcom/android/settingslib/widget/AppPreference;-><init>(Landroid/content/Context;)V

    iget-object v8, v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v8, v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v8, :cond_3

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->pkg:Ljava/lang/String;

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->installed:Z

    if-nez p0, :cond_4

    const-string p0, " • Uninstalled"

    goto :goto_1

    :cond_4
    iget-boolean p0, v6, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->enabled:Z

    if-nez p0, :cond_5

    const-string p0, " • Disabled"

    goto :goto_1

    :cond_5
    const-string p0, " • Enabled"

    :goto_1
    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-instance p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;

    invoke-direct {p0, v0, v6}, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppClickListener;-><init>(Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment;Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;)V

    invoke-virtual {v7, p0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    invoke-virtual {v2, v7}, Landroidx/preference/PreferenceGroup;->addPreference(Landroidx/preference/Preference;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method
