.class final synthetic Ldev/flexy/controlcenter/CCHost$$Lambda$6;
.super Ljava/lang/Object;
.source "CCHost.java"

# interfaces
.implements Ldev/flexy/controlcenter/CCHost$CtorBody;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/CCHost$$Lambda$6;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ldev/flexy/controlcenter/CCHost$$Lambda$6;

    invoke-direct {v0}, Ldev/flexy/controlcenter/CCHost$$Lambda$6;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CCHost$$Lambda$6;->instance:Ldev/flexy/controlcenter/CCHost$$Lambda$6;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ldev/flexy/controlcenter/CCHost$CtorBody;
    .locals 1

    sget-object v0, Ldev/flexy/controlcenter/CCHost$$Lambda$6;->instance:Ldev/flexy/controlcenter/CCHost$$Lambda$6;

    return-object v0
.end method


# virtual methods
.method public run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    invoke-static {p1}, Ldev/flexy/controlcenter/CCHost;->lambda$installHooks$10(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method
