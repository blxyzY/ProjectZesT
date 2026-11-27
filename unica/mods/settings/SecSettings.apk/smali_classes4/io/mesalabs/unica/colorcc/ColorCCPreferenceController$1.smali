.class final Lio/mesalabs/unica/colorcc/ColorCCPreferenceController$1;
.super Ljava/lang/Object;
.source "ColorCCPreferenceController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/colorcc/ColorCCPreferenceController;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/colorcc/ColorCCPreferenceController;)V
    .locals 0

    iput-object p1, p0, Lio/mesalabs/unica/colorcc/ColorCCPreferenceController$1;->this$0:Lio/mesalabs/unica/colorcc/ColorCCPreferenceController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    iget-object p0, p0, Lio/mesalabs/unica/colorcc/ColorCCPreferenceController$1;->this$0:Lio/mesalabs/unica/colorcc/ColorCCPreferenceController;

    invoke-virtual {p0}, Lio/mesalabs/unica/colorcc/ColorCCPreferenceController;->onSwitchConfirmed()V

    return-void
.end method
