.class Ldev/flexy/controlcenter/Haptics$6;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassSlider$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Haptics;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Ldev/flexy/controlcenter/SettingsActivity;

.field final synthetic val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

.field final synthetic val$p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Rows$SliderCell;Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$6;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iput-object p2, p0, Ldev/flexy/controlcenter/Haptics$6;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p3, p0, Ldev/flexy/controlcenter/Haptics$6;->val$p:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(IZ)V
    .locals 2

    .line 162
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$6;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$6;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$6;->val$cell:Ldev/flexy/controlcenter/Rows$SliderCell;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$SliderCell;->value:Landroid/widget/TextView;

    invoke-static {p1}, Ldev/flexy/controlcenter/Haptics;->access$300(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    :cond_0
    if-eqz p2, :cond_1

    .line 164
    iget-object p2, p0, Ldev/flexy/controlcenter/Haptics$6;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$6;->val$p:Landroid/content/SharedPreferences;

    const-string v1, "haptic_strength"

    invoke-static {p2, v0, v1, p1}, Ldev/flexy/controlcenter/Haptics;->access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 165
    iget-object p1, p0, Ldev/flexy/controlcenter/Haptics$6;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object p2, p0, Ldev/flexy/controlcenter/Haptics$6;->val$p:Landroid/content/SharedPreferences;

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Haptics;->access$200(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 167
    :cond_1
    return-void
.end method
