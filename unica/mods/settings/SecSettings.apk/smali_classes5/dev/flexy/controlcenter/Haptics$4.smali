.class Ldev/flexy/controlcenter/Haptics$4;
.super Ljava/lang/Object;
.source "Haptics.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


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

.field final synthetic val$p:Landroid/content/SharedPreferences;

.field final synthetic val$t:Ldev/flexy/controlcenter/Haptics$Text;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/SharedPreferences;Ldev/flexy/controlcenter/Haptics$Text;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Ldev/flexy/controlcenter/Haptics$4;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p2, p0, Ldev/flexy/controlcenter/Haptics$4;->val$p:Landroid/content/SharedPreferences;

    iput-object p3, p0, Ldev/flexy/controlcenter/Haptics$4;->val$t:Ldev/flexy/controlcenter/Haptics$Text;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .locals 3

    .line 133
    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$4;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/Haptics$4;->val$p:Landroid/content/SharedPreferences;

    const-string v2, "haptic_on"

    invoke-static {v0, v1, v2, p1}, Ldev/flexy/controlcenter/Haptics;->access$000(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 134
    invoke-static {}, Ldev/flexy/controlcenter/Haptics;->access$100()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 135
    if-eqz v0, :cond_1

    iget-object v1, p0, Ldev/flexy/controlcenter/Haptics$4;->val$t:Ldev/flexy/controlcenter/Haptics$Text;

    if-eqz p1, :cond_0

    iget-object v1, v1, Ldev/flexy/controlcenter/Haptics$Text;->on:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v1, v1, Ldev/flexy/controlcenter/Haptics$Text;->off:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    :cond_1
    if-eqz p1, :cond_2

    iget-object p1, p0, Ldev/flexy/controlcenter/Haptics$4;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v0, p0, Ldev/flexy/controlcenter/Haptics$4;->val$p:Landroid/content/SharedPreferences;

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Haptics;->access$200(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 137
    :cond_2
    return-void
.end method
