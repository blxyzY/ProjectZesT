.class Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;
.super Ljava/lang/Object;
.source "ZestPerformanceFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 4

    .line 149
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 150
    if-eqz p1, :cond_b

    const-string p2, "1"

    goto :goto_d

    :cond_b
    const-string p2, "0"

    :goto_d
    const-string v0, "persist.sys.zest.touch_responsive"

    invoke-static {v0, p2}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$smsetProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment$6;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;

    if-eqz p1, :cond_19

    const-string p1, "Touch Responsive enabled"

    goto :goto_1b

    :cond_19
    const-string p1, "Touch Responsive disabled"

    :goto_1b
    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;->-$$Nest$mtoast(Lio/mesalabs/unica/settings/exclusive/ZestPerformanceFragment;Ljava/lang/String;)V

    .line 152
    const/4 p1, 0x1

    return p1
.end method
