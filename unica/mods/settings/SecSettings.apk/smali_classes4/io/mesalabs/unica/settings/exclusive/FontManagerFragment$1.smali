.class Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;
.super Ljava/lang/Object;
.source "FontManagerFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->bindKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 180
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 3

    .line 183
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment$1;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/mesalabs/unica/settings/exclusive/FontManagerFragment;->handleClick(Ljava/lang/String;)V

    .line 184
    const/4 p1, 0x1

    return p1
.end method
