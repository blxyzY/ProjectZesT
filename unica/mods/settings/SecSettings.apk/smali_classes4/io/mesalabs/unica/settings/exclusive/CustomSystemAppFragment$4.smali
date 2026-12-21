.class Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;
.super Ljava/lang/Object;
.source "CustomSystemAppFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->populateCategory(Landroid/content/Context;Landroidx/preference/PreferenceCategory;Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

.field final synthetic val$appDir:Ljava/io/File;

.field final synthetic val$kind:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 290
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$appDir:Ljava/io/File;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$kind:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 5

    .line 293
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$appDir:Ljava/io/File;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$4;->val$kind:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->-$$Nest$mconfirmRemove(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    const/4 p1, 0x1

    return p1
.end method
