.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindMaster()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 199
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 200
    if-eqz p1, :cond_29

    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_29

    .line 201
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string v1, "unica_dynamic_island"

    invoke-static {v0, v1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 203
    :try_start_1b
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$sfgetURI_CHANGED()Landroid/net/Uri;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_28

    .line 205
    goto :goto_29

    .line 204
    :catchall_28
    move-exception p1

    .line 207
    :cond_29
    :goto_29
    const/4 p1, 0x1

    return p1
.end method
