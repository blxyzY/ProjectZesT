.class public final Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$ItemComparator;
.super Ljava/lang/Object;
.source "SystemAppManagerFragment.java"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    check-cast p2, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;

    iget-object p0, p1, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->label:Ljava/lang/String;

    iget-object p1, p2, Lio/mesalabs/unica/settings/exclusive/SystemAppManagerFragment$AppItem;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
