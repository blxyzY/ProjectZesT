.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindJsonSeek(Ljava/lang/String;IIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$sb:Landroidx/preference/SeekBarPreference;

.field final synthetic val$suffix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$sb:Landroidx/preference/SeekBarPreference;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$suffix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 160
    instance-of p1, p2, Ljava/lang/Integer;

    if-eqz p1, :cond_35

    .line 161
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 162
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {p2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mreadConfig(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;

    move-result-object p2

    .line 164
    :try_start_10
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$key:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 165
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {v0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mwriteConfig(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Lorg/json/JSONObject;)V

    .line 166
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$sb:Landroidx/preference/SeekBarPreference;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;->val$suffix:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V
    :try_end_32
    .catchall {:try_start_10 .. :try_end_32} :catchall_33

    goto :goto_34

    .line 167
    :catchall_33
    move-exception p1

    :goto_34
    nop

    .line 169
    :cond_35
    const/4 p1, 0x1

    return p1
.end method
