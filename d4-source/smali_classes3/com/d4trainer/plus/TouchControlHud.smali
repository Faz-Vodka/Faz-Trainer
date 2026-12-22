.class public final Lcom/d4trainer/plus/TouchControlHud;
.super Ljava/lang/Object;
.source "TouchControlHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/TouchControlHud$VirtualStick;,
        Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;,
        Lcom/d4trainer/plus/TouchControlHud$CrosshairView;,
        Lcom/d4trainer/plus/TouchControlHud$StickListener;,
        Lcom/d4trainer/plus/TouchControlHud$BitSupplier;,
        Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;
    }
.end annotation


# static fields
.field public static final MODE_FORGEGUN:I = 0x6

.field public static final MODE_FREECAM:I = 0x1

.field public static final MODE_GRAVGUN:I = 0x5

.field public static final MODE_NOCLIP:I = 0x2

.field public static final MODE_NONE:I = 0x0

.field public static final MODE_SPOONER:I = 0x4

.field public static final MODE_VEHFLY:I = 0x3

.field private static final SPEED_LABELS:[Ljava/lang/String;

.field private static final SPEED_PRESETS:[F

.field private static sInstance:Lcom/d4trainer/plus/TouchControlHud;

.field private static sToggleFieldResolved:Z

.field private static sToggleViewField:Ljava/lang/reflect/Field;


# instance fields
.field private attached:Z

.field private camObjChip:Landroid/widget/TextView;

.field private crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

.field private final ctx:Landroid/content/Context;

.field private final deathWatchTask:Ljava/lang/Runnable;

.field private final handler:Landroid/os/Handler;

.field private hiddenForApp:Z

.field private hiddenForMenu:Z

.field private final hideHintTask:Ljava/lang/Runnable;

.field private hintView:Landroid/view/View;

.field private final host:Lc/v;

.field private lastTouchAbortSeq:I

.field private leftView:Landroid/view/View;

.field private lookPad:Landroid/view/View;

.field private volatile lx:F

.field private volatile ly:F

.field private final mode:I

.field private moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

.field private volatile mx:F

.field private volatile my:F

.field private volatile mz:F

.field private final onExitCallback:Ljava/lang/Runnable;

.field private reticleView:Landroid/view/View;

.field private rightView:Landroid/view/View;

.field private volatile speed:F

.field private speedChip:Landroid/widget/TextView;

.field private volatile speedIdx:I

.field private spnGrabBtn:Landroid/widget/TextView;

.field private spnPrecBtnA:Landroid/widget/TextView;

.field private spnPrecBtnB:Landroid/widget/TextView;

.field private spoonerObjMode:Z

.field private final streamTick:Ljava/lang/Runnable;

.field private volatile streaming:Z

.field private final tmpLoc:[I

.field private topBar:Landroid/view/View;

.field private windowsHidden:Z

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetattached(Lcom/d4trainer/plus/TouchControlHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lcom/d4trainer/plus/TouchControlHud;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcom/d4trainer/plus/TouchControlHud;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethiddenForApp(Lcom/d4trainer/plus/TouchControlHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethiddenForMenu(Lcom/d4trainer/plus/TouchControlHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcom/d4trainer/plus/TouchControlHud;)Lc/v;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastTouchAbortSeq(Lcom/d4trainer/plus/TouchControlHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->lastTouchAbortSeq:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlx(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->lx:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetly(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->ly:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmx(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->mx:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmy(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->my:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmz(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->mz:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetonExitCallback(Lcom/d4trainer/plus/TouchControlHud;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/TouchControlHud;->onExitCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetspeed(Lcom/d4trainer/plus/TouchControlHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->speed:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedChip(Lcom/d4trainer/plus/TouchControlHud;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/TouchControlHud;->speedChip:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedIdx(Lcom/d4trainer/plus/TouchControlHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TouchControlHud;->speedIdx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspoonerObjMode(Lcom/d4trainer/plus/TouchControlHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputlastTouchAbortSeq(Lcom/d4trainer/plus/TouchControlHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->lastTouchAbortSeq:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmx(Lcom/d4trainer/plus/TouchControlHud;F)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->mx:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmy(Lcom/d4trainer/plus/TouchControlHud;F)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->my:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmz(Lcom/d4trainer/plus/TouchControlHud;F)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->mz:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputspeed(Lcom/d4trainer/plus/TouchControlHud;F)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->speed:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputspeedIdx(Lcom/d4trainer/plus/TouchControlHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud;->speedIdx:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputspoonerObjMode(Lcom/d4trainer/plus/TouchControlHud;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstreaming(Lcom/d4trainer/plus/TouchControlHud;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfireAction(Lcom/d4trainer/plus/TouchControlHud;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/TouchControlHud;->fireAction(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideSwipeHint(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->hideSwipeHint()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misTapOnFloatingOrb(Lcom/d4trainer/plus/TouchControlHud;FF)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d4trainer/plus/TouchControlHud;->isTapOnFloatingOrb(FF)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnudgeStream(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->nudgeStream()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshSpoonerSubmodeUi(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->refreshSpoonerSubmodeUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHiddenForApp(Lcom/d4trainer/plus/TouchControlHud;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/TouchControlHud;->setHiddenForApp(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHiddenForMenu(Lcom/d4trainer/plus/TouchControlHud;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/TouchControlHud;->setHiddenForMenu(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleTrainerMenu(Lcom/d4trainer/plus/TouchControlHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->toggleTrainerMenu()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetSPEED_LABELS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->SPEED_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSPEED_PRESETS()[F
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->SPEED_PRESETS:[F

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsInstance()Lcom/d4trainer/plus/TouchControlHud;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/TouchControlHud;->SPEED_PRESETS:[F

    const-string v0, "2x"

    const-string v1, "4x"

    const-string v2, "0.5x"

    const-string v3, "1x"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TouchControlHud;->SPEED_LABELS:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/TouchControlHud;->sToggleFieldResolved:Z

    return-void

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x40000000    # 2.0f
        0x40800000    # 4.0f
    .end array-data
.end method

.method private constructor <init>(Lc/v;ILjava/lang/Runnable;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->windowsHidden:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->mx:F

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->my:F

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->mz:F

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->lx:F

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ly:F

    const/4 v1, 0x1

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->speedIdx:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/d4trainer/plus/TouchControlHud;->speed:F

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lastTouchAbortSeq:I

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud$1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TouchControlHud$1;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->streamTick:Ljava/lang/Runnable;

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud$2;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TouchControlHud$2;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hideHintTask:Ljava/lang/Runnable;

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud$3;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TouchControlHud$3;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->deathWatchTask:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lc/v;->b:Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iput p2, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    iput-object p3, p0, Lcom/d4trainer/plus/TouchControlHud;->onExitCallback:Ljava/lang/Runnable;

    return-void
.end method

.method private static applyCutout(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    nop

    const/4 v0, 0x1

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    return-void
.end method

.method private attach()V
    .locals 12

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_8

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    nop

    nop

    nop

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x4

    const/16 v6, 0x7f6

    const v7, 0x800128

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-gt v0, v2, :cond_1

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v3}, Lcom/d4trainer/plus/TouchControlHud$SwipeLookPad;-><init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lookPad:Landroid/view/View;

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x1

    const/4 v8, -0x3

    const/4 v4, -0x1

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    move v9, v7

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->lookPad:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    move v9, v7

    :goto_0
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-ne v0, v2, :cond_2

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->reticleView:Landroid/view/View;

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v7, 0x118

    const/4 v8, -0x3

    move v5, v4

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x11

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_1
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->reticleView:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildTopBar()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->topBar:Landroid/view/View;

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x2

    const/4 v8, -0x3

    const/4 v4, -0x2

    move v7, v9

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x31

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_2
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->topBar:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :goto_2
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v10, 0x41900000    # 18.0f

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-gt v0, v2, :cond_3

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildLeftControls()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->leftView:Landroid/view/View;

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x2

    const/4 v8, -0x3

    const/4 v4, -0x2

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    move v11, v7

    const v0, 0x800053

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_3
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->leftView:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :goto_3
    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildSwipeHint()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v7, 0x118

    const/4 v8, -0x3

    const/4 v4, -0x2

    const/4 v5, -0x2

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x51

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_4
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    :goto_4
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->hideHintTask:Ljava/lang/Runnable;

    const-wide/16 v4, 0xaf0

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5

    :cond_3
    move v11, v7

    :goto_5
    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildRightControlsForMode()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    if-eqz v0, :cond_4

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/4 v5, -0x2

    const/4 v8, -0x3

    const/4 v4, -0x2

    move v7, v11

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x800055

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v3}, Lcom/d4trainer/plus/TouchControlHud;->applyCutout(Landroid/view/WindowManager$LayoutParams;)V

    :try_start_5
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    invoke-interface {v0, v4, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :cond_4
    :goto_6
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-eq v0, v1, :cond_5

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-eq v0, v2, :cond_5

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    :cond_5
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    goto :goto_7

    :cond_6
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    :goto_7
    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->readTouchAbortSeq(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lastTouchAbortSeq:I

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->deathWatchTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->deathWatchTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    return-void

    :cond_8
    :goto_8
    return-void
.end method

.method private buildForgeRightCluster()Landroid/view/View;
    .locals 14

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x800005

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v4, 0x43520000    # 210.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v6, "SNAP"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/d4trainer/plus/TouchControlHud$24;

    invoke-direct {v13, p0}, Lcom/d4trainer/plus/TouchControlHud$24;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v9, -0xf0b06

    const v10, -0x33ede7dc    # -3.8297744E7f

    const v11, 0x3cffffff    # 0.031249998f

    const/16 v12, 0x28

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-direct {p0, v5, v2}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "FREEZE"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/d4trainer/plus/TouchControlHud$25;

    invoke-direct {v13, p0}, Lcom/d4trainer/plus/TouchControlHud$25;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v9, -0xc71d39

    const v10, 0x2638e2c7

    const v11, -0x7fc71d39

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-direct {p0, v5, v2}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "DEL"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/d4trainer/plus/TouchControlHud$26;

    invoke-direct {v13, p0}, Lcom/d4trainer/plus/TouchControlHud$26;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v9, -0x9495

    const v10, 0x2eff4d4d

    const v11, -0x7700b2b3

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-direct {p0, v5, v5}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "FAR"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v6}, Lcom/d4trainer/plus/TouchControlHud;->makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v10, 0x42880000    # 68.0f

    invoke-static {v9, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v12, 0x42280000    # 42.0f

    invoke-static {v11, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v6, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "NEAR"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v6, -0x40800000    # -1.0f

    invoke-direct {p0, v1, v6}, Lcom/d4trainer/plus/TouchControlHud;->makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v9, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v10, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;

    iget-object v5, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const-string v6, "ROTATE"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v9, -0xc71d39

    invoke-direct {v1, p0, v5, v6, v9}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;-><init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/content/Context;Ljava/lang/String;I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v9, 0x43080000    # 136.0f

    invoke-static {v6, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v9, v7, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v10, 0x42b40000    # 90.0f

    invoke-static {v9, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v5, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "PICK / DROP"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Lcom/d4trainer/plus/TouchControlHud$27;

    invoke-direct {v12, p0}, Lcom/d4trainer/plus/TouchControlHud$27;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v9, -0xc71d39

    const/16 v10, 0xd2

    const/16 v11, 0x30

    invoke-direct/range {v7 .. v12}, Lcom/d4trainer/plus/TouchControlHud;->makeHeroPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildGravGunRightCluster()Landroid/view/View;
    .locals 14

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x43460000    # 198.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "PULL"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$20;

    invoke-direct {v6, p0}, Lcom/d4trainer/plus/TouchControlHud$20;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v7, -0xd0904

    const/16 v8, 0x2e

    invoke-direct {p0, v5, v7, v8, v6}, Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "PUSH"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$21;

    invoke-direct {v6, p0}, Lcom/d4trainer/plus/TouchControlHud$21;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    invoke-direct {p0, v5, v7, v8, v6}, Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v4}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "THROW"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/d4trainer/plus/TouchControlHud$22;

    invoke-direct {v13, p0}, Lcom/d4trainer/plus/TouchControlHud$22;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v9, -0x94a9

    const v10, 0x30ff6b57

    const v11, -0x660094a9

    const/16 v12, 0x34

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "GRAB"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lcom/d4trainer/plus/TouchControlHud$23;

    invoke-direct {v13, p0}, Lcom/d4trainer/plus/TouchControlHud$23;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const/16 v9, -0x4db3

    const v10, 0x30ffb24d

    const v11, -0x66004db3

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v4, v4}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildLeftControls()Landroid/view/View;
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v3, 0x4

    if-eq v2, v3, :cond_1

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-ne v2, v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "MOVE"

    goto :goto_1

    :cond_1
    :goto_0
    const-string v2, "FLY"

    :goto_1
    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$10;

    invoke-direct {v6, p0}, Lcom/d4trainer/plus/TouchControlHud$10;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v7, -0x1f994d01

    invoke-direct {v3, v5, v2, v7, v6}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/d4trainer/plus/TouchControlHud$StickListener;)V

    iput-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x43040000    # 132.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v1, "\u25b2"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v3}, Lcom/d4trainer/plus/TouchControlHud;->makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v6, 0x42580000    # 54.0f

    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {v7, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u25bc"

    const/high16 v3, -0x40800000    # -1.0f

    invoke-direct {p0, v1, v3}, Lcom/d4trainer/plus/TouchControlHud;->makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v4, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v5, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildRightControlsForMode()Landroid/view/View;
    .locals 7

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "TP HERE"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$11;

    invoke-direct {v6, p0}, Lcom/d4trainer/plus/TouchControlHud$11;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v3, -0x994d01

    const/16 v4, 0x76

    const/16 v5, 0x34

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/d4trainer/plus/TouchControlHud;->makeHeroPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0

    :cond_0
    move-object v1, p0

    iget v0, v1, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    const-string v0, "FLIP"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$12;

    invoke-direct {v6, p0}, Lcom/d4trainer/plus/TouchControlHud$12;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v3, -0x994d01

    const/16 v4, 0x64

    const/16 v5, 0x34

    invoke-direct/range {v1 .. v6}, Lcom/d4trainer/plus/TouchControlHud;->makeHeroPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0

    :cond_1
    iget v0, v1, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildSpoonerRightCluster()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_2
    iget v0, v1, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_3

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildGravGunRightCluster()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_3
    iget v0, v1, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_4

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->buildForgeRightCluster()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method private buildSpoonerRightCluster()Landroid/view/View;
    .locals 14

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x434e0000    # 206.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "CLONE"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lcom/d4trainer/plus/TouchControlHud$13;

    invoke-direct {v12, p0}, Lcom/d4trainer/plus/TouchControlHud$13;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v8, -0xf0b06

    const v9, -0x33ede7dc    # -3.8297744E7f

    const v10, 0x3cffffff    # 0.031249998f

    const/16 v11, 0x28

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "DROP"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lcom/d4trainer/plus/TouchControlHud$14;

    invoke-direct {v12, p0}, Lcom/d4trainer/plus/TouchControlHud$14;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    invoke-direct/range {v6 .. v12}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "DEL"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lcom/d4trainer/plus/TouchControlHud$15;

    invoke-direct {v12, p0}, Lcom/d4trainer/plus/TouchControlHud$15;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v8, -0x9495

    const v9, 0x2eff4d4d

    const v10, -0x7700b2b3

    invoke-direct/range {v6 .. v12}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {p0, v4, v4}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v6, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "NEAR"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/d4trainer/plus/TouchControlHud$16;

    invoke-direct {v7, p0}, Lcom/d4trainer/plus/TouchControlHud$16;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v8, -0x150e05

    const/16 v9, 0x2a

    invoke-direct {p0, v5, v8, v9, v7}, Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v6, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnA:Landroid/widget/TextView;

    const-string v5, "FAR"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/d4trainer/plus/TouchControlHud$17;

    invoke-direct {v7, p0}, Lcom/d4trainer/plus/TouchControlHud$17;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    invoke-direct {p0, v5, v8, v9, v7}, Lcom/d4trainer/plus/TouchControlHud;->makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v6, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnB:Landroid/widget/TextView;

    const-string v5, "LOCK"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lcom/d4trainer/plus/TouchControlHud$18;

    invoke-direct {v12, p0}, Lcom/d4trainer/plus/TouchControlHud$18;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v8, -0xc71d39

    const v9, 0x2638e2c7

    const v10, -0x7fc71d39

    const/16 v11, 0x2a

    invoke-direct/range {v6 .. v12}, Lcom/d4trainer/plus/TouchControlHud;->makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    iget-object v7, v6, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnA:Landroid/widget/TextView;

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v6, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnB:Landroid/widget/TextView;

    invoke-direct {p0, v4, v1}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v4, v4}, Lcom/d4trainer/plus/TouchControlHud;->weightLp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "GRAB / CARRY"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v11, Lcom/d4trainer/plus/TouchControlHud$19;

    invoke-direct {v11, p0}, Lcom/d4trainer/plus/TouchControlHud$19;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v8, -0x994d01

    const/16 v9, 0xce

    const/16 v10, 0x32

    invoke-direct/range {v6 .. v11}, Lcom/d4trainer/plus/TouchControlHud;->makeHeroPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/d4trainer/plus/TouchControlHud;->spnGrabBtn:Landroid/widget/TextView;

    iget-object v1, v6, Lcom/d4trainer/plus/TouchControlHud;->spnGrabBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildSwipeHint()Landroid/view/View;
    .locals 5

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "Swipe screen to look"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x27150d01

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v2, 0x33ffffff

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0x57f4f0e8

    invoke-static {v1, v4, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private buildTopBar()Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v3, 0x30ffffff

    const/high16 v5, 0x41d00000    # 26.0f

    const v6, -0x17f5f1ea

    invoke-static {v2, v6, v3, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherLowMem;->isLowMemoryEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    :cond_0
    nop

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const v3, -0xc71d39

    const v5, -0x994d01

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    const-string v2, "GRAVITY GUN"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x4db3

    goto :goto_0

    :pswitch_1
    const-string v2, "FORGE GUN"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :pswitch_2
    const-string v2, "SPOONER"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :pswitch_3
    const-string v2, "VEH FLY"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move v3, v5

    goto :goto_0

    :pswitch_4
    const-string v2, "NO-CLIP"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move v3, v5

    goto :goto_0

    :pswitch_5
    const-string v2, "FREECAM"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move v3, v5

    :goto_0
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v2, "sans-serif-medium"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v6, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v6, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v5, v2, v1, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v2, 0x4

    if-lt v1, v3, :cond_1

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-gt v1, v2, :cond_1

    sget-object v1, Lcom/d4trainer/plus/TouchControlHud;->SPEED_LABELS:[Ljava/lang/String;

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud;->speedIdx:I

    aget-object v5, v1, v3

    new-instance v9, Lcom/d4trainer/plus/TouchControlHud$6;

    invoke-direct {v9, p0}, Lcom/d4trainer/plus/TouchControlHud$6;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v6, -0xd0904

    const v7, -0x33e9e1d4    # -3.9352496E7f

    const v8, 0x40ffffff    # 7.9999995f

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/d4trainer/plus/TouchControlHud;->makeTopPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    move-object v3, v4

    iput-object v1, v3, Lcom/d4trainer/plus/TouchControlHud;->speedChip:Landroid/widget/TextView;

    iget-object v1, v3, Lcom/d4trainer/plus/TouchControlHud;->speedChip:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_1
    move-object v3, p0

    :goto_1
    iget v1, v3, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    if-ne v1, v2, :cond_2

    const-string v1, "CAM"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcom/d4trainer/plus/TouchControlHud$7;

    invoke-direct {v8, p0}, Lcom/d4trainer/plus/TouchControlHud$7;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v5, -0x994d01

    const v6, 0x3366b2ff

    const v7, -0x66994d01

    invoke-direct/range {v3 .. v8}, Lcom/d4trainer/plus/TouchControlHud;->makeTopPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v3, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    iget-object v1, v3, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    const-string v1, "MENU"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcom/d4trainer/plus/TouchControlHud$8;

    invoke-direct {v8, p0}, Lcom/d4trainer/plus/TouchControlHud$8;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const v5, -0x150e05

    const v6, -0x33e9e1d4    # -3.9352496E7f

    const v7, 0x40ffffff    # 7.9999995f

    invoke-direct/range {v3 .. v8}, Lcom/d4trainer/plus/TouchControlHud;->makeTopPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Lcom/d4trainer/plus/TouchControlHud$9;

    invoke-direct {v8, p0}, Lcom/d4trainer/plus/TouchControlHud$9;-><init>(Lcom/d4trainer/plus/TouchControlHud;)V

    const-string v4, "\u2715"

    const v5, -0x9495

    const v6, 0x30ff4d4d

    const v7, -0x6600b2b3

    invoke-direct/range {v3 .. v8}, Lcom/d4trainer/plus/TouchControlHud;->makeTopPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private detach()V
    .locals 10

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->windowsHidden:Z

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->leftView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->topBar:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->reticleView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lookPad:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->leftView:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->topBar:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->reticleView:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->lookPad:Landroid/view/View;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    iput-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    return-void
.end method

.method public static dismiss()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    const/4 v1, 0x0

    sput-object v1, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/d4trainer/plus/TouchControlHud;->detach()V

    :cond_0
    return-void
.end method

.method public static exitActiveMode()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/d4trainer/plus/TouchControlHud;->onExitCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->dismiss()V

    :cond_1
    return-void
.end method

.method private fireAction(I)V
    .locals 9

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud;->mx:F

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud;->my:F

    iget v4, p0, Lcom/d4trainer/plus/TouchControlHud;->mz:F

    iget v5, p0, Lcom/d4trainer/plus/TouchControlHud;->lx:F

    iget v6, p0, Lcom/d4trainer/plus/TouchControlHud;->ly:F

    iget v7, p0, Lcom/d4trainer/plus/TouchControlHud;->speed:F

    move v8, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    return-void
.end method

.method public static getActiveMode()I
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-eqz v1, :cond_0

    iget v0, v0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hideSwipeHint()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/TouchControlHud;->removeSafe(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public static isShowing()Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isTapOnFloatingOrb(FF)Z
    .locals 6

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    sget-boolean v0, Lcom/d4trainer/plus/TouchControlHud;->sToggleFieldResolved:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    sput-boolean v2, Lcom/d4trainer/plus/TouchControlHud;->sToggleFieldResolved:Z

    const-class v0, Lcom/d4trainer/overlay/TrainerOverlayService;

    const-string v3, "toggleView"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sput-object v0, Lcom/d4trainer/plus/TouchControlHud;->sToggleViewField:Ljava/lang/reflect/Field;

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sToggleViewField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_2

    return v1

    :cond_2
    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sToggleViewField:Ljava/lang/reflect/Field;

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v3, v3, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Landroid/view/View;

    if-nez v3, :cond_3

    return v1

    :cond_3
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-gtz v3, :cond_4

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    aget v4, v4, v1

    sub-int/2addr v4, v3

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-ltz v4, :cond_5

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    aget v4, v4, v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v4, v3

    int-to-float v4, v4

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_5

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    aget p1, p1, v2

    sub-int/2addr p1, v3

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_5

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->tmpLoc:[I

    aget p1, p1, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/2addr p1, v0

    add-int/2addr p1, v3

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_5

    move v1, v2

    goto :goto_0

    :cond_5
    nop

    :goto_0
    return v1

    :cond_6
    :goto_1
    return v1

    :catchall_0
    move-exception p1

    return v1

    :cond_7
    :goto_2
    return v1
.end method

.method private makeDynamicHoldActionBtn(Ljava/lang/String;IILcom/d4trainer/plus/TouchControlHud$BitSupplier;)Landroid/widget/TextView;
    .locals 8

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string p2, "sans-serif-medium"

    invoke-static {p2, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    int-to-float p2, p3

    invoke-static {p1, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const p2, -0x33ede7dc    # -3.8297744E7f

    const p3, 0x40ffffff    # 7.9999995f

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, p2, p3, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const p2, -0x1de1caac

    const p3, -0x22994d01

    invoke-static {p1, p2, p3, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Lcom/d4trainer/plus/TouchControlHud$29;

    invoke-direct {v6, p0, p4}, Lcom/d4trainer/plus/TouchControlHud$29;-><init>(Lcom/d4trainer/plus/TouchControlHud;Lcom/d4trainer/plus/TouchControlHud$BitSupplier;)V

    new-instance v2, Lcom/d4trainer/plus/TouchControlHud$30;

    move-object v3, p0

    move-object v5, p4

    invoke-direct/range {v2 .. v7}, Lcom/d4trainer/plus/TouchControlHud$30;-><init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/graphics/drawable/Drawable;Lcom/d4trainer/plus/TouchControlHud$BitSupplier;Ljava/lang/Runnable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private makeGridBtn(Ljava/lang/String;IIIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string p2, "sans-serif-medium"

    invoke-static {p2, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    int-to-float p5, p5

    invoke-static {p2, p5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinimumHeight(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 p5, 0x40800000    # 4.0f

    invoke-static {p2, p5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p2

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-static {v1, p5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p5

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 p5, 0x41800000    # 16.0f

    invoke-static {p2, p3, p4, p5}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v0, p6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeHeroPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v1, "sans-serif-medium"

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0xffffff

    and-int/2addr p2, v1

    const/high16 v1, 0x36000000

    or-int/2addr v1, p2

    const/high16 v2, -0x56000000

    or-int/2addr p2, v2

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v2, v1, p2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    int-to-float p3, p3

    invoke-static {v1, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    int-to-float p4, p4

    invoke-static {v1, p4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p4

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeHoldZBtn(Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 5

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xd0904

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v1, -0x3befe9de

    const v2, 0x48ffffff

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p1, v1, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v2, -0x1de1caac

    const v4, -0x22994d01

    invoke-static {v1, v2, v4, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lcom/d4trainer/plus/TouchControlHud$28;

    invoke-direct {v2, p0, p2, v1, p1}, Lcom/d4trainer/plus/TouchControlHud$28;-><init>(Lcom/d4trainer/plus/TouchControlHud;FLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private makeTopPill(Ljava/lang/String;IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 p2, 0x1

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-static {p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v1, 0x42100000    # 36.0f

    invoke-static {p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p1, p3, p4, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p1, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const/high16 p4, 0x40c00000    # 6.0f

    invoke-static {p3, p4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private nudgeStream()V
    .locals 2

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->streamTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->streamTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static onAppHiddenChanged(Z)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TouchControlHud;->setHiddenForApp(Z)V

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/d4trainer/plus/TouchControlHud$5;

    invoke-direct {v2, v0, p0}, Lcom/d4trainer/plus/TouchControlHud$5;-><init>(Lcom/d4trainer/plus/TouchControlHud;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static onMenuOpenChanged(Z)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TouchControlHud;->setHiddenForMenu(Z)V

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/d4trainer/plus/TouchControlHud$4;

    invoke-direct {v2, v0, p0}, Lcom/d4trainer/plus/TouchControlHud$4;-><init>(Lcom/d4trainer/plus/TouchControlHud;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private refreshSpoonerSubmodeUi()V
    .locals 5

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    const/high16 v1, 0x41900000    # 18.0f

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    const-string v2, "OBJ"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    const v2, -0xc71d39

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v3, 0x3338e2c7

    const v4, -0x66c71d39

    invoke-static {v2, v3, v4, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    const-string v2, "CAM"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    const v2, -0x994d01

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->camObjChip:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d4trainer/plus/TouchControlHud;->ctx:Landroid/content/Context;

    const v3, 0x3366b2ff

    const v4, -0x66994d01

    invoke-static {v2, v3, v4, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    if-eqz v1, :cond_2

    const-string v1, "MOVE"

    goto :goto_1

    :cond_2
    const-string v1, "FLY"

    :goto_1
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->setLabel(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->crosshair:Lcom/d4trainer/plus/TouchControlHud$CrosshairView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    if-eqz v1, :cond_4

    const v1, -0x33c71d39    # -4.8466716E7f

    goto :goto_2

    :cond_4
    const v1, -0x22994d01

    :goto_2
    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->setAccentColor(I)V

    :cond_5
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnA:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnA:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    if-eqz v1, :cond_6

    const-string v1, "\u21ba"

    goto :goto_3

    :cond_6
    const-string v1, "NEAR"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnB:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnPrecBtnB:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    if-eqz v1, :cond_8

    const-string v1, "\u21bb"

    goto :goto_4

    :cond_8
    const-string v1, "FAR"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnGrabBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->spnGrabBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->spoonerObjMode:Z

    if-eqz v1, :cond_a

    const-string v1, "SELECT"

    goto :goto_5

    :cond_a
    const-string v1, "GRAB / CARRY"

    :goto_5
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method private removeSafe(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    return-void
.end method

.method private setHiddenForApp(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->syncWindowVisibility()V

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->deathWatchTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->deathWatchTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private setHiddenForMenu(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->syncWindowVisibility()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static setVisSafe(Landroid/view/View;I)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public static show(Lc/v;ILjava/lang/Runnable;)V
    .locals 1

    if-eqz p0, :cond_6

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->dismiss()V

    new-instance v0, Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {v0, p0, p1, p2}, Lcom/d4trainer/plus/TouchControlHud;-><init>(Lc/v;ILjava/lang/Runnable;)V

    sput-object v0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    sget-object p1, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    iget-object p2, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-boolean p2, p2, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iput-boolean p2, p1, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    sget-object p1, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p1}, Lcom/d4trainer/plus/TouchControlHud;->attach()V

    iget-boolean p1, p0, Lc/v;->u:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    iget-boolean p0, p0, Lc/v;->v:Z

    if-eqz p0, :cond_2

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move p0, p2

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_4

    sget-object p0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0, p2}, Lcom/d4trainer/plus/TouchControlHud;->setHiddenForMenu(Z)V

    goto :goto_1

    :cond_4
    sget-object p0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    iget-boolean p0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    if-eqz p0, :cond_5

    sget-object p0, Lcom/d4trainer/plus/TouchControlHud;->sInstance:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0}, Lcom/d4trainer/plus/TouchControlHud;->syncWindowVisibility()V

    :cond_5
    :goto_1
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private syncWindowVisibility()V
    .locals 11

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->attached:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForMenu:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hiddenForApp:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iget-boolean v2, p0, Lcom/d4trainer/plus/TouchControlHud;->windowsHidden:Z

    if-ne v2, v0, :cond_3

    return-void

    :cond_3
    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud;->windowsHidden:Z

    if-eqz v0, :cond_4

    const/16 v2, 0x8

    goto :goto_2

    :cond_4
    move v2, v1

    :goto_2
    if-eqz v0, :cond_6

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mx:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->my:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->mz:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lx:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud;->ly:F

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud;->streaming:Z

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud;->streamTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->moveStick:Lcom/d4trainer/plus/TouchControlHud$VirtualStick;

    invoke-virtual {v0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->resetThumb()V

    :cond_5
    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud;->mode:I

    iget v9, p0, Lcom/d4trainer/plus/TouchControlHud;->speed:F

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lcom/d4trainer/plus/D4ExtClient;->sendTouch(IFFFFFFI)V

    :cond_6
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->lookPad:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->reticleView:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->topBar:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->leftView:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->rightView:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->hintView:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TouchControlHud;->setVisSafe(Landroid/view/View;I)V

    return-void
.end method

.method private toggleTrainerMenu()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-boolean v0, v0, Lc/v;->v:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    invoke-virtual {v0, v1}, Lc/v;->t(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->setMenuOpenDirect(Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    invoke-virtual {v0}, Lc/v;->g()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->k(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud;->host:Lc/v;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private weightLp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    return-object v0
.end method
