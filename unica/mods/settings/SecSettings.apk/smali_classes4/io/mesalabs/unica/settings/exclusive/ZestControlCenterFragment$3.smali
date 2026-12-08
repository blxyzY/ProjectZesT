.class Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;
.super Ljava/lang/Object;
.source "ZestControlCenterFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    .line 163
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 164
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 165
    const/4 v1, 0x1

    if-eqz p1, :cond_4f

    if-nez v0, :cond_12

    goto :goto_4f

    .line 166
    :cond_12
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 167
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 168
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 169
    if-eqz v3, :cond_3b

    const-string v4, "app."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 170
    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 172
    :cond_3b
    goto :goto_22

    .line 173
    :cond_3c
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 174
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->-$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    .line 175
    const-string v0, "Control shortcuts reset to default"

    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 176
    return v1

    .line 165
    :cond_4f
    :goto_4f
    return v1
.end method
