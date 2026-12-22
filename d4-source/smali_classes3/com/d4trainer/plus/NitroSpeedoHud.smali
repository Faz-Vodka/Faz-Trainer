.class public final Lcom/d4trainer/plus/NitroSpeedoHud;
.super Ljava/lang/Object;
.source "NitroSpeedoHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;,
        Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;,
        Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;,
        Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;,
        Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;
    }
.end annotation


# static fields
.field public static final CORNER_LABELS:[Ljava/lang/String;

.field public static final CTRL_HOLD:I = 0x0

.field public static final CTRL_TOUCH:I = 0x1

.field private static final DIGIT_STRINGS:[Ljava/lang/String;

.field private static final FLAG_DEAD:I = 0x8

.field private static final FLAG_FADED:I = 0x20

.field private static final FLAG_IN_VEH:I = 0x1

.field private static final FLAG_IS_DRIVER:I = 0x2

.field private static final FLAG_NITRO_ACTIVE:I = 0x10

.field private static final FLAG_PAUSED:I = 0x4

.field private static final GEAR_STRINGS:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field public static final NOS_COLOR_ARGB:[I

.field public static final NOS_COLOR_LABELS:[Ljava/lang/String;

.field public static final NOS_CTRL_LABELS:[Ljava/lang/String;

.field private static final NOS_CUSTOM:Ljava/lang/String; = "hud_nos_custom_v1"

.field public static final NOS_GP_BTN_LABELS:[Ljava/lang/String;

.field public static final NOS_GP_BTN_MASKS:[I

.field public static final NOS_LEVEL_LABELS:[Ljava/lang/String;

.field private static final OFF_CFG_SEQ:I = 0x3c

.field private static final OFF_CHARGE:I = 0x14

.field private static final OFF_FLAGS:I = 0x8

.field private static final OFF_INTENSITY:I = 0x18

.field private static final OFF_MAGIC:I = 0x0

.field private static final OFF_NITRO_CONFIG:I = 0x28

.field private static final OFF_NITRO_GP_MASK:I = 0x34

.field private static final OFF_NITRO_PRESSED:I = 0x24

.field private static final OFF_SEQ:I = 0x1c

.field private static final OFF_SPEED_KMH:I = 0xc

.field private static final OFF_SPEED_MPH:I = 0x10

.field private static final OFF_TOGGLE_ON:I = 0x30

.field private static final OFF_TOGGLE_SEQ:I = 0x2c

.field private static final OFF_TOUCH_ABORT_SEQ:I = 0x38

.field private static final OFF_VEH_ENG_PCT:I = 0x48

.field private static final OFF_VEH_GEAR:I = 0x44

.field private static final OFF_VEH_HANDLE:I = 0x4c

.field private static final OFF_VEH_RPM:I = 0x40

.field private static final OFF_WANT_TELEM:I = 0x20

.field private static final PCT_STRINGS:[Ljava/lang/String;

.field public static final POS_BOTTOM_LEFT:I = 0x2

.field public static final POS_BOTTOM_RIGHT:I = 0x3

.field public static final POS_TOP_LEFT:I = 0x1

.field public static final POS_TOP_RIGHT:I = 0x0

.field private static final PREF_LEGACY_MODE:Ljava/lang/String; = "speedo_mode"

.field private static final PREF_NOS_COLOR:Ljava/lang/String; = "nos_color"

.field private static final PREF_NOS_CTRL:Ljava/lang/String; = "nos_ctrl"

.field private static final PREF_NOS_GP_BTN:Ljava/lang/String; = "nos_gp_btn"

.field private static final PREF_NOS_LEVEL:Ljava/lang/String; = "nos_level"

.field private static final PREF_NOS_ON:Ljava/lang/String; = "nos_enabled"

.field private static final PREF_NOS_POS:Ljava/lang/String; = "nos_pos"

.field private static final PREF_SPEEDO_NUM_COL:Ljava/lang/String; = "speedo_num_color"

.field private static final PREF_SPEEDO_ON:Ljava/lang/String; = "speedo_enabled"

.field private static final PREF_SPEEDO_POS:Ljava/lang/String; = "speedo_pos"

.field private static final PREF_SPEEDO_UNIT:Ljava/lang/String; = "speedo_unit"

.field private static final PREF_SPEEDO_UNIT_COL:Ljava/lang/String; = "speedo_unit_color"

.field private static final RESYNC_INTERVAL_MS:J = 0x7d0L

.field private static final SHM_FILE:Ljava/lang/String; = "d4t_nitro_hud.shm"

.field private static final SHM_MAGIC:I = 0x44344e48

.field private static final SHM_SIZE:I = 0x60

.field public static final SPEEDO_NUM_COLOR_ARGB:[I

.field public static final SPEEDO_NUM_COLOR_LABELS:[Ljava/lang/String;

.field public static final SPEEDO_UNIT_COLOR_ARGB:[I

.field public static final SPEEDO_UNIT_COLOR_LABELS:[Ljava/lang/String;

.field public static final SPEEDO_UNIT_LABELS:[Ljava/lang/String;

.field private static final SPEED_CUSTOM:Ljava/lang/String; = "hud_speed_custom_v1"

.field private static final STALE_TIMEOUT_MS:J = 0x9c4L

.field private static sInst:Lcom/d4trainer/plus/NitroSpeedoHud;


# instance fields
.field private appHidden:Z

.field private buttonHeld:Z

.field private cfgSeq:I

.field private ctx:Landroid/content/Context;

.field private customNos:I

.field private customSpeed:I

.field private density:F

.field private editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

.field private gameDp:F

.field private gotFreshFrame:Z

.field private host:Lc/v;

.field private itemNitroColor:Le/d;

.field private itemNitroCtrl:Le/d;

.field private itemNitroGpBtn:Le/d;

.field private itemNitroLevel:Le/d;

.field private itemNitroOn:Le/d;

.field private itemNitroPos:Le/d;

.field private itemSpeedoNumCol:Le/d;

.field private itemSpeedoOn:Le/d;

.field private itemSpeedoPos:Le/d;

.field private itemSpeedoUnit:Le/d;

.field private itemSpeedoUnitCol:Le/d;

.field private lastEmbedNos:Z

.field private lastResyncMs:J

.field private lastSeq:I

.field private lastSeqAdvanceMs:J

.field private lastShowNitro:Z

.field private lastShowSpeedo:Z

.field private lastVehHandle:I

.field private nitroBarAdded:Z

.field private nitroBarLp:Landroid/view/WindowManager$LayoutParams;

.field private nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

.field private nitroBtnAdded:Z

.field private nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

.field private nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

.field private nitroColorIdx:I

.field private nitroCtrlMode:I

.field private nitroGpBtnIdx:I

.field private nitroLevel:I

.field private nitroOn:Z

.field private nitroPos:I

.field private final pollTask:Ljava/lang/Runnable;

.field private polling:Z

.field private prevSpeedKmh:I

.field private safeBottom:I

.field private safeLeft:I

.field private safeRight:I

.field private safeTop:I

.field private screenH:I

.field private screenW:I

.field private seenInitialSeq:Z

.field private sessionMaxKmh:I

.field private shm:Ljava/nio/MappedByteBuffer;

.field private speedoAdded:Z

.field private speedoLp:Landroid/view/WindowManager$LayoutParams;

.field private speedoNumColorIdx:I

.field private speedoOn:Z

.field private speedoPos:I

.field private speedoUnitColorIdx:I

.field private speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

.field private sprintCentiSec:I

.field private sprintStartMs:J

.field private final tmpBtnXy:[I

.field private final tmpRatioMode:[Ljava/lang/String;

.field private final tmpVpOut:[I

.field private toggleSeq:I

.field private unitMph:Z

.field private vpFramed:Z

.field private vpH:I

.field private vpSafeBottom:I

.field private vpSafeLeft:I

.field private vpSafeRight:I

.field private vpSafeTop:I

.field private vpW:I

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetappHidden(Lcom/d4trainer/plus/NitroSpeedoHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lcom/d4trainer/plus/NitroSpeedoHud;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/d4trainer/plus/NitroSpeedoHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgeteditor(Lcom/d4trainer/plus/NitroSpeedoHud;)Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgameDp(Lcom/d4trainer/plus/NitroSpeedoHud;)F
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnitroBtnView(Lcom/d4trainer/plus/NitroSpeedoHud;)Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetnitroColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnitroOn(Lcom/d4trainer/plus/NitroSpeedoHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnitroPos(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpolling(Lcom/d4trainer/plus/NitroSpeedoHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenH(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenW(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedoNumColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedoOn(Lcom/d4trainer/plus/NitroSpeedoHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedoPos(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspeedoUnitColorIdx(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetunitMph(Lcom/d4trainer/plus/NitroSpeedoHud;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvpSafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvpSafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvpSafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvpSafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputpolling(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsafeBottom(Lcom/d4trainer/plus/NitroSpeedoHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsafeLeft(Lcom/d4trainer/plus/NitroSpeedoHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsafeRight(Lcom/d4trainer/plus/NitroSpeedoHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsafeTop(Lcom/d4trainer/plus/NitroSpeedoHud;I)V
    .locals 0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseEditor(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->closeEditor(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeCornerLayout(Lcom/d4trainer/plus/NitroSpeedoHud;Landroid/view/WindowManager$LayoutParams;IIIZ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monNosButtonDown(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->onNosButtonDown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monNosButtonUp(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->onNosButtonUp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrelayoutCorners(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrelayoutNitroButton(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutNitroButton()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveCustom(Lcom/d4trainer/plus/NitroSpeedoHud;ZI)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->saveCustom(ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtickOnce(Lcom/d4trainer/plus/NitroSpeedoHud;)J
    .locals 2

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->tickOnce()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mupdateCustomRatioViewport(Lcom/d4trainer/plus/NitroSpeedoHud;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->updateCustomRatioViewport()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->DIGIT_STRINGS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetGEAR_STRINGS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->GEAR_STRINGS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->PCT_STRINGS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smclampInt(III)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 13

    const-string v7, "Pink"

    const-string v8, "White"

    const-string v0, "Blue"

    const-string v1, "Cyan"

    const-string v2, "Purple"

    const-string v3, "Red"

    const-string v4, "Orange"

    const-string v5, "Yellow"

    const-string v6, "Green"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_LABELS:[Ljava/lang/String;

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    const-string v0, "4 HYPER"

    const-string v1, "5 EXTREME"

    const-string v2, "1 STREET"

    const-string v3, "2 RACE"

    const-string v4, "3 OVERDRIVE"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_LEVEL_LABELS:[Ljava/lang/String;

    const-string v0, "Hold Toggle"

    const-string v1, "Touch Toggle"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_CTRL_LABELS:[Ljava/lang/String;

    const-string v9, "D-Pad Down"

    const-string v10, "Disabled"

    const-string v1, "L3"

    const-string v2, "R3"

    const-string v3, "RB"

    const-string v4, "LB"

    const-string v5, "A / Cross"

    const-string v6, "B / Circle"

    const-string v7, "X / Square"

    const-string v8, "D-Pad Up"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_LABELS:[Ljava/lang/String;

    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_MASKS:[I

    const-string v0, "Bottom Left"

    const-string v1, "Bottom Right"

    const-string v2, "Top Right"

    const-string v3, "Top Left"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->CORNER_LABELS:[Ljava/lang/String;

    const-string v0, "KM/H"

    const-string v1, "MPH"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_LABELS:[Ljava/lang/String;

    const-string v10, "Pink"

    const-string v11, "Black"

    const-string v1, "White"

    const-string v2, "Gold"

    const-string v3, "Cyan"

    const-string v4, "Blue"

    const-string v5, "Purple"

    const-string v6, "Red"

    const-string v7, "Orange"

    const-string v8, "Yellow"

    const-string v9, "Green"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_LABELS:[Ljava/lang/String;

    const/16 v0, 0xb

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    const-string v11, "Pink"

    const-string v12, "Black"

    const-string v2, "Gold"

    const-string v3, "White"

    const-string v4, "Cyan"

    const-string v5, "Blue"

    const-string v6, "Purple"

    const-string v7, "Red"

    const-string v8, "Orange"

    const-string v9, "Yellow"

    const-string v10, "Green"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_LABELS:[Ljava/lang/String;

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    const-string v9, "8"

    const-string v10, "9"

    const-string v1, "0"

    const-string v2, "1"

    const-string v3, "2"

    const-string v4, "3"

    const-string v5, "4"

    const-string v6, "5"

    const-string v7, "6"

    const-string v8, "7"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->DIGIT_STRINGS:[Ljava/lang/String;

    const/16 v0, 0x65

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->PCT_STRINGS:[Ljava/lang/String;

    const-string v11, "9"

    const-string v12, "10"

    const-string v1, "N"

    const-string v2, "R"

    const-string v3, "1"

    const-string v4, "2"

    const-string v5, "3"

    const-string v6, "4"

    const-string v7, "5"

    const-string v8, "6"

    const-string v9, "7"

    const-string v10, "8"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->GEAR_STRINGS:[Ljava/lang/String;

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->PCT_STRINGS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->PCT_STRINGS:[Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    return-void

    :array_0
    .array-data 4
        -0xe16f01
        -0xff1a01
        -0x57aa09
        -0xd5d6
        -0x8600
        -0x2a00
        -0xdd1aa5
        -0xc15b
        -0xa0701
    .end array-data

    :array_1
    .array-data 4
        0x100
        0x200
        0x20
        0x10
        0x1
        0x2
        0x4
        0x1000
        0x2000
        0x0
    .end array-data

    :array_2
    .array-data 4
        -0x1
        -0xf3bc8
        -0xff1a01
        -0xe16f01
        -0x57aa09
        -0xd5d6
        -0x8600
        -0x2a00
        -0xdd1aa5
        -0xc15b
        -0xf5f2ee
    .end array-data

    :array_3
    .array-data 4
        -0xf3bc8
        -0x1
        -0xff1a01
        -0xe16f01
        -0x57aa09
        -0xd5d6
        -0x8600
        -0x2a00
        -0xdd1aa5
        -0xc15b
        -0xf5f2ee
    .end array-data
.end method

.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    const/4 v1, 0x3

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->toggleSeq:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->cfgSeq:I

    const/16 v1, 0x780

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    const/16 v2, 0x438

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    const/high16 v3, 0x40200000    # 2.5f

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    const/high16 v3, 0x40080000    # 2.125f

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpH:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpFramed:Z

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpRatioMode:[Ljava/lang/String;

    const/16 v1, 0x8

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpBtnXy:[I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeq:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastVehHandle:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->prevSpeedKmh:I

    iput-wide v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    new-instance v1, Lcom/d4trainer/plus/NitroSpeedoHud$1;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$1;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    return-void
.end method

.method private applyOverlayStateNow()V
    .locals 3

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->removeSpeedoView()V

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureNitroViews(Z)V

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {p0, v2, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->removeNitroViews()V

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setShowNosBar(Z)V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    :cond_1
    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->syncPolling()V

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method public static attach(Lc/v;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->attachInternal(Lc/v;)V

    return-void
.end method

.method private attachCutoutListener(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/d4trainer/plus/NitroSpeedoHud$3;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$3;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    return-void

    :cond_0
    return-void
.end method

.method private attachInternal(Lc/v;)V
    .locals 4

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    iget-object v0, p1, Lc/v;->b:Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v0, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object p1, p1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-boolean p1, p1, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    move p1, v2

    :goto_1
    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->loadPrefs()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearStaleShmOutputs()V

    invoke-direct {p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->applyOverlayStateNow()V

    return-void
.end method

.method public static bindMenuItems(Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iput-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoOn:Le/d;

    iput-object p1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnit:Le/d;

    iput-object p2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoPos:Le/d;

    iput-object p3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoNumCol:Le/d;

    iput-object p4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnitCol:Le/d;

    iput-object p5, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    iput-object p6, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroLevel:Le/d;

    iput-object p7, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroColor:Le/d;

    iput-object p8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroCtrl:Le/d;

    iput-object p9, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroGpBtn:Le/d;

    iput-object p10, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroPos:Le/d;

    return-void
.end method

.method static chargeChanged(FF)Z
    .locals 2

    cmpl-float v0, p0, p1

    if-eqz v0, :cond_1

    sub-float v0, p1, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-eqz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p1, p0

    if-nez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static clampInt(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private clearHeldButton()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;

    if-eqz v1, :cond_0

    const/16 v2, 0x24

    :try_start_0
    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {v1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setPressedVisual(Z)V

    :cond_1
    return-void
.end method

.method private clearStaleShmOutputs()V
    .locals 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->toggleSeq:I

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/16 v2, 0x8

    :try_start_0
    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0xc

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x10

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x18

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/nio/MappedByteBuffer;->putFloat(IF)Ljava/nio/ByteBuffer;

    const/16 v2, 0x24

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x2c

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x30

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x40

    invoke-virtual {v1, v2, v3}, Ljava/nio/MappedByteBuffer;->putFloat(IF)Ljava/nio/ByteBuffer;

    const/16 v2, 0x44

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x48

    const/16 v3, 0x64

    invoke-virtual {v1, v2, v3}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v2, 0x4c

    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->resetSessionTelemetry()V

    return-void
.end method

.method private closeEditor(Z)V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->menu:Landroid/view/View;

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->menu:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->menu:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v2, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    if-nez p1, :cond_2

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->applyOverlayStateNow()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    :cond_2
    return-void
.end method

.method static computeAdaptiveNitroButtonXY(IIIIIIIIFFI)[I
    .locals 13

    const/4 v0, 0x2

    new-array v12, v0, [I

    move v1, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-static/range {v1 .. v12}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeAdaptiveNitroButtonXYInto(IIIIIIIIFFI[I)V

    return-object v12
.end method

.method static computeAdaptiveNitroButtonXYInto(IIIIIIIIFFI[I)V
    .locals 3

    div-int/lit8 p3, p10, 0x2

    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr p8, v0

    invoke-static {p8}, Ljava/lang/Math;->round(F)I

    move-result p8

    const/4 v0, 0x4

    invoke-static {v0, p8}, Ljava/lang/Math;->max(II)I

    move-result p8

    const/high16 v0, 0x43810000    # 258.0f

    mul-float/2addr v0, p9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, p6

    const/high16 v1, 0x42780000    # 62.0f

    mul-float/2addr v1, p9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v1, p7

    if-lez p2, :cond_0

    const/high16 v2, 0x43eb0000    # 470.0f

    mul-float/2addr v2, p9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    if-ge p2, v2, :cond_0

    const/high16 v1, 0x430a0000    # 138.0f

    mul-float/2addr v1, p9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v1, p7

    const/high16 v2, 0x432a0000    # 170.0f

    mul-float/2addr p9, v2

    invoke-static {p9}, Ljava/lang/Math;->round(F)I

    move-result p9

    div-int/lit8 p2, p2, 0x2

    invoke-static {p9, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/2addr p2, p6

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_0
    add-int/2addr p6, p8

    sub-int/2addr p0, p4

    sub-int/2addr p0, p10

    sub-int/2addr p0, p8

    invoke-static {p6, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr p7, p8

    sub-int/2addr p1, p5

    sub-int/2addr p1, p10

    sub-int/2addr p1, p8

    invoke-static {p7, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr v0, p3

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p6, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p2, 0x0

    aput p0, p11, p2

    sub-int/2addr v1, p3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p7, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p1, 0x1

    aput p0, p11, p1

    return-void
.end method

.method static computeAdaptiveViewport(IIIIIIFFLjava/lang/String;)[I
    .locals 11

    const/16 v0, 0x8

    new-array v10, v0, [I

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-static/range {v1 .. v10}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeAdaptiveViewportInto(IIIIIIFFLjava/lang/String;[I)V

    return-object v10
.end method

.method static computeAdaptiveViewportInto(IIIIIIFFLjava/lang/String;[I)V
    .locals 19

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p7

    const/16 v5, 0x140

    move/from16 v6, p0

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/16 v6, 0xf0

    move/from16 v7, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v8, p6

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const-string v9, "stretch"

    move-object/from16 v10, p8

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    const/4 v13, 0x4

    const/4 v14, 0x3

    const v15, 0x3f59999a    # 0.85f

    const/high16 v16, 0x43fa0000    # 500.0f

    const/16 v17, 0x2

    const/16 p0, 0x7

    const/4 v10, 0x1

    const/16 p1, 0x6

    const/4 v11, 0x0

    if-nez v9, :cond_4

    const/high16 v9, 0x3f000000    # 0.5f

    cmpl-float v9, v4, v9

    if-ltz v9, :cond_4

    const/high16 v9, 0x40900000    # 4.5f

    cmpg-float v9, v4, v9

    if-gtz v9, :cond_4

    if-le v5, v6, :cond_4

    invoke-static {v5, v6, v4}, Lcom/thegwchr/fuzzy/CustomRatio;->computeFittedSize(IIF)[I

    move-result-object v4

    aget v9, v4, v11

    sub-int v9, v5, v9

    div-int/lit8 v9, v9, 0x2

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    aget v18, v4, v10

    sub-int v18, v6, v18

    const/16 p6, 0x5

    div-int/lit8 v12, v18, 0x2

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-gt v9, v10, :cond_1

    if-le v12, v10, :cond_0

    goto :goto_0

    :cond_0
    move/from16 p8, v10

    goto :goto_1

    :cond_1
    :goto_0
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    aget v6, v4, v11

    move/from16 p8, v10

    aget v10, v4, p8

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    nop

    if-lez v6, :cond_2

    if-ge v6, v5, :cond_2

    int-to-float v10, v6

    int-to-float v5, v5

    div-float/2addr v10, v5

    mul-float/2addr v8, v10

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    :cond_2
    int-to-float v5, v6

    div-float/2addr v5, v8

    cmpg-float v5, v5, v16

    if-gez v5, :cond_3

    mul-float/2addr v8, v15

    :cond_3
    aget v5, v4, v11

    aput v5, p9, v11

    aget v4, v4, p8

    aput v4, p9, p8

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v17

    invoke-static {v1, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v14

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v13

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, p6

    aput p8, p9, p1

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    aput v0, p9, p0

    return-void

    :cond_4
    move/from16 p8, v10

    const/16 p6, 0x5

    :goto_1
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v8

    cmpg-float v4, v4, v16

    if-gez v4, :cond_5

    mul-float/2addr v8, v15

    :cond_5
    aput v5, p9, v11

    aput v6, p9, p8

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v17

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v14

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, v13

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p9, p6

    aput v11, p9, p1

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    aput v0, p9, p0

    return-void
.end method

.method private computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x41600000    # 14.0f

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-eqz p5, :cond_1

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    :goto_0
    const/16 v2, 0x33

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v1, :cond_2

    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    sub-int/2addr p5, v0

    invoke-static {v1, v4, p2, p5, p3}, Lcom/d4trainer/plus/NitroSpeedoHud;->positionPixel(IZIII)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    sub-int/2addr p5, v0

    invoke-static {v1, v3, p2, p5, p4}, Lcom/d4trainer/plus/NitroSpeedoHud;->positionPixel(IZIII)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p4, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    return-void

    :cond_2
    const/high16 v1, 0x40c00000    # 6.0f

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    if-eqz v5, :cond_3

    iget-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-eqz v5, :cond_3

    iget-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    if-nez v5, :cond_3

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->sharedCorner()Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v3

    goto :goto_1

    :cond_3
    move v5, v4

    :goto_1
    const/high16 v6, 0x42100000    # 36.0f

    packed-switch p2, :pswitch_data_0

    nop

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    add-int/2addr p2, v0

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    add-int/2addr v2, v0

    invoke-direct {p0, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->isFpsPillInCorner(I)Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    goto/16 :goto_2

    :pswitch_0
    nop

    const/16 v2, 0x55

    if-nez p5, :cond_4

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    invoke-static {p5, p3, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoRightInset(IIF)I

    move-result p5

    add-int/2addr p2, p5

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    invoke-static {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoBottomInset(IF)I

    move-result v0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpH:I

    sub-int/2addr v1, p4

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int/2addr p5, v0

    goto/16 :goto_3

    :cond_4
    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    const/high16 p5, 0x43620000    # 226.0f

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    mul-float/2addr v1, p5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p5

    add-int/2addr p2, p5

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    add-int/2addr p5, v0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    div-int/lit8 v1, p3, 0x2

    sub-int/2addr v0, v1

    invoke-static {p5, v0}, Ljava/lang/Math;->max(II)I

    move-result p5

    invoke-static {p2, p5}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    const/high16 v0, 0x42d80000    # 108.0f

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr p5, v0

    goto/16 :goto_3

    :pswitch_1
    nop

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    add-int/2addr p2, v0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpH:I

    int-to-float v2, v2

    const v3, 0x3e828f5c    # 0.255f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42e00000    # 112.0f

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v0, v2

    const/16 v2, 0x53

    if-eqz v5, :cond_5

    if-nez p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p5}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedHeight()I

    move-result p5

    add-int/2addr p5, v1

    add-int/2addr p5, v0

    goto :goto_3

    :cond_5
    move p5, v0

    goto :goto_3

    :pswitch_2
    nop

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    add-int/2addr p2, v0

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    add-int/2addr v7, v0

    invoke-direct {p0, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->isFpsPillInCorner(I)Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    :cond_6
    add-int v0, v7, v4

    if-eqz v5, :cond_5

    if-eqz p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {p5}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result p5

    add-int/2addr p5, v1

    add-int/2addr p5, v0

    goto :goto_3

    :cond_7
    :goto_2
    add-int v0, v2, v4

    const/16 v2, 0x35

    if-eqz v5, :cond_5

    if-eqz p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz p5, :cond_5

    iget-object p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {p5}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result p5

    add-int/2addr p5, v1

    add-int/2addr p5, v0

    :goto_3
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p5, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p4, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private computeNitroButtonLayout(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpH:I

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    iget v8, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    iget v9, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    iget-object v11, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpBtnXy:[I

    move v10, p2

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeAdaptiveNitroButtonXYInto(IIIIIIIIFFI[I)V

    const/16 p2, 0x55

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpBtnXy:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpBtnXy:[I

    const/4 v0, 0x1

    aget p2, p2, v0

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v10, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v10, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    return-void
.end method

.method private detachAll()V
    .locals 1

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->detachRuntimeOnly()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoOn:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnit:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoPos:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoNumCol:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnitCol:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroLevel:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroColor:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroCtrl:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroGpBtn:Le/d;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroPos:Le/d;

    return-void
.end method

.method private detachRuntimeOnly()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->closeEditor(Z)V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->stopPolling()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearStaleShmOutputs()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->removeSpeedoView()V

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->removeNitroViews()V

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    return-void
.end method

.method public static dismiss()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->detachAll()V

    return-void
.end method

.method public static editPosition(Z)V
    .locals 9

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-eqz v1, :cond_3

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    invoke-direct {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    invoke-direct {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->stopPolling()V

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    const/4 v2, 0x1

    :try_start_0
    new-instance v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud;Z)V

    iput-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->overlayWindowType()I

    move-result v6

    const/16 v7, 0x108

    const/4 v8, -0x3

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 p0, 0x33

    iput p0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    invoke-interface {p0, v0, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-eqz p0, :cond_1

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object p0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object p0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_1

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object p0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iput-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->menu:Landroid/view/View;

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;->menu:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-direct {v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->closeEditor(Z)V

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-eqz p0, :cond_2

    iget-object p0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    const-string v0, "Overlay unavailable"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private ensureNitroViews(Z)V
    .locals 13

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    if-nez v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    :cond_3
    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    array-length v2, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v1

    aget v1, v0, v1

    const/16 v2, 0x8

    const/4 v5, 0x0

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    if-nez p1, :cond_4

    new-instance p1, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->setVisibility(I)V

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedWidth()I

    move-result v7

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedHeight()I

    move-result v8

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->overlayWindowType()I

    move-result v9

    const/16 v10, 0x118

    const/4 v11, -0x3

    invoke-direct/range {v6 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    const-string v0, "D4T_NitroBar"

    invoke-virtual {p1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    nop

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->attachCutoutListener(Landroid/view/View;)V

    iget-object v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iget v8, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedWidth()I

    move-result v9

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedHeight()I

    move-result v10

    const/4 v11, 0x1

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V

    :try_start_0
    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v0, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iget-object v7, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v7}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v3, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iput-object v5, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iput-object v5, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iput-boolean v4, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    goto :goto_0

    :cond_4
    move-object v6, p0

    :goto_0
    iget-boolean p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    if-nez p1, :cond_5

    new-instance p1, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget-object v0, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    iget v7, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    new-instance v8, Lcom/d4trainer/plus/NitroSpeedoHud$2;

    invoke-direct {v8, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$2;-><init>(Lcom/d4trainer/plus/NitroSpeedoHud;)V

    invoke-direct {p1, v0, v7, v1, v8}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;-><init>(Landroid/content/Context;FILcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;)V

    iput-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {p1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setVisibility(I)V

    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->getFixedSize()I

    move-result v8

    nop

    new-instance v7, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->overlayWindowType()I

    move-result v10

    const/4 v12, -0x3

    const v11, 0x800128

    move v9, v8

    invoke-direct/range {v7 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v7, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    const-string v0, "D4T_NitroBtn"

    invoke-virtual {p1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    nop

    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, p1, v8}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeNitroButtonLayout(Landroid/view/WindowManager$LayoutParams;I)V

    :try_start_1
    iget-object p1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v0, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget-object v1, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v3, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    iput-object v5, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iput-object v5, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    iput-boolean v4, v6, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    :cond_5
    :goto_1
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private ensureShm()Ljava/nio/MappedByteBuffer;
    .locals 10

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    :goto_0
    const/4 v1, 0x0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "d4t_nitro_hud.shm"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v3, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x60

    cmp-long v0, v4, v6

    if-gez v0, :cond_3

    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_3
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x60

    invoke-virtual/range {v4 .. v9}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    nop

    :try_start_3
    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v4}, Ljava/nio/channels/FileChannel;->close()V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    return-object v1
.end method

.method private ensureSpeedoView()V
    .locals 12

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    array-length v2, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v1

    aget v8, v0, v1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    array-length v2, v2

    sub-int/2addr v2, v3

    invoke-static {v1, v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v1

    aget v9, v0, v1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    sget-object v2, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    array-length v2, v2

    sub-int/2addr v2, v3

    invoke-static {v1, v4, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v1

    aget v10, v0, v1

    new-instance v5, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    iget-boolean v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    iget-boolean v11, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    invoke-direct/range {v5 .. v11}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;-><init>(Landroid/content/Context;ZIIIZ)V

    iput-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setVisibility(I)V

    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedWidth()I

    move-result v6

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result v7

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->overlayWindowType()I

    move-result v8

    const/16 v9, 0x118

    const/4 v10, -0x3

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "D4T_Speedometer"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->attachCutoutListener(Landroid/view/View;)V

    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedWidth()I

    move-result v8

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result v9

    const/4 v10, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V

    :try_start_0
    iget-object v0, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v1, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iget-object v2, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v3, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iput-object v0, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    iput-boolean v4, v5, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method public static getNitroColorIndex()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    return v0
.end method

.method public static getNitroControlMode()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    return v0
.end method

.method public static getNitroGpButtonIndex()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    return v0
.end method

.method public static getNitroGpButtonLabel()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_LABELS:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_LABELS:[Ljava/lang/String;

    aget-object v0, v1, v0

    return-object v0
.end method

.method public static getNitroLevel()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    return v0
.end method

.method public static getNitroPosition()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    return v0
.end method

.method public static getSpeedoNumColorIndex()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    return v0
.end method

.method public static getSpeedoPosition()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    return v0
.end method

.method public static getSpeedoUnitColorIndex()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    return v0
.end method

.method public static getSpeedoUnitIndex()I
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget-boolean v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    return v0
.end method

.method private hideAllRuntime()V
    .locals 2

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {p0, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-direct {p0, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    return-void
.end method

.method private static inst()Lcom/d4trainer/plus/NitroSpeedoHud;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    new-instance v0, Lcom/d4trainer/plus/NitroSpeedoHud;

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    return-object v0
.end method

.method static isCustom(Z)Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    iget p0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    :goto_0
    if-ltz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private isFpsPillInCorner(I)Z
    .locals 6

    const-string v0, "TOP_RIGHT"

    const-string v1, "OFF"

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    :cond_0
    nop

    nop

    nop

    :try_start_0
    const-string v4, "hud_fps_ram"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    move v4, v3

    :goto_0
    :try_start_1
    const-string v5, "hud_clock_mode"

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v5

    move-object v5, v1

    :goto_1
    if-nez v4, :cond_2

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v5, :cond_2

    :cond_1
    return v3

    :cond_2
    :try_start_2
    const-string v1, "hud_fps_pos"

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :goto_2
    nop

    const-string v1, "TOP_LEFT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    const-string v1, "BOTTOM_LEFT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x2

    goto :goto_3

    :cond_4
    const-string v1, "BOTTOM_RIGHT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x3

    goto :goto_3

    :cond_5
    move v0, v3

    :goto_3
    if-ne v0, p1, :cond_6

    move v3, v2

    :cond_6
    return v3
.end method

.method public static isNitroEnabled()Z
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget-boolean v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    return v0
.end method

.method public static isSpeedoEnabled()Z
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iget-boolean v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    return v0
.end method

.method private loadPrefs()V
    .locals 8

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, -0x1

    :try_start_0
    const-string v2, "hud_speed_custom_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    const-string v2, "hud_nos_custom_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    :goto_0
    const-string v1, "speedo_mode"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "speedo_enabled"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    nop

    :try_start_1
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    move v2, v5

    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    if-eq v2, v4, :cond_2

    const/4 v7, 0x2

    if-ne v2, v7, :cond_1

    goto :goto_2

    :cond_1
    move v2, v5

    goto :goto_3

    :cond_2
    :goto_2
    move v2, v4

    :goto_3
    invoke-interface {v6, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_3
    invoke-interface {v6, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    :try_start_2
    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    iput-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    :goto_4
    :try_start_3
    const-string v1, "speedo_unit"

    const-string v2, "KMH"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "MPH"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v1

    iput-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    :goto_5
    const/4 v1, 0x3

    :try_start_4
    const-string v2, "speedo_pos"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2, v5, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    :goto_6
    :try_start_5
    const-string v2, "speedo_num_color"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    array-length v3, v3

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    :goto_7
    :try_start_6
    const-string v2, "speedo_unit_color"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    array-length v3, v3

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    :goto_8
    :try_start_7
    const-string v2, "nos_enabled"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception v2

    iput-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    :goto_9
    :try_start_8
    const-string v2, "nos_level"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_LEVEL_LABELS:[Ljava/lang/String;

    array-length v3, v3

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    :goto_a
    :try_start_9
    const-string v2, "nos_color"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    array-length v3, v3

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    goto :goto_b

    :catchall_8
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    :goto_b
    :try_start_a
    const-string v2, "nos_ctrl"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v4, :cond_5

    move v2, v4

    goto :goto_c

    :cond_5
    move v2, v5

    :goto_c
    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    :goto_d
    :try_start_b
    const-string v2, "nos_gp_btn"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_MASKS:[I

    array-length v3, v3

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto :goto_e

    :catchall_a
    move-exception v2

    iput v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    :goto_e
    :try_start_c
    const-string v2, "nos_pos"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0, v5, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v0

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    :goto_f
    return-void
.end method

.method public static onAppHiddenChanged(Z)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    if-ne v1, p0, :cond_1

    return-void

    :cond_1
    iput-boolean p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->closeEditor(Z)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->stopPolling()V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-direct {v0, p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {v0, p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-direct {v0, p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    goto :goto_0

    :cond_2
    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz p0, :cond_3

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    invoke-virtual {p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->updateScale(F)V

    :cond_3
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutNitroButton()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->syncPolling()V

    :goto_0
    return-void
.end method

.method public static onConfigChanged()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-eqz v0, :cond_3

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->closeEditor(Z)V

    :cond_1
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    invoke-virtual {v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->updateScale(F)V

    :cond_2
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutNitroButton()V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public static onCustomRatioChanged()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onConfigChanged()V

    return-void
.end method

.method public static onFpsHudChanged()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    return-void
.end method

.method public static onGameConnected()V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-eqz v0, :cond_5

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    :cond_1
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->b:Landroid/view/WindowManager;

    iput-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    :cond_2
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-boolean v1, v1, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    :cond_3
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->hideAllRuntime()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearStaleShmOutputs()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->refreshDisplayMetrics()V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    invoke-virtual {v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->updateScale(F)V

    :cond_4
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutNitroButton()V

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->syncPolling()V

    return-void

    :cond_5
    :goto_0
    return-void
.end method

.method private onNosButtonDown()V
    .locals 4

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    if-eqz v0, :cond_1

    const/16 v1, 0x2c

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v3

    add-int/2addr v3, v2

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->toggleSeq:I

    invoke-virtual {v0, v1, v3}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->toggleSeq:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->toggleSeq:I

    goto :goto_1

    :cond_2
    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    if-eqz v0, :cond_3

    const/16 v1, 0x24

    :try_start_1
    invoke-virtual {v0, v1, v2}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void

    :cond_5
    :goto_2
    return-void
.end method

.method private onNosButtonUp()V
    .locals 3

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;

    if-eqz v1, :cond_1

    const/16 v2, 0x24

    :try_start_0
    invoke-virtual {v1, v2, v0}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method

.method public static onSessionDisconnected()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->detachRuntimeOnly()V

    return-void
.end method

.method private overlayWindowType()I
    .locals 1

    nop

    nop

    const/16 v0, 0x7f6

    return v0
.end method

.method static packPosition(FF)I
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const v2, 0x461c4000    # 10000.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    or-int/2addr p0, p1

    return p0
.end method

.method static positionPixel(IZIII)I
    .locals 0

    if-eqz p1, :cond_0

    const p1, 0xffff

    and-int/2addr p0, p1

    goto :goto_0

    :cond_0
    ushr-int/lit8 p0, p0, 0x10

    :goto_0
    const/16 p1, 0x2710

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    const p1, 0x38d1b717    # 1.0E-4f

    mul-float/2addr p0, p1

    sub-int/2addr p3, p2

    sub-int/2addr p3, p4

    const/4 p1, 0x0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p2, p0

    return p2
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private pushConfigToNative(Z)V
    .locals 9

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->cfgSeq:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->cfgSeq:I

    if-gtz v1, :cond_0

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->cfgSeq:I

    move v1, v2

    :cond_0
    iget-boolean v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    iget-boolean v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    const/4 v4, 0x2

    goto :goto_0

    :cond_1
    move v4, v5

    :goto_0
    or-int/2addr v3, v4

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    and-int/lit8 v4, v4, 0x7

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    and-int/lit8 v6, v6, 0xf

    shl-int/lit8 v6, v6, 0x3

    or-int/2addr v4, v6

    iget-boolean v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-eqz v6, :cond_2

    const/16 v6, 0x80

    goto :goto_1

    :cond_2
    move v6, v5

    :goto_1
    or-int/2addr v4, v6

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    if-ne v6, v2, :cond_3

    const/16 v6, 0x100

    goto :goto_2

    :cond_3
    move v6, v5

    :goto_2
    or-int/2addr v4, v6

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_MASKS:[I

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    sget-object v8, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_MASKS:[I

    array-length v8, v8

    sub-int/2addr v8, v2

    invoke-static {v7, v5, v8}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    aget v2, v6, v2

    if-eqz v0, :cond_5

    const/16 v6, 0x20

    :try_start_0
    invoke-virtual {v0, v6, v3}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v3, 0x28

    invoke-virtual {v0, v3, v4}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/16 v3, 0x34

    invoke-virtual {v0, v3, v2}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-boolean v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-nez v3, :cond_4

    const/16 v3, 0x24

    invoke-virtual {v0, v3, v5}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :cond_4
    const/16 v3, 0x3c

    invoke-virtual {v0, v3, v1}, Ljava/nio/MappedByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :goto_3
    nop

    :cond_5
    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ext_hud_sync:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, ":"

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v5, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    :cond_6
    return-void
.end method

.method public static readTouchAbortSeq(Landroid/content/Context;)I
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    nop

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iput-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    :cond_0
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object p0

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iput-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_3

    return v0

    :cond_3
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    const v2, 0x44344e48

    if-eq v1, v2, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x38

    invoke-virtual {p0, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private refreshDisplayMetrics()V
    .locals 10

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    const/4 v7, 0x0

    if-eqz v6, :cond_7

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1e

    if-lt v6, v8, :cond_3

    :try_start_0
    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v6}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v9

    if-lez v9, :cond_1

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-lez v9, :cond_1

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v1

    :cond_1
    invoke-virtual {v6}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v3

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    move v2, v7

    move v3, v2

    move v4, v3

    move v5, v4

    goto :goto_0

    :catchall_0
    move-exception v6

    :goto_0
    goto :goto_2

    :cond_3
    :try_start_1
    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    if-eqz v6, :cond_6

    new-instance v8, Landroid/graphics/Point;

    invoke-direct {v8}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v6, v8}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v9, v8, Landroid/graphics/Point;->x:I

    if-lez v9, :cond_4

    iget v9, v8, Landroid/graphics/Point;->y:I

    if-lez v9, :cond_4

    iget v0, v8, Landroid/graphics/Point;->x:I

    iget v1, v8, Landroid/graphics/Point;->y:I

    :cond_4
    nop

    invoke-virtual {v6}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v3

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_5
    move v2, v7

    move v3, v2

    move v4, v3

    move v5, v4

    goto :goto_1

    :catchall_1
    move-exception v6

    :cond_6
    :goto_1
    nop

    :cond_7
    :goto_2
    const/16 v6, 0x140

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    const/16 v0, 0xf0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->updateCustomRatioViewport()V

    return-void
.end method

.method private relayoutCorners()V
    .locals 13

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedWidth()I

    move-result v4

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result v5

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V

    :try_start_0
    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v2, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iget-object v3, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    iget-boolean v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_2

    iget-object v8, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iget v9, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedWidth()I

    move-result v10

    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->getFixedHeight()I

    move-result v11

    const/4 v12, 0x1

    move-object v7, v1

    invoke-direct/range {v7 .. v12}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeCornerLayout(Landroid/view/WindowManager$LayoutParams;IIIZ)V

    :try_start_1
    iget-object v0, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v2, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iget-object v1, v1, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_2
    :goto_1
    return-void
.end method

.method private relayoutNitroButton()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {v1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->getFixedSize()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeNitroButtonLayout(Landroid/view/WindowManager$LayoutParams;I)V

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method private removeNitroViews()V
    .locals 4

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarAdded:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarLp:Landroid/view/WindowManager$LayoutParams;

    iget-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v2, :cond_1

    :try_start_1
    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-interface {v2, v3}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :cond_1
    :goto_1
    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnAdded:Z

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    iput-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnLp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method private removeSpeedoView()V
    .locals 2

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoAdded:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoLp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public static resetDefaults(Z)V
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sInst:Lcom/d4trainer/plus/NitroSpeedoHud;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    const-string v2, "speedo_enabled"

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefBoolean(Ljava/lang/String;Z)V

    const-string v2, "nos_enabled"

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefBoolean(Ljava/lang/String;Z)V

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-nez p0, :cond_3

    const/4 v4, -0x1

    invoke-direct {v0, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->saveCustom(ZI)V

    invoke-direct {v0, v2, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->saveCustom(ZI)V

    iput-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    iput v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    iput v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    const-string v4, "speedo_unit"

    const-string v5, "KMH"

    invoke-direct {v0, v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "speedo_pos"

    invoke-direct {v0, v4, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "speedo_num_color"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "speedo_unit_color"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "nos_level"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "nos_color"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "nos_ctrl"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "nos_gp_btn"

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    const-string v4, "nos_pos"

    invoke-direct {v0, v4, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    sget-object v5, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setNumColor(I)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    sget-object v5, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setUnitColor(I)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    sget-object v5, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setNitroColor(I)V

    :cond_1
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    sget-object v5, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->setAccentColor(I)V

    :cond_2
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    sget-object v5, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setAccentColor(I)V

    :cond_3
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoOn:Le/d;

    if-eqz v4, :cond_4

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoOn:Le/d;

    invoke-virtual {v4, v1, v1}, Le/d;->b(ZZ)V

    :cond_4
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    if-eqz v4, :cond_5

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    invoke-virtual {v4, v1, v1}, Le/d;->b(ZZ)V

    :cond_5
    if-nez p0, :cond_e

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnit:Le/d;

    if-eqz p0, :cond_6

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnit:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_6
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoPos:Le/d;

    if-eqz p0, :cond_7

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoPos:Le/d;

    invoke-virtual {p0, v3, v1}, Le/d;->d(IZ)V

    :cond_7
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoNumCol:Le/d;

    if-eqz p0, :cond_8

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoNumCol:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_8
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnitCol:Le/d;

    if-eqz p0, :cond_9

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemSpeedoUnitCol:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_9
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroLevel:Le/d;

    if-eqz p0, :cond_a

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroLevel:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_a
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroColor:Le/d;

    if-eqz p0, :cond_b

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroColor:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_b
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroCtrl:Le/d;

    if-eqz p0, :cond_c

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroCtrl:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_c
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroGpBtn:Le/d;

    if-eqz p0, :cond_d

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroGpBtn:Le/d;

    invoke-virtual {p0, v1, v1}, Le/d;->d(IZ)V

    :cond_d
    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroPos:Le/d;

    if-eqz p0, :cond_e

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroPos:Le/d;

    invoke-virtual {p0, v3, v1}, Le/d;->d(IZ)V

    :cond_e
    invoke-direct {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->applyOverlayStateNow()V

    return-void
.end method

.method private resetSessionTelemetry()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastVehHandle:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->prevSpeedKmh:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    return-void
.end method

.method static rpmChanged(FF)Z
    .locals 3

    const/high16 v0, 0x41800000    # 16.0f

    mul-float v1, p0, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x1

    if-ne v1, v0, :cond_3

    const v0, 0x3f5eb852    # 0.87f

    cmpl-float p0, p0, v0

    const/4 v1, 0x0

    if-ltz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    if-eq p0, p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v1

    :cond_3
    :goto_2
    return v2
.end method

.method private saveCustom(ZI)V
    .locals 0

    if-eqz p1, :cond_0

    iput p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    goto :goto_0

    :cond_0
    iput p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    :goto_0
    if-eqz p1, :cond_1

    const-string p1, "hud_nos_custom_v1"

    goto :goto_1

    :cond_1
    const-string p1, "hud_speed_custom_v1"

    :goto_1
    invoke-direct {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method private savePrefBoolean(Ljava/lang/String;Z)V
    .locals 1

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private savePrefInt(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private savePrefString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method public static setNitroColor(I)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {p0, v3, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroColorIdx:I

    const-string v1, "nos_color"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_ARGB:[I

    aget p0, v1, p0

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setNitroColor(I)V

    :cond_0
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->setAccentColor(I)V

    :cond_1
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setAccentColor(I)V

    :cond_2
    invoke-direct {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    return-void
.end method

.method public static setNitroControlMode(I)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    const-string v2, "nos_ctrl"

    invoke-direct {v0, v2, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    return-void
.end method

.method public static setNitroEnabled(Z)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iput-boolean p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-nez p0, :cond_0

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    :cond_0
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->itemNitroOn:Le/d;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Le/d;->b(ZZ)V

    :cond_1
    const-string v1, "nos_enabled"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefBoolean(Ljava/lang/String;Z)V

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->applyOverlayStateNow()V

    return-void
.end method

.method public static setNitroGpButtonIndex(I)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_MASKS:[I

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {p0, v3, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroGpBtnIdx:I

    const-string v1, "nos_gp_btn"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    invoke-direct {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    return-void
.end method

.method public static setNitroLevel(I)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_LEVEL_LABELS:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {p0, v3, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroLevel:I

    const-string v1, "nos_level"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    invoke-direct {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    return-void
.end method

.method public static setNitroPosition(I)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {p0, v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->saveCustom(ZI)V

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    const-string v1, "nos_pos"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->syncEmbeddedNosModeNow()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    return-void
.end method

.method public static setSpeedoEnabled(Z)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    iput-boolean p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    const-string v1, "speedo_enabled"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefBoolean(Ljava/lang/String;Z)V

    const/4 p0, 0x1

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->applyOverlayStateNow()V

    return-void
.end method

.method public static setSpeedoNumColor(I)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoNumColorIdx:I

    const-string v1, "speedo_num_color"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_ARGB:[I

    aget p0, v1, p0

    invoke-virtual {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setNumColor(I)V

    :cond_0
    return-void
.end method

.method public static setSpeedoPosition(I)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    const/4 v1, -0x1

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->saveCustom(ZI)V

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    const-string v1, "speedo_pos"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->syncEmbeddedNosModeNow()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    return-void
.end method

.method public static setSpeedoUnit(I)V
    .locals 5

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    if-eqz v2, :cond_1

    const-string p0, "MPH"

    goto :goto_1

    :cond_1
    const-string p0, "KMH"

    :goto_1
    const-string v3, "speedo_unit"

    invoke-direct {v0, v3, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz p0, :cond_5

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {p0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setUnitMph(Z)V

    iget-object p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->shm:Ljava/nio/MappedByteBuffer;

    if-eqz p0, :cond_4

    invoke-virtual {p0, v1}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v3

    const v4, 0x44344e48

    if-ne v3, v4, :cond_4

    if-eqz v2, :cond_2

    const/16 v3, 0x10

    goto :goto_2

    :cond_2
    const/16 v3, 0xc

    :goto_2
    invoke-virtual {p0, v3}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result p0

    if-eqz v2, :cond_3

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    int-to-float v2, v2

    const v3, 0x3f1f122b

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_3

    :cond_3
    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    :goto_3
    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/16 v4, 0x3e7

    invoke-static {v2, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setMaxSpeed(I)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-static {p0, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setSpeed(I)V

    :cond_4
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    :cond_5
    return-void
.end method

.method public static setSpeedoUnitColor(I)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->inst()Lcom/d4trainer/plus/NitroSpeedoHud;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result p0

    iput p0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoUnitColorIdx:I

    const-string v1, "speedo_unit_color"

    invoke-direct {v0, v1, p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->savePrefInt(Ljava/lang/String;I)V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    sget-object v1, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_ARGB:[I

    aget p0, v1, p0

    invoke-virtual {v0, p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setUnitColor(I)V

    :cond_0
    return-void
.end method

.method private setViewVisible(Landroid/view/View;Z)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p2, :cond_2

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private sharedCorner()Z
    .locals 2

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customSpeed:I

    if-gez v0, :cond_0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->customNos:I

    if-gez v0, :cond_0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoPos:I

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroPos:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static speedoBottomInset(IF)I
    .locals 1

    const/high16 v0, 0x43eb0000    # 470.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ge p0, v0, :cond_0

    const/high16 p0, 0x43340000    # 180.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x42d80000    # 108.0f

    :goto_0
    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static speedoRightInset(IIF)I
    .locals 1

    const/high16 v0, 0x42ec0000    # 118.0f

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    sub-int/2addr p0, p1

    div-int/lit8 p0, p0, 0x2

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private stopPolling()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private syncEmbeddedNosModeNow()V
    .locals 3

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->sharedCorner()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v2, v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setShowNosBar(Z)V

    :cond_1
    iget-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-eqz v2, :cond_3

    if-nez v0, :cond_2

    invoke-direct {p0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureNitroViews(Z)V

    :cond_2
    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    xor-int/2addr v0, v1

    invoke-direct {p0, v2, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    :cond_3
    return-void
.end method

.method private syncPolling()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->editor:Lcom/d4trainer/plus/NitroSpeedoHud$HudEditor;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/d4trainer/plus/NitroSpeedoHud;->stopPolling()V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-direct {p0, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-direct {p0, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-direct {p0, v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    return-void

    :cond_2
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->polling:Z

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/d4trainer/plus/NitroSpeedoHud;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method private tickOnce()J
    .locals 26

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->d:La/d;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v1, v1, Lc/v;->d:La/d;

    iget-boolean v1, v1, La/d;->g:Z

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const-wide/16 v4, 0x118

    const-wide/16 v6, 0x0

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-eqz v1, :cond_2

    :cond_1
    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    iput-wide v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearStaleShmOutputs()V

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->hideAllRuntime()V

    :cond_2
    return-wide v4

    :cond_3
    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureShm()Ljava/nio/MappedByteBuffer;

    move-result-object v1

    if-nez v1, :cond_4

    const-wide/16 v0, 0x12c

    return-wide v0

    :cond_4
    invoke-virtual {v1, v3}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v8

    const v9, 0x44344e48

    if-eq v8, v9, :cond_5

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    iput-wide v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->hideAllRuntime()V

    return-wide v4

    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/16 v8, 0x1c

    invoke-virtual {v1, v8}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v8

    iget-boolean v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    if-nez v9, :cond_6

    iput v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeq:I

    iput-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->seenInitialSeq:Z

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    iput-wide v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-wide v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->hideAllRuntime()V

    const-wide/16 v0, 0x78

    return-wide v0

    :cond_6
    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeq:I

    if-eq v8, v9, :cond_7

    iput v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeq:I

    iput-wide v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    iput-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    goto :goto_1

    :cond_7
    iget-boolean v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    if-eqz v8, :cond_8

    iget-wide v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastSeqAdvanceMs:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x9c4

    cmp-long v8, v8, v10

    if-ltz v8, :cond_9

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    iput-wide v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    goto :goto_1

    :cond_8
    iget-wide v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x7d0

    cmp-long v8, v8, v10

    if-ltz v8, :cond_9

    iput-wide v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastResyncMs:J

    invoke-direct {v0, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->pushConfigToNative(Z)V

    :cond_9
    :goto_1
    const/16 v8, 0x8

    invoke-virtual {v1, v8}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v8

    and-int/lit8 v9, v8, 0x1

    if-eqz v9, :cond_a

    move v9, v2

    goto :goto_2

    :cond_a
    move v9, v3

    :goto_2
    and-int/lit8 v10, v8, 0x2

    if-eqz v10, :cond_b

    move v10, v2

    goto :goto_3

    :cond_b
    move v10, v3

    :goto_3
    and-int/lit8 v11, v8, 0x4

    if-eqz v11, :cond_c

    move v11, v2

    goto :goto_4

    :cond_c
    move v11, v3

    :goto_4
    and-int/lit8 v12, v8, 0x8

    if-eqz v12, :cond_d

    move v12, v2

    goto :goto_5

    :cond_d
    move v12, v3

    :goto_5
    and-int/lit8 v13, v8, 0x10

    if-eqz v13, :cond_e

    move/from16 v23, v2

    goto :goto_6

    :cond_e
    move/from16 v23, v3

    :goto_6
    and-int/lit8 v8, v8, 0x20

    if-eqz v8, :cond_f

    move v8, v2

    goto :goto_7

    :cond_f
    move v8, v3

    :goto_7
    const/16 v13, 0x30

    invoke-virtual {v1, v13}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v13

    if-eqz v13, :cond_10

    move v13, v2

    goto :goto_8

    :cond_10
    move v13, v3

    :goto_8
    iget-boolean v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->gotFreshFrame:Z

    if-eqz v14, :cond_11

    if-nez v11, :cond_11

    if-nez v12, :cond_11

    if-nez v8, :cond_11

    iget-boolean v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->appHidden:Z

    if-nez v8, :cond_11

    move v8, v2

    goto :goto_9

    :cond_11
    move v8, v3

    :goto_9
    iget-boolean v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoOn:Z

    if-eqz v11, :cond_12

    if-eqz v8, :cond_12

    if-eqz v9, :cond_12

    move v9, v2

    goto :goto_a

    :cond_12
    move v9, v3

    :goto_a
    iget-boolean v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroOn:Z

    if-eqz v11, :cond_13

    if-eqz v8, :cond_13

    if-eqz v10, :cond_13

    move v8, v2

    goto :goto_b

    :cond_13
    move v8, v3

    :goto_b
    if-nez v8, :cond_14

    iget-boolean v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    if-eqz v10, :cond_14

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->clearHeldButton()V

    :cond_14
    if-eqz v9, :cond_15

    if-eqz v8, :cond_15

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->sharedCorner()Z

    move-result v10

    if-eqz v10, :cond_15

    move v10, v2

    goto :goto_c

    :cond_15
    move v10, v3

    :goto_c
    if-eqz v8, :cond_16

    if-nez v10, :cond_16

    move v11, v2

    goto :goto_d

    :cond_16
    move v11, v3

    :goto_d
    iget-boolean v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    if-ne v9, v12, :cond_18

    iget-boolean v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    if-ne v8, v12, :cond_18

    iget-boolean v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    if-eq v10, v12, :cond_17

    goto :goto_e

    :cond_17
    move v12, v3

    goto :goto_f

    :cond_18
    :goto_e
    move v12, v2

    :goto_f
    iput-boolean v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowSpeedo:Z

    iput-boolean v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastShowNitro:Z

    iput-boolean v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastEmbedNos:Z

    if-eqz v8, :cond_19

    const/16 v14, 0x14

    invoke-virtual {v1, v14}, Ljava/nio/MappedByteBuffer;->getFloat(I)F

    move-result v14

    goto :goto_10

    :cond_19
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_10
    move/from16 v21, v14

    if-eqz v8, :cond_1a

    const/16 v14, 0x18

    invoke-virtual {v1, v14}, Ljava/nio/MappedByteBuffer;->getFloat(I)F

    move-result v14

    goto :goto_11

    :cond_1a
    const/4 v14, 0x0

    :goto_11
    move/from16 v22, v14

    if-eqz v9, :cond_24

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureSpeedoView()V

    const/16 v14, 0xc

    invoke-virtual {v1, v14}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v14

    const/16 v15, 0x3e7

    invoke-static {v14, v3, v15}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v14

    iget-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    if-eqz v2, :cond_1b

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v2

    invoke-static {v2, v3, v15}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v2

    goto :goto_12

    :cond_1b
    move v2, v14

    :goto_12
    const/16 v15, 0x40

    invoke-virtual {v1, v15}, Ljava/nio/MappedByteBuffer;->getFloat(I)F

    move-result v15

    const/16 v6, 0x44

    invoke-virtual {v1, v6}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v6

    const/16 v7, 0x48

    invoke-virtual {v1, v7}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v7

    move/from16 v19, v2

    const/16 v2, 0x64

    invoke-static {v7, v3, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v20

    const/16 v7, 0x4c

    invoke-virtual {v1, v7}, Ljava/nio/MappedByteBuffer;->getInt(I)I

    move-result v1

    const/4 v7, -0x1

    if-eqz v1, :cond_1c

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastVehHandle:I

    if-eq v1, v2, :cond_1c

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->lastVehHandle:I

    iput v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    iput v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->prevSpeedKmh:I

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    iput v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    :cond_1c
    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    if-le v14, v1, :cond_1d

    iput v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    :cond_1d
    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    if-eqz v1, :cond_1e

    const/16 v2, 0x61

    goto :goto_13

    :cond_1e
    const/16 v2, 0x64

    :goto_13
    const/4 v1, 0x2

    if-gt v14, v1, :cond_1f

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    goto :goto_14

    :cond_1f
    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->prevSpeedKmh:I

    if-gt v3, v1, :cond_20

    if-le v14, v1, :cond_20

    iput-wide v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    iput v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    goto :goto_14

    :cond_20
    move-wide/from16 v24, v4

    iget-wide v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    const-wide/16 v17, 0x0

    cmp-long v1, v3, v17

    if-lez v1, :cond_21

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    if-gez v1, :cond_21

    if-lt v14, v2, :cond_21

    iget-wide v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintStartMs:J

    sub-long v4, v24, v1

    const-wide/16 v1, 0xc8

    cmp-long v1, v4, v1

    if-ltz v1, :cond_21

    const-wide/32 v1, 0x18696

    cmp-long v1, v4, v1

    if-gtz v1, :cond_21

    const-wide/16 v1, 0xa

    div-long/2addr v4, v1

    long-to-int v1, v4

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    :cond_21
    :goto_14
    iput v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->prevSpeedKmh:I

    iget-boolean v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->unitMph:Z

    if-eqz v1, :cond_22

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    int-to-float v1, v1

    const v2, 0x3f1f122b

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x3e7

    const/4 v3, 0x0

    goto :goto_15

    :cond_22
    const/16 v2, 0x3e7

    const/4 v3, 0x0

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sessionMaxKmh:I

    :goto_15
    invoke-static {v1, v3, v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->clampInt(III)I

    move-result v1

    move/from16 v18, v1

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    if-eqz v1, :cond_23

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    invoke-virtual {v1, v10}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setShowNosBar(Z)V

    iget-object v14, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->sprintCentiSec:I

    move/from16 v17, v6

    move/from16 v16, v15

    move/from16 v15, v19

    move/from16 v19, v1

    invoke-virtual/range {v14 .. v23}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->updateTelemetry(IFIIIIFFZ)V

    move/from16 v14, v21

    move/from16 v1, v22

    move/from16 v2, v23

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    goto :goto_16

    :cond_23
    move/from16 v14, v21

    move/from16 v1, v22

    move/from16 v2, v23

    :goto_16
    goto :goto_17

    :cond_24
    move/from16 v14, v21

    move/from16 v1, v22

    move/from16 v2, v23

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->speedoView:Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    :goto_17
    if-eqz v8, :cond_29

    invoke-direct {v0, v11}, Lcom/d4trainer/plus/NitroSpeedoHud;->ensureNitroViews(Z)V

    if-eqz v11, :cond_25

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    if-eqz v3, :cond_26

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    invoke-virtual {v3, v14, v1, v2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->updateTelemetry(FFZ)V

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    goto :goto_18

    :cond_25
    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    :cond_26
    :goto_18
    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    if-eqz v3, :cond_2a

    if-nez v2, :cond_28

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroCtrlMode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_27

    if-eqz v13, :cond_27

    goto :goto_19

    :cond_27
    const/4 v3, 0x0

    goto :goto_1a

    :cond_28
    :goto_19
    const/4 v3, 0x1

    :goto_1a
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-virtual {v4, v3, v1, v14}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setActiveVisual(ZFF)V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    goto :goto_1b

    :cond_29
    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBarView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->nitroBtnView:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;

    invoke-direct {v0, v1, v4}, Lcom/d4trainer/plus/NitroSpeedoHud;->setViewVisible(Landroid/view/View;Z)V

    :cond_2a
    :goto_1b
    if-eqz v12, :cond_2b

    invoke-direct {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->relayoutCorners()V

    :cond_2b
    if-nez v9, :cond_2d

    if-eqz v8, :cond_2c

    goto :goto_1c

    :cond_2c
    const-wide/16 v0, 0xf0

    return-wide v0

    :cond_2d
    :goto_1c
    if-nez v2, :cond_2f

    iget-boolean v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud;->buttonHeld:Z

    if-eqz v0, :cond_2e

    goto :goto_1d

    :cond_2e
    const-wide/16 v0, 0x21

    goto :goto_1e

    :cond_2f
    :goto_1d
    const-wide/16 v0, 0x19

    :goto_1e
    return-wide v0
.end method

.method private updateCustomRatioViewport()V
    .locals 14

    nop

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->host:Lc/v;

    iget-object v0, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->ctx:Landroid/content/Context;

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "fit"

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpRatioMode:[Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/CustomRatio;->readRatioAndModeFile(Landroid/content/Context;[Ljava/lang/String;)F

    move-result v2

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpRatioMode:[Ljava/lang/String;

    aget-object v3, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_1
    move v11, v2

    move-object v12, v3

    goto :goto_2

    :cond_1
    move v11, v2

    move-object v12, v3

    :goto_2
    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenW:I

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->screenH:I

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeLeft:I

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeTop:I

    iget v8, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeRight:I

    iget v9, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->safeBottom:I

    iget v10, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->density:F

    iget-object v13, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    invoke-static/range {v4 .. v13}, Lcom/d4trainer/plus/NitroSpeedoHud;->computeAdaptiveViewportInto(IIIIIIFFLjava/lang/String;[I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    aget v0, v0, v1

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpW:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v2, 0x1

    aget v0, v0, v2

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpH:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v3, 0x2

    aget v0, v0, v3

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeLeft:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v3, 0x3

    aget v0, v0, v3

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeTop:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v3, 0x4

    aget v0, v0, v3

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeRight:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v3, 0x5

    aget v0, v0, v3

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpSafeBottom:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v3, 0x6

    aget v0, v0, v3

    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->vpFramed:Z

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->tmpVpOut:[I

    const/4 v1, 0x7

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud;->gameDp:F

    return-void
.end method

.method static writeMaxDigits(I[C)I
    .locals 4

    nop

    const/16 v0, 0x64

    const/4 v1, 0x0

    if-lt p0, v0, :cond_0

    div-int/lit8 v0, p0, 0x64

    add-int/lit8 v0, v0, 0x30

    int-to-char v0, v0

    aput-char v0, p1, v1

    const/4 v1, 0x1

    :cond_0
    const/16 v0, 0xa

    if-lt p0, v0, :cond_1

    add-int/lit8 v2, v1, 0x1

    div-int/lit8 v3, p0, 0xa

    rem-int/2addr v3, v0

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    aput-char v3, p1, v1

    move v1, v2

    :cond_1
    add-int/lit8 v2, v1, 0x1

    rem-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x30

    int-to-char p0, p0

    aput-char p0, p1, v1

    return v2
.end method
