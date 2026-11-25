.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"


# instance fields
.field public final enabled:Z

.field public final icon:Landroid/graphics/drawable/Drawable;

.field public final installed:Z

.field public final label:Ljava/lang/String;

.field public final pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->label:Ljava/lang/String;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->pkg:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->icon:Landroid/graphics/drawable/Drawable;

    iput-boolean p4, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->installed:Z

    iput-boolean p5, p0, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->enabled:Z

    return-void
.end method
