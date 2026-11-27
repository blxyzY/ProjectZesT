.class public final Ldev/colorcc/Hook;
.super Ljava/lang/Object;
.source "Hook.java"



# static fields
.field private static final BLUR:[F

.field private static final CLOSE_MIN_MS:J = 0xc8L

.field private static final CRASHES:Ljava/io/File;

.field private static final DATA:Ljava/lang/String; = "/data/user_de/0/com.android.systemui/files/"

.field private static final FOOTER_BUTTONS:[Ljava/lang/String;

.field private static final INSTALLED_MARK:Ljava/lang/String; = "dev.colorcc.hooked"

.field private static final LIGHT_DEPTH:F = 0.35f

.field private static final MAX_CRASHES:I = 0x3

.field private static final NOTE_GLASS_DARK:I = 0x1affffff

.field private static final NOTE_GLASS_LIGHT:I = -0x66000001

.field private static final STATE_FIELDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final STILL_SCALE:F = 2.5f

.field static final SUI:Ljava/lang/String; = "com.android.systemui"

.field private static final TAG:Ljava/lang/String; = "ColorCC: "

.field private static final WINDOW_BLUR:[F

.field static volatile adapter:Ljava/lang/Object;

.field private static backdropAskedAt:J

.field static volatile blurArrived:F

.field private static volatile blurCurve:F

.field private static volatile blurGenerator:Ljava/lang/Object;

.field private static blurNote:Ljava/lang/String;

.field private static blurPeak:I

.field private static blurStartNs:J

.field private static volatile blurType:Ljava/lang/Object;

.field private static capturing:Z

.field private static colourLogged:Z

.field private static depthPeak:I

.field static volatile detailClosing:Z

.field private static volatile footer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static volatile footerGlass:Z

.field static volatile host:Ljava/lang/Object;

.field private static installed:Z

.field private static lightDimBroken:Z

.field private static lightDimLogged:Z

.field private static noteState:Ljava/lang/String;

.field private static noteStateLogs:I

.field static volatile notifGlass:Z

.field static volatile oneUi8:Z

.field private static volatile panel:Ldev/colorcc/Panel;

.field static volatile peekClear:F

.field static volatile qsExpansion:F

.field private static qsExpansionLogged:Z

.field private static retrying:Z

.field static volatile samsungLiveSeen:Z

.field private static volatile sceneViewModel:Ljava/lang/Object;

.field private static volatile shadeBlur:Landroid/graphics/drawable/Drawable;

.field private static volatile shadeBlurFresh:Z

.field private static volatile shadeBlurWanted:F

.field private static volatile shadeFraction:F

.field private static volatile shelfButtons:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile splitHelper:Ljava/lang/Object;

.field static volatile stillAsked:Z

.field static volatile themeLogs:I

.field private static volatile windowBinder:Ljava/lang/Object;

.field private static volatile windowFraction:F

.field private static volatile windowType:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 27
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/user_de/0/com.android.systemui/files/colorcc_crashes"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/colorcc/Hook;->CRASHES:Ljava/io/File;

    const/4 v0, 0x3

    .line 34
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Ldev/colorcc/Hook;->BLUR:[F

    .line 39
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Ldev/colorcc/Hook;->WINDOW_BLUR:[F

    .line 50
    const-string v0, ""

    sput-object v0, Ldev/colorcc/Hook;->blurNote:Ljava/lang/String;

    const/high16 v0, -0x40800000    # -1.0f

    .line 89
    sput v0, Ldev/colorcc/Hook;->blurCurve:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 94
    sput v1, Ldev/colorcc/Hook;->shadeBlurWanted:F

    .line 111
    sput v0, Ldev/colorcc/Hook;->shadeFraction:F

    .line 113
    sput v0, Ldev/colorcc/Hook;->qsExpansion:F

    const/16 v2, 0x19

    .line 120
    sput v2, Ldev/colorcc/Hook;->noteStateLogs:I

    .line 181
    const-string v2, "mHistoryButton"

    const-string v3, "mClearAllButton"

    const-string v4, "mSettingsButton"

    const-string v5, "mSettingButton"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Ldev/colorcc/Hook;->FOOTER_BUTTONS:[Ljava/lang/String;

    .line 242
    sput v1, Ldev/colorcc/Hook;->peekClear:F

    .line 244
    sput v1, Ldev/colorcc/Hook;->blurArrived:F

    .line 344
    sput v0, Ldev/colorcc/Hook;->windowFraction:F

    .line 1066
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/colorcc/Hook;->STATE_FIELDS:Ljava/util/Map;

    return-void

    :array_0
    .array-data 4
        0x3d99999a    # 0.075f
        0x3e051eb8    # 0.13f
        0x3e800000    # 0.25f
    .end array-data

    :array_1
    .array-data 4
        0x3f147ae1    # 0.58f
        0x3f800000    # 1.0f
        0x3fcccccd    # 1.6f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


.method static synthetic access$100(Ljava/lang/Throwable;)Z
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->isOurs(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000()Z
    .locals 1

    .line 23
    sget-boolean v0, Ldev/colorcc/Hook;->capturing:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->capturing:Z

    return p0
.end method

.method static synthetic access$1100()[F
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->BLUR:[F

    return-object v0
.end method

.method static synthetic access$1200()[F
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->WINDOW_BLUR:[F

    return-object v0
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->blurNote:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->blurNote:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400()J
    .locals 2

    .line 23
    sget-wide v0, Ldev/colorcc/Hook;->blurStartNs:J

    return-wide v0
.end method

.method static synthetic access$1402(J)J
    .locals 0

    .line 23
    sput-wide p0, Ldev/colorcc/Hook;->blurStartNs:J

    return-wide p0
.end method

.method static synthetic access$1502(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->blurGenerator:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1602(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->blurType:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1702(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$1802(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    return p0
.end method

.method static synthetic access$1900()Z
    .locals 1

    .line 23
    sget-boolean v0, Ldev/colorcc/Hook;->colourLogged:Z

    return v0
.end method

.method static synthetic access$1902(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->colourLogged:Z

    return p0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 23
    invoke-static {}, Ldev/colorcc/Hook;->readCrashes()I

    move-result v0

    return v0
.end method

.method static synthetic access$2000(Landroid/view/View;)Z
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->noteGlassy(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100()I
    .locals 1

    .line 23
    sget v0, Ldev/colorcc/Hook;->noteStateLogs:I

    return v0
.end method

.method static synthetic access$2110()I
    .locals 2

    .line 23
    sget v0, Ldev/colorcc/Hook;->noteStateLogs:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Ldev/colorcc/Hook;->noteStateLogs:I

    return v0
.end method

.method static synthetic access$2200(F)Ljava/lang/String;
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->coarse(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->noteState:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->noteState:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2400()Ldev/colorcc/Glass;
    .locals 1

    .line 23
    invoke-static {}, Ldev/colorcc/Hook;->noteGlass()Ldev/colorcc/Glass;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500()J
    .locals 2

    .line 23
    sget-wide v0, Ldev/colorcc/Hook;->backdropAskedAt:J

    return-wide v0
.end method

.method static synthetic access$2502(J)J
    .locals 0

    .line 23
    sput-wide p0, Ldev/colorcc/Hook;->backdropAskedAt:J

    return-wide p0
.end method

.method static synthetic access$2602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->footer:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$2700(Ljava/lang/Object;)V
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->glazeButtons(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$2802(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->shelfButtons:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$2900()F
    .locals 1

    .line 23
    sget v0, Ldev/colorcc/Hook;->windowFraction:F

    return v0
.end method

.method static synthetic access$2902(F)F
    .locals 0

    .line 23
    sput p0, Ldev/colorcc/Hook;->windowFraction:F

    return p0
.end method

.method static synthetic access$300(I)V
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->writeCrashes(I)V

    return-void
.end method

.method static synthetic access$3000(Ljava/lang/Object;)V
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->dimWindow(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$3100()Ljava/lang/Object;
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->windowBinder:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3102(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->windowBinder:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$3202(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->windowType:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$3300()I
    .locals 1

    .line 23
    sget v0, Ldev/colorcc/Hook;->blurPeak:I

    return v0
.end method

.method static synthetic access$3302(I)I
    .locals 0

    .line 23
    sput p0, Ldev/colorcc/Hook;->blurPeak:I

    return p0
.end method

.method static synthetic access$3400()Z
    .locals 1

    .line 23
    sget-boolean v0, Ldev/colorcc/Hook;->lightDimBroken:Z

    return v0
.end method

.method static synthetic access$3402(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->lightDimBroken:Z

    return p0
.end method

.method static synthetic access$3500()Z
    .locals 1

    .line 23
    sget-boolean v0, Ldev/colorcc/Hook;->lightDimLogged:Z

    return v0
.end method

.method static synthetic access$3502(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->lightDimLogged:Z

    return p0
.end method

.method static synthetic access$3600()I
    .locals 1

    .line 23
    sget v0, Ldev/colorcc/Hook;->depthPeak:I

    return v0
.end method

.method static synthetic access$3602(I)I
    .locals 0

    .line 23
    sput p0, Ldev/colorcc/Hook;->depthPeak:I

    return p0
.end method

.method static synthetic access$3700(Landroid/view/ViewGroup;)V
    .locals 0

    .line 23
    invoke-static {p0}, Ldev/colorcc/Hook;->place(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic access$402(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500()Ldev/colorcc/Panel;
    .locals 1

    .line 23
    sget-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 23
    sget-boolean v0, Ldev/colorcc/Hook;->qsExpansionLogged:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 23
    sput-boolean p0, Ldev/colorcc/Hook;->qsExpansionLogged:Z

    return p0
.end method

.method static synthetic access$700()F
    .locals 1

    .line 23
    sget v0, Ldev/colorcc/Hook;->shadeFraction:F

    return v0
.end method

.method static synthetic access$702(F)F
    .locals 0

    .line 23
    sput p0, Ldev/colorcc/Hook;->shadeFraction:F

    return p0
.end method

.method static synthetic access$802(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 23
    sput-object p0, Ldev/colorcc/Hook;->sceneViewModel:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$902(F)F
    .locals 0

    .line 23
    sput p0, Ldev/colorcc/Hook;->blurCurve:F

    return p0
.end method

.method static backgroundState()Ljava/lang/String;
    .locals 4

    .line 289
    sget-object v0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "picture "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_0

    const-string v0, "none"

    goto :goto_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "alpha "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean v0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    if-eqz v0, :cond_1

    const-string v0, " fresh"

    goto :goto_0

    :cond_1
    const-string v0, " old"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", live blur strength "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Ldev/colorcc/Hook;->peekClear:F

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static blurCurve()F
    .locals 1

    .line 92
    sget v0, Ldev/colorcc/Hook;->blurCurve:F

    return v0
.end method

.method static capturedShare(IF)F
    .locals 1

    .line 248
    sget-object v0, Ldev/colorcc/Hook;->BLUR:[F

    invoke-static {v0, p0, p1}, Ldev/colorcc/Logic;->level([FIF)F

    move-result p0

    return p0
.end method

.method static clearCrashes()V
    .locals 1

    .line 1204
    sget-object v0, Ldev/colorcc/Hook;->CRASHES:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private static coarse(F)Ljava/lang/String;
    .locals 1

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    .line 124
    const-string p0, "0"

    return-object p0

    :cond_0
    const v0, 0x3f7d70a4    # 0.99f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_1

    const-string p0, "1"

    return-object p0

    :cond_1
    const-string p0, "part"

    return-object p0
.end method

.method static describe(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    .line 74
    const-string v0, " "

    :try_start_0
    instance-of v1, p0, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Landroid/graphics/Bitmap;

    goto :goto_0

    .line 75
    :cond_0
    instance-of v1, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_1

    .line 76
    move-object v1, p0

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    if-nez p0, :cond_2

    .line 77
    const-string p0, "none"

    return-object p0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    .line 79
    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v2, v3, :cond_4

    .line 80
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_1

    :cond_4
    move-object v3, v1

    .line 81
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "x"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " middle "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v3, p0, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not read: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dimWindow(Ljava/lang/Object;)V
    .locals 3

    .line 353
    sget v0, Ldev/colorcc/Hook;->windowFraction:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    goto :goto_0

    .line 356
    :cond_0
    :try_start_0
    const-string v0, "secQsUiDisplayModeInteractor"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "isPopOverEnabled"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 361
    :catchall_0
    :cond_1
    const-string v0, "view"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 362
    sget v0, Ldev/colorcc/Hook;->windowFraction:F

    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    sget v1, Ldev/colorcc/Hook;->blurArrived:F

    mul-float/2addr v0, v1

    sget v1, Ldev/colorcc/Hook;->peekClear:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method static downToControls()F
    .locals 4

    .line 1108
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/high16 v1, -0x40800000    # -1.0f

    if-eqz v0, :cond_2

    .line 1109
    invoke-static {}, Ldev/colorcc/Hook;->isSliding()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Ldev/colorcc/Hook;->slidingDown()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1111
    :cond_0
    :try_start_0
    const-string v2, "draggedFraction"

    invoke-static {v0, v2}, Ldev/colorcc/Hook;->splitFieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    invoke-static {v2}, Ldev/colorcc/Logic;->clamp(F)F

    move-result v2

    .line 1112
    const-string v3, "stateToChange"

    invoke-static {v0, v3}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_1

    return v2

    .line 1113
    :cond_1
    const-string v3, "stateOnDown"

    invoke-static {v0, v3}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    return v0

    :catchall_0
    :cond_2
    :goto_0
    return v1
.end method

.method static fadeShadeBlur(F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 257
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sput p0, Ldev/colorcc/Hook;->shadeBlurWanted:F

    .line 258
    sget-object p0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_3

    .line 259
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_1

    .line 260
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eq v0, p0, :cond_1

    goto :goto_1

    .line 262
    :cond_1
    sget-boolean v0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    if-eqz v0, :cond_2

    const/high16 v0, 0x437f0000    # 255.0f

    sget v1, Ldev/colorcc/Hook;->shadeBlurWanted:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 263
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    if-eq v1, v0, :cond_3

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method static freshenShadeBlur()V
    .locals 3

    .line 274
    sget-boolean v0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 275
    sput-boolean v0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    .line 276
    sget v0, Ldev/colorcc/Hook;->shadeBlurWanted:F

    invoke-static {v0}, Ldev/colorcc/Hook;->fadeShadeBlur(F)V

    .line 277
    const-string v0, "no new still picture in time: the last one shows, a new one asked for"

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 281
    :try_start_0
    invoke-static {}, Ldev/colorcc/Hook;->reblur()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "still picture not made again: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static glazeButtons(Ljava/lang/Object;)V
    .locals 13

    .line 195
    sget-object v0, Ldev/colorcc/Hook;->FOOTER_BUTTONS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_8

    aget-object v4, v0, v3

    .line 198
    :try_start_0
    invoke-static {p0, v4}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    instance-of v5, v4, Landroid/view/View;

    if-nez v5, :cond_0

    goto/16 :goto_5

    .line 203
    :cond_0
    check-cast v4, Landroid/view/View;

    .line 204
    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v5, v5, 0x30

    const/16 v6, 0x20

    const/4 v7, 0x1

    if-ne v5, v6, :cond_1

    move v5, v7

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    sput-boolean v5, Ldev/colorcc/Glass;->dark:Z

    .line 206
    sget-boolean v5, Ldev/colorcc/Hook;->footerGlass:Z

    if-eqz v5, :cond_2

    sget v5, Ldev/colorcc/Glass;->look:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    sget-boolean v5, Ldev/colorcc/Glass;->dark:Z

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move v7, v2

    .line 207
    :cond_3
    :goto_2
    invoke-virtual {v4}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 208
    const-string v6, "colorccOwn"

    invoke-static {v4, v6}, Ldev/colorcc/XpHelpers;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 209
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-virtual {v4}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    if-eqz v7, :cond_5

    .line 213
    instance-of v7, v5, Ldev/colorcc/Glass;

    if-eqz v7, :cond_4

    goto :goto_5

    .line 215
    :cond_4
    invoke-static {v4, v6, v5}, Ldev/colorcc/XpHelpers;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-static {}, Ldev/colorcc/Hook;->noteGlass()Ldev/colorcc/Glass;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 217
    :cond_5
    instance-of v5, v5, Ldev/colorcc/Glass;

    if-eqz v5, :cond_7

    .line 218
    instance-of v5, v8, Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_6

    check-cast v8, Landroid/graphics/drawable/Drawable;

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    :goto_3
    invoke-virtual {v4, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    :cond_7
    :goto_4
    invoke-virtual {v4, v9, v10, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    :catchall_0
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method

.method static glazeFooter()V
    .locals 5

    const/4 v0, 0x2

    .line 188
    new-array v1, v0, [Ljava/lang/ref/WeakReference;

    sget-object v2, Ldev/colorcc/Hook;->footer:Ljava/lang/ref/WeakReference;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    sget-object v4, Ldev/colorcc/Hook;->shelfButtons:Ljava/lang/ref/WeakReference;

    aput-object v4, v1, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v2, v1, v3

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    .line 189
    :cond_0
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_1

    .line 190
    invoke-static {v2}, Ldev/colorcc/Hook;->glazeButtons(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static hasShadeBlur()Z
    .locals 2

    .line 237
    sget-object v0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


.method private static declared-synchronized install(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 5

    const-string v0, "hooks not installed at "

    const-string v1, "hooks not installed at "

    const-class v2, Ldev/colorcc/Hook;

    monitor-enter v2

    .line 398
    :try_start_0
    sget-boolean v3, Ldev/colorcc/Hook;->installed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_0

    monitor-exit v2

    return-void

    .line 400
    :cond_0
    :try_start_1
    const-string v3, "dev.colorcc.hooked"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 401
    sput-boolean v4, Ldev/colorcc/Hook;->installed:Z

    .line 402
    const-string p0, "another copy of ColorCC already hooked this SystemUI: this one stays out (would make a second panel)"

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 403
    monitor-exit v2

    return-void

    .line 407
    :cond_1
    :try_start_2
    invoke-static {p0}, Ldev/colorcc/Hook;->install(Ljava/lang/ClassLoader;)V

    .line 408
    sput-boolean v4, Ldev/colorcc/Hook;->installed:Z

    .line 409
    const-string p0, "dev.colorcc.hooked"

    const-string v3, "1"

    invoke-static {p0, v3}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 415
    :try_start_3
    sput-boolean v4, Ldev/colorcc/Hook;->installed:Z

    .line 416
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", stock panel stays: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception p0

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", stock panel stays: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 418
    :goto_0
    monitor-exit v2

    return-void

    :catchall_1
    move-exception p0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method

.method static isControlsPageState()Z
    .locals 3

    .line 1121
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1123
    :cond_0
    const-string v2, "isQSState"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 1125
    :try_start_0
    const-string v2, "currentState"

    invoke-static {v0, v2}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    invoke-static {}, Ldev/colorcc/Hook;->splitHeading()I

    move-result v2

    invoke-static {v0, v2, v1}, Ldev/colorcc/Logic;->controlsPage(IIZ)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method private static isOurs(Ljava/lang/Throwable;)Z
    .locals 2

    .line 1180
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1181
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 1182
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "dev.colorcc."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static isReversed()Z
    .locals 4

    .line 1163
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1166
    :cond_0
    :try_start_0
    const-string v2, "isReversed"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method static isSliding()Z
    .locals 3

    .line 1057
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1060
    :cond_0
    :try_start_0
    const-string v2, "currentState"

    invoke-static {v0, v2}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_1
    return v1
.end method

.method static log(Ljava/lang/String;)V
    .locals 2

    .line 1208
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ColorCC: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/XpHelpers;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static noteGlass()Ldev/colorcc/Glass;
    .locals 7

    .line 170
    sget-boolean v0, Ldev/colorcc/Glass;->dark:Z

    if-eqz v0, :cond_0

    new-instance v1, Ldev/colorcc/Glass;

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, 0x1affffff

    const v4, 0x1affffff

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v1}, Ldev/colorcc/Glass;->forNotes()Ldev/colorcc/Glass;

    move-result-object v0

    return-object v0

    .line 171
    :cond_0
    new-instance v1, Ldev/colorcc/Glass;

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, -0x66000001

    const v4, -0x66000001

    invoke-direct/range {v1 .. v6}, Ldev/colorcc/Glass;-><init>(FIIFF)V

    invoke-virtual {v1}, Ldev/colorcc/Glass;->steady()Ldev/colorcc/Glass;

    move-result-object v0

    invoke-virtual {v0}, Ldev/colorcc/Glass;->forNotes()Ldev/colorcc/Glass;

    move-result-object v0

    return-object v0
.end method

.method private static noteGlassy(Landroid/view/View;)Z
    .locals 4

    .line 229
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    sput-boolean v0, Ldev/colorcc/Glass;->dark:Z

    .line 231
    sget-boolean v0, Ldev/colorcc/Hook;->notifGlass:Z

    if-eqz v0, :cond_2

    sget v0, Ldev/colorcc/Glass;->look:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    sget-boolean v0, Ldev/colorcc/Glass;->dark:Z

    if-eqz v0, :cond_2

    .line 232
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Shelf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "mExpandAnimationRunning"

    invoke-static {p0, v0}, Ldev/colorcc/XpHelpers;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method private static place(Landroid/view/ViewGroup;)V
    .locals 3

    .line 1017
    sget-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;

    if-eqz v0, :cond_1

    .line 1019
    invoke-virtual {v0}, Ldev/colorcc/Panel;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1021
    invoke-virtual {v0}, Ldev/colorcc/Panel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_0

    const-string v0, "in the same container"

    goto :goto_0

    :cond_0
    const-string v0, "in another container"

    :goto_0
    const-string v1, "panel made while the last one is still on screen, "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1020
    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    .line 1024
    :cond_1
    :try_start_0
    new-instance v0, Ldev/colorcc/Panel;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ldev/colorcc/Panel;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    .line 1025
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1026
    sput-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const/4 v0, 0x0

    .line 1028
    sput-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;

    .line 1029
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "panel not created, stock panel stays: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static readCrashes()I
    .locals 3

    .line 1187
    :try_start_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ldev/colorcc/Hook;->CRASHES:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method static reblur()V
    .locals 4

    .line 317
    invoke-static {}, Ldev/colorcc/Hook;->redoLiveBlur()V

    .line 318
    sget-object v0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    .line 319
    sget-object v1, Ldev/colorcc/Hook;->blurGenerator:Ljava/lang/Object;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    .line 320
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 322
    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eq v2, v0, :cond_1

    goto :goto_0

    .line 323
    :cond_1
    sget-object v0, Ldev/colorcc/Hook;->blurGenerator:Ljava/lang/Object;

    sget-object v2, Ldev/colorcc/Hook;->blurType:Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getBlurredBitmapWithEffect"

    invoke-static {v0, v3, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 324
    instance-of v2, v0, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_2

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static redoLiveBlur()V
    .locals 4

    .line 329
    sget-object v0, Ldev/colorcc/Hook;->windowBinder:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    .line 333
    :cond_0
    :try_start_0
    const-string v1, "secPanelWindowBlurInteractor"

    invoke-static {v0, v1}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "secPanelWindowBlurRepository"

    invoke-static {v1, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "qsColorCurve"

    invoke-static {v1, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 335
    const-string v2, "setFraction"

    const-string v3, "fraction"

    invoke-static {v1, v3}, Ldev/colorcc/XpHelpers;->getFloatField(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    const-string v1, "doBlur"

    sget-object v2, Ldev/colorcc/Hook;->windowType:Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    invoke-static {v0}, Ldev/colorcc/Hook;->dimWindow(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 339
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "live blur not redone: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method

.method static remake(Ldev/colorcc/Panel;)V
    .locals 1

    .line 1035
    sget-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;

    if-ne v0, p0, :cond_1

    invoke-virtual {p0}, Ldev/colorcc/Panel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1036
    :cond_0
    invoke-virtual {p0}, Ldev/colorcc/Panel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1038
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1039
    invoke-virtual {p0}, Ldev/colorcc/Panel;->retire()V

    .line 1040
    invoke-static {v0}, Ldev/colorcc/Hook;->place(Landroid/view/ViewGroup;)V

    .line 1041
    const-string p0, "panel made again for a new screen size"

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static samsungLive()Z
    .locals 2

    .line 133
    sget-object v0, Ldev/colorcc/Hook;->windowBinder:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-boolean v0, Ldev/colorcc/Hook;->samsungLiveSeen:Z

    if-nez v0, :cond_0

    return v1

    .line 136
    :cond_0
    sget-object v0, Ldev/colorcc/Hook;->panel:Ldev/colorcc/Panel;

    if-eqz v0, :cond_2

    .line 137
    invoke-virtual {v0}, Ldev/colorcc/Panel;->windowBlurUsable()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static sceneViewModel()Ljava/lang/Object;
    .locals 1

    .line 1176
    sget-object v0, Ldev/colorcc/Hook;->sceneViewModel:Ljava/lang/Object;

    return-object v0
.end method

.method static shadeFraction(F)F
    .locals 2

    .line 1051
    sget v0, Ldev/colorcc/Hook;->shadeFraction:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 1052
    invoke-static {v0}, Ldev/colorcc/Logic;->clamp(F)F

    move-result p0

    :cond_0
    return p0
.end method

.method static showShadeBlur(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 299
    sget-object v0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    .line 300
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    .line 301
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 302
    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eq v2, v0, :cond_1

    goto :goto_0

    .line 303
    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 304
    sget v2, Ldev/colorcc/Hook;->themeLogs:I

    const/4 v3, 0x1

    if-lez v2, :cond_2

    .line 305
    sget v2, Ldev/colorcc/Hook;->themeLogs:I

    sub-int/2addr v2, v3

    sput v2, Ldev/colorcc/Hook;->themeLogs:I

    .line 306
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "after light or dark switched, ColorCC\'s picture: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ldev/colorcc/Hook;->describe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    :cond_2
    const/high16 p0, 0x437f0000    # 255.0f

    .line 309
    sget v2, Ldev/colorcc/Hook;->shadeBlurWanted:F

    mul-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 310
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 311
    sput-object v0, Ldev/colorcc/Hook;->shadeBlur:Landroid/graphics/drawable/Drawable;

    .line 312
    sput-boolean v3, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    :cond_3
    :goto_0
    return-void
.end method

.method static slideDirection()Ljava/lang/String;
    .locals 3

    .line 1150
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1153
    :cond_0
    :try_start_0
    const-string v2, "panelSlideEventHandler"

    invoke-static {v0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    .line 1154
    :cond_1
    const-string v2, "direction"

    invoke-static {v0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    return-object v1

    .line 1155
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    return-object v1
.end method

.method static slidingDown()Z
    .locals 2

    .line 1145
    const-string v0, "DOWN"

    invoke-static {}, Ldev/colorcc/Hook;->slideDirection()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static splitEnabled()Z
    .locals 4

    .line 1045
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1046
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "isEnabled"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/colorcc/XpHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method static splitField(Ljava/lang/String;)I
    .locals 2

    .line 1134
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 1137
    :cond_0
    :try_start_0
    invoke-static {v0, p0}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v1
.end method

.method private static splitFieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2

    .line 1070
    sget-object v0, Ldev/colorcc/Hook;->STATE_FIELDS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    .line 1072
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, p1}, Ldev/colorcc/XpHelpers;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 1073
    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :cond_0
    return-object v1
.end method

.method static splitHeading()I
    .locals 1

    const/high16 v0, 0x3f000000    # 0.5f

    .line 1088
    invoke-static {v0}, Ldev/colorcc/Hook;->splitHeading(F)I

    move-result v0

    return v0
.end method

.method static splitHeading(F)I
    .locals 3

    .line 1093
    sget-object v0, Ldev/colorcc/Hook;->splitHelper:Ljava/lang/Object;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 1096
    :cond_0
    :try_start_0
    const-string v2, "draggedFraction"

    invoke-static {v0, v2}, Ldev/colorcc/Hook;->splitFieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    cmpl-float p0, v2, p0

    if-ltz p0, :cond_1

    .line 1097
    const-string p0, "stateToChange"

    goto :goto_0

    :cond_1
    const-string p0, "stateOnDown"

    :goto_0
    invoke-static {v0, p0}, Ldev/colorcc/Hook;->stateField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v1
.end method

.method static staleShadeBlur()V
    .locals 1

    const/4 v0, 0x0

    .line 268
    sput-boolean v0, Ldev/colorcc/Hook;->shadeBlurFresh:Z

    .line 269
    sget v0, Ldev/colorcc/Hook;->shadeBlurWanted:F

    invoke-static {v0}, Ldev/colorcc/Hook;->fadeShadeBlur(F)V

    return-void
.end method

.method private static stateField(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1079
    invoke-static {p0, p1}, Ldev/colorcc/Hook;->splitFieldOf(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static windowBlurBlocked()Z
    .locals 4

    .line 142
    sget-object v0, Ldev/colorcc/Hook;->windowBinder:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 145
    :cond_0
    :try_start_0
    const-string v2, "secPanelWindowBlurInteractor"

    invoke-static {v0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "shouldBlockWindowBlur"

    invoke-static {v0, v2}, Ldev/colorcc/XpHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getValue"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/colorcc/XpHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 147
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method private static writeCrashes(I)V
    .locals 2

    .line 1195
    :try_start_0
    sget-object v0, Ldev/colorcc/Hook;->CRASHES:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1196
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {v0, p0, v1}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 1198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "crash count not saved: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/colorcc/Hook;->log(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
