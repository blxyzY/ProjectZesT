.class public Ldev/colorcc/MethodHook$Param;
.super Ljava/lang/Object;
.source "MethodHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/colorcc/MethodHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Param"
.end annotation


# instance fields
.field public args:[Ljava/lang/Object;

.field private extras:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public result:Ljava/lang/Object;

.field public returnEarly:Z

.field public thisObject:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/colorcc/MethodHook$Param;->thisObject:Ljava/lang/Object;

    iput-object p2, p0, Ldev/colorcc/MethodHook$Param;->args:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldev/colorcc/MethodHook$Param;->extras:Ljava/util/HashMap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getResult()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldev/colorcc/MethodHook$Param;->result:Ljava/lang/Object;

    return-object v0
.end method

.method public setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldev/colorcc/MethodHook$Param;->extras:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/colorcc/MethodHook$Param;->extras:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Ldev/colorcc/MethodHook$Param;->extras:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setResult(Ljava/lang/Object;)V
    .locals 1

    iput-object p1, p0, Ldev/colorcc/MethodHook$Param;->result:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/colorcc/MethodHook$Param;->returnEarly:Z

    return-void
.end method
