.class Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$2;
.super Ljava/lang/Object;
.source "CustomSystemAppFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 3

    .line 79
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;

    const/16 v0, 0x1342

    invoke-static {p1, v0}, Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;->-$$Nest$mlaunchApkPicker(Lio/mesalabs/unica/settings/exclusive/CustomSystemAppFragment;I)V

    .line 80
    const/4 p1, 0x1

    return p1
.end method
