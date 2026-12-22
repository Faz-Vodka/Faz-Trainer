.class public final Lcom/d4trainer/plus/GamepadManager;
.super Ljava/lang/Object;
.source "GamepadManager.java"


# static fields
.field private static final DEFAULT_SLOT_FN:[I

.field private static final DEFAULT_SLOT_IN:[I

.field private static final EV_EXIT_MODE:I = 0xe

.field private static final EV_NAV_BACK:I = 0x7

.field private static final EV_NAV_DOWN:I = 0x3

.field private static final EV_NAV_FAV:I = 0xc

.field private static final EV_NAV_LEFT:I = 0x4

.field private static final EV_NAV_PAGE_DOWN:I = 0xb

.field private static final EV_NAV_PAGE_UP:I = 0xa

.field private static final EV_NAV_PEEK:I = 0xd

.field private static final EV_NAV_RIGHT:I = 0x5

.field private static final EV_NAV_SELECT:I = 0x6

.field private static final EV_NAV_TAB_NEXT:I = 0x9

.field private static final EV_NAV_TAB_PREV:I = 0x8

.field private static final EV_NAV_UP:I = 0x2

.field private static final EV_TOGGLE_MENU:I = 0x1

.field private static final EV_TRIGGER_SLOT:I = 0x64

.field public static final GP_A:I = 0x1

.field public static final GP_B:I = 0x2

.field private static final GP_DPAD_ANY:I = 0xf000

.field public static final GP_DPAD_DOWN:I = 0x2000

.field public static final GP_DPAD_LEFT:I = 0x4000

.field public static final GP_DPAD_RIGHT:I = 0x8000

.field public static final GP_DPAD_UP:I = 0x1000

.field public static final GP_L3:I = 0x100

.field public static final GP_LB:I = 0x10

.field public static final GP_LT:I = 0x40

.field public static final GP_R3:I = 0x200

.field public static final GP_RB:I = 0x20

.field public static final GP_RT:I = 0x80

.field public static final GP_SELECT:I = 0x800

.field public static final GP_START:I = 0x400

.field public static final GP_X:I = 0x4

.field public static final GP_Y:I = 0x8

.field private static final MAIN:Landroid/os/Handler;

.field private static final MSG_GP_EVENT:I = 0x1

.field public static final OPEN_COMBO_LABELS:[Ljava/lang/String;

.field public static final OPEN_COMBO_MASKS:[I

.field private static final PREF_ANALOG_MODES:Ljava/lang/String; = "gp_analog_modes"

.field private static final PREF_BLOCK_GAME:Ljava/lang/String; = "gp_block_game"

.field private static final PREF_ENABLED:Ljava/lang/String; = "gp_enabled"

.field private static final PREF_OPEN_COMBO:Ljava/lang/String; = "gp_open_combo"

.field private static final PREF_SLOTS_MIG_V:Ljava/lang/String; = "gp_slots_mig_v"

.field private static final PREF_SLOT_FN:Ljava/lang/String; = "gp_slot_fn_"

.field private static final PREF_SLOT_IN:Ljava/lang/String; = "gp_slot_in_"

.field private static final PREF_STICK_NAV:Ljava/lang/String; = "gp_stick_nav"

.field private static final SLOTS_MIG_TARGET:I = 0x1

.field public static final SLOT_COMBO_LABELS:[Ljava/lang/String;

.field public static final SLOT_COMBO_MASKS:[I

.field public static final SLOT_COUNT:I = 0x8

.field public static final TRIGGER_FN_IDS:[Ljava/lang/String;

.field public static final TRIGGER_FN_LABELS:[Ljava/lang/String;

.field private static volatile sCachedEnabled:I

.field private static volatile sCachedOpenComboIdx:I

.field private static volatile sCachedStickNav:I

.field private static final sCallbackBinder:Landroid/os/Binder;

.field private static sFocusFallbackIdx:I

.field private static sFocusRing:Landroid/graphics/drawable/GradientDrawable;

.field private static sFocusedViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sHost:Lc/v;

.field private static sLastPanelRootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastPushedMenuOpen:Z

.field private static volatile sMenuStateInitialized:Z

.field private static final sNavViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sOverlayHatBits:I

.field private static sOverlayKeyBits:I

.field private static sOverlayOpenFired:Z

.field private static sOverlayPrevBits:I

.field private static sOverlayRepeatDir:I

.field private static final sOverlayRepeatTask:Ljava/lang/Runnable;

.field private static sOverlayStickDir:I

.field private static sOverlayTrigBits:I

.field private static sSavedPrevFg:Landroid/graphics/drawable/Drawable;

.field private static volatile sSlotsMigrated:Z

.field private static final sTmpLocA:[I

.field private static final sTmpLocB:[I

.field private static final sTmpRect:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsHost()Lc/v;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsOverlayRepeatDir()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsOverlayRepeatDir(I)V
    .locals 0

    sput p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smhandleEventOnMain(II)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 44

    const-string v17, "RB + Select"

    const-string v18, "Disabled"

    const-string v1, "RB + D-Pad Right"

    const-string v2, "LB + RB"

    const-string v3, "LB + D-Pad Left"

    const-string v4, "LB + D-Pad Right"

    const-string v5, "RB + D-Pad Left"

    const-string v6, "L3 + R3"

    const-string v7, "LT + RT"

    const-string v8, "LB + X"

    const-string v9, "RB + X"

    const-string v10, "LB + Y"

    const-string v11, "RB + Y"

    const-string v12, "Select + D-Pad Up"

    const-string v13, "Select + D-Pad Down"

    const-string v14, "Select + A"

    const-string v15, "Select + B"

    const-string v16, "LB + Select"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_LABELS:[Ljava/lang/String;

    const/16 v0, 0x12

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    const-string v24, "Select + X"

    const-string v25, "Select + Y"

    const-string v1, "Disabled"

    const-string v2, "LB + D-Pad Up"

    const-string v3, "LB + D-Pad Down"

    const-string v4, "LB + D-Pad Left"

    const-string v5, "LB + D-Pad Right"

    const-string v6, "RB + D-Pad Up"

    const-string v7, "RB + D-Pad Down"

    const-string v8, "RB + D-Pad Left"

    const-string v9, "RB + D-Pad Right"

    const-string v10, "LB + A"

    const-string v11, "LB + B"

    const-string v12, "LB + X"

    const-string v13, "LB + Y"

    const-string v14, "RB + A"

    const-string v15, "RB + B"

    const-string v16, "RB + X"

    const-string v17, "RB + Y"

    const-string v18, "LT + D-Pad Up"

    const-string v19, "LT + D-Pad Down"

    const-string v20, "RT + D-Pad Up"

    const-string v21, "RT + D-Pad Down"

    const-string v22, "L3 + R3"

    const-string v23, "LT + RT"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_LABELS:[Ljava/lang/String;

    const/16 v0, 0x19

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_MASKS:[I

    const-string v42, "Slidy Tyres"

    const-string v43, "Drift / Low Grip Mode"

    const-string v1, "God Mode"

    const-string v2, "Heal & Full Armor"

    const-string v3, "Never Wanted"

    const-string v4, "Super Jump"

    const-string v5, "Super Run"

    const-string v6, "Player Invisibility"

    const-string v7, "No Ragdoll"

    const-string v8, "Repair & Wash Vehicle"

    const-string v9, "Vehicle God Mode"

    const-string v10, "Max Upgrade Vehicle"

    const-string v11, "Flip Upright"

    const-string v12, "Horn Boost"

    const-string v13, "Vehicle Super Jump"

    const-string v14, "Rainbow Vehicle"

    const-string v15, "Visual Doors & Parts Panel"

    const-string v16, "Open All Doors"

    const-string v17, "Close All Doors"

    const-string v18, "Vehicle Fly (Touch Controls)"

    const-string v19, "Teleport to Waypoint"

    const-string v20, "Teleport Forward"

    const-string v21, "Teleport to Closest Vehicle"

    const-string v22, "Give All Weapons"

    const-string v23, "Max Ammo"

    const-string v24, "Explosive Ammo"

    const-string v25, "Infinite Clip"

    const-string v26, "FreeCam (Touch Controls)"

    const-string v27, "No-Clip Air Walk (Touch Controls)"

    const-string v28, "Gravity Gun (Touch HUD)"

    const-string v29, "Forge Gun (Touch HUD)"

    const-string v30, "Instant Nitro Boost"

    const-string v31, "Make Vehicle Saveable (Garage)"

    const-string v32, "Kill Nearby Enemies"

    const-string v33, "Explode Nearby Vehicles"

    const-string v34, "Clear Traffic & Peds"

    const-string v35, "EMP Blackout Mode"

    const-string v36, "Nitro / NOS"

    const-string v37, "Infinite Rocket Boost"

    const-string v38, "Spooner Mode (FreeCam)"

    const-string v39, "Superman Flight Mode"

    const-string v40, "Speedometer"

    const-string v41, "Drive On Water"

    filled-new-array/range {v1 .. v43}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_LABELS:[Ljava/lang/String;

    const-string v42, "veh_slidy"

    const-string v43, "ext_veh_drift"

    const-string v1, "pl_god"

    const-string v2, "pl_replenish"

    const-string v3, "pl_never_wanted"

    const-string v4, "pl_superjump"

    const-string v5, "pl_superrun"

    const-string v6, "pl_invis"

    const-string v7, "pl_noragdoll"

    const-string v8, "veh_fix_wash"

    const-string v9, "veh_god"

    const-string v10, "ext_lsc_max"

    const-string v11, "ext_veh_flip_act"

    const-string v12, "veh_horn_boost"

    const-string v13, "veh_jump"

    const-string v14, "veh_rainbow"

    const-string v15, "ext_vd_visual"

    const-string v16, "ext_vd_open_all"

    const-string v17, "ext_vd_close_all"

    const-string v18, "ext_veh_fly_t"

    const-string v19, "tp_waypoint"

    const-string v20, "tp_forward"

    const-string v21, "veh_tp_closest"

    const-string v22, "wpn_give_all"

    const-string v23, "wpn_max_ammo"

    const-string v24, "wpn_exp_ammo"

    const-string v25, "wpn_inf_clip"

    const-string v26, "ext_freecam_t"

    const-string v27, "ext_noclip_t"

    const-string v28, "ext_wpn_grav"

    const-string v29, "ext_wpn_forge"

    const-string v30, "ext_veh_nitro"

    const-string v31, "ext_veh_saveable"

    const-string v32, "ext_wld_killen"

    const-string v33, "ext_wld_expveh"

    const-string v34, "ext_wld_clear"

    const-string v35, "ext_wld_emp"

    const-string v36, "ext_nos_toggle"

    const-string v37, "ext_veh_inf_rkt"

    const-string v38, "ext_spn_touch"

    const-string v39, "ext_pl_sman_t"

    const-string v40, "veh_speedo_on"

    const-string v41, "veh_water"

    filled-new-array/range {v1 .. v43}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_IDS:[Ljava/lang/String;

    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_IN:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_FN:[I

    new-instance v0, Lcom/d4trainer/plus/GamepadManager$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/GamepadManager$1;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sLastPushedMenuOpen:Z

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sMenuStateInitialized:Z

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sSlotsMigrated:Z

    const/4 v1, -0x1

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x20

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    const/4 v1, 0x2

    new-array v2, v1, [I

    sput-object v2, Lcom/d4trainer/plus/GamepadManager;->sTmpLocA:[I

    new-array v1, v1, [I

    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpLocB:[I

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sFocusFallbackIdx:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayHatBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayTrigBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayPrevBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayOpenFired:Z

    new-instance v0, Lcom/d4trainer/plus/GamepadManager$2;

    invoke-direct {v0}, Lcom/d4trainer/plus/GamepadManager$2;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatTask:Ljava/lang/Runnable;

    new-instance v0, Lcom/d4trainer/plus/GamepadManager$3;

    invoke-direct {v0}, Lcom/d4trainer/plus/GamepadManager$3;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->sCallbackBinder:Landroid/os/Binder;

    return-void

    nop

    :array_0
    .array-data 4
        0x8020
        0x30
        0x4010
        0x8010
        0x4020
        0x300
        0xc0
        0x14
        0x24
        0x18
        0x28
        0x1800
        0x2800
        0x801
        0x802
        0x810
        0x820
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1010
        0x2010
        0x4010
        0x8010
        0x1020
        0x2020
        0x4020
        0x8020
        0x11
        0x12
        0x14
        0x18
        0x21
        0x22
        0x24
        0x28
        0x1040
        0x2040
        0x1080
        0x2080
        0x300
        0xc0
        0x804
        0x808
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x7
        0x1
        0x0
        0x12
        0xe
        0x19
        0x1a
        0x1c
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    return p1

    :cond_0
    if-le p0, p2, :cond_1

    return p2

    :cond_1
    return p0
.end method

.method private static clearPanelFocus()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sget-object v3, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    if-ne v2, v3, :cond_1

    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->sSavedPrevFg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    nop

    :cond_2
    sput-object v1, Lcom/d4trainer/plus/GamepadManager;->sSavedPrevFg:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private static collectFocusableViews(Landroid/view/View;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1, p0}, Lcom/d4trainer/plus/GamepadManager;->collectRecursive(Landroid/view/View;Ljava/util/ArrayList;Landroid/view/View;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static collectRecursive(Landroid/view/View;Ljava/util/ArrayList;Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    instance-of v0, p0, Landroid/widget/SeekBar;

    if-nez v0, :cond_7

    instance-of v0, p0, Landroid/widget/EditText;

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eq p0, p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    instance-of v2, p0, Landroid/widget/ScrollView;

    if-nez v2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->hasInteractiveChild(Landroid/view/ViewGroup;)Z

    move-result p0

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    nop

    :goto_1
    if-ge v1, p0, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1, p2}, Lcom/d4trainer/plus/GamepadManager;->collectRecursive(Landroid/view/View;Ljava/util/ArrayList;Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    return-void

    :cond_7
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    return-void

    :cond_9
    :goto_3
    return-void
.end method

.method private static cycleCategoryTab(Lc/v;I)V
    .locals 7

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->h:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    nop

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_2

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lc/B;

    if-eqz v6, :cond_1

    if-eqz v2, :cond_1

    check-cast v5, Lc/B;

    iget-object v5, v5, Lc/B;->a:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    nop

    move v3, v4

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    add-int/2addr v3, p1

    add-int/2addr v3, v1

    rem-int/2addr v3, v1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lc/B;

    if-eqz v0, :cond_3

    check-cast p1, Lc/B;

    iget-object v0, p1, Lc/B;->a:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lc/v;->o()V

    iget-object p1, p1, Lc/B;->a:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lc/v;->j(Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method private static dismissModalSheet(Lc/v;Landroid/view/View;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lcom/d4trainer/plus/GamepadManager;->collectFocusableViews(Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_2

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "CANCEL"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "CLOSE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "BATAL"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "TUTUP"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "\u2715"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    return-void

    :cond_1
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lc/v;->i()V

    :cond_3
    return-void
.end method

.method private static ensureSlotsMigrated(Landroid/content/SharedPreferences;)V
    .locals 9

    sget-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sSlotsMigrated:Z

    if-nez v0, :cond_6

    if-nez p0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sSlotsMigrated:Z

    const-string v1, "gp_slots_mig_v"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-lt v3, v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    nop

    const-string v4, "gp_slot_in_0"

    const/4 v5, -0x1

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v6, 0x6

    const/4 v7, 0x4

    if-ne v4, v0, :cond_2

    const-string v4, "gp_slot_in_1"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_2

    const-string v4, "gp_slot_in_2"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v8, 0x3

    if-ne v4, v8, :cond_2

    const-string v4, "gp_slot_in_3"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v7, :cond_2

    const-string v4, "gp_slot_in_4"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v8, 0x5

    if-ne v4, v8, :cond_2

    const-string v4, "gp_slot_in_5"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v6, :cond_2

    move v4, v0

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    const-string v5, "gp_slot_in_"

    if-eqz v4, :cond_3

    move p0, v2

    :goto_1
    if-ge p0, v6, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_3
    move v4, v2

    :goto_2
    if-ge v4, v7, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    add-int/lit8 v8, v4, 0x1

    if-ne v6, v8, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method private static executeTriggerSlot(Lc/v;I)V
    .locals 8

    if-ltz p1, :cond_6

    const/16 v0, 0x8

    if-ge p1, v0, :cond_6

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/GamepadManager;->getSlotFnIndex(Lc/v;I)I

    move-result p1

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_IDS:[Ljava/lang/String;

    aget-object v0, v0, p1

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_LABELS:[Ljava/lang/String;

    aget-object p1, v1, p1

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Le/d;

    if-nez v2, :cond_1

    const-string p1, "Feature unavailable"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    iget v0, v2, Le/d;->f:I

    const/4 v1, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v4

    :goto_0
    iget-object v1, v2, Le/d;->g:Le/j;

    sget-object v5, Le/j;->a:Le/j;

    if-ne v1, v5, :cond_3

    move v7, v3

    goto :goto_1

    :cond_3
    move v7, v4

    :goto_1
    new-instance v1, Le/h;

    const-string v5, ""

    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-static {p0, v1}, Lc/v;->a(Lc/v;Le/h;)V

    if-eqz v7, :cond_5

    if-eqz v0, :cond_5

    iget-boolean v0, v2, Le/d;->r:Z

    if-eqz v0, :cond_4

    const-string v0, "ON"

    goto :goto_2

    :cond_4
    const-string v0, "OFF"

    :goto_2
    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_5
    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method private static findVerticalNeighbor(Ljava/util/ArrayList;II)I
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)I"
        }
    .end annotation

    move/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_0

    return v2

    :cond_0
    invoke-virtual/range {p0 .. p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    sget-object v5, Lcom/d4trainer/plus/GamepadManager;->sTmpLocA:[I

    invoke-virtual {v4, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    sget-object v5, Lcom/d4trainer/plus/GamepadManager;->sTmpLocA:[I

    aget v5, v5, v2

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->sTmpLocA:[I

    aget v6, v6, v3

    int-to-float v6, v6

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v6, v4

    nop

    nop

    nop

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v8, -0x1

    move v10, v2

    move v9, v8

    move v8, v4

    :goto_0
    if-ge v10, v1, :cond_6

    if-ne v10, v0, :cond_1

    move-object/from16 v11, p0

    goto :goto_2

    :cond_1
    move-object/from16 v11, p0

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    sget-object v13, Lcom/d4trainer/plus/GamepadManager;->sTmpLocB:[I

    invoke-virtual {v12, v13}, Landroid/view/View;->getLocationOnScreen([I)V

    sget-object v13, Lcom/d4trainer/plus/GamepadManager;->sTmpLocB:[I

    aget v13, v13, v3

    int-to-float v13, v13

    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v7

    add-float/2addr v13, v14

    if-lez p2, :cond_2

    sub-float/2addr v13, v6

    goto :goto_1

    :cond_2
    sub-float v13, v6, v13

    :goto_1
    const/high16 v14, 0x40c00000    # 6.0f

    cmpg-float v14, v13, v14

    if-gtz v14, :cond_3

    goto :goto_2

    :cond_3
    sget-object v14, Lcom/d4trainer/plus/GamepadManager;->sTmpLocB:[I

    aget v14, v14, v2

    int-to-float v14, v14

    invoke-virtual {v12}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v7

    add-float/2addr v14, v12

    sub-float/2addr v14, v5

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v14, 0x41900000    # 18.0f

    sub-float v15, v4, v14

    cmpg-float v15, v13, v15

    if-ltz v15, :cond_4

    sub-float v15, v13, v4

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpg-float v14, v15, v14

    if-gtz v14, :cond_5

    cmpg-float v14, v12, v8

    if-gez v14, :cond_5

    :cond_4
    nop

    nop

    move v9, v10

    move v8, v12

    move v4, v13

    :cond_5
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_6
    if-ltz v9, :cond_7

    return v9

    :cond_7
    add-int v0, v0, p2

    add-int/2addr v0, v1

    rem-int/2addr v0, v1

    return v0
.end method

.method public static getOpenComboIndex(Lc/v;)I
    .locals 2

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    if-ltz v0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const-string v1, "gp_open_combo"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p0

    sput p0, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    return p0
.end method

.method public static getSlotFnIndex(Lc/v;I)I
    .locals 4

    const/4 v0, 0x0

    if-ltz p1, :cond_2

    const/16 v1, 0x8

    if-lt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_FN:[I

    aget v1, v1, p1

    if-eqz p0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gp_slot_fn_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_IDS:[Ljava/lang/String;

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    invoke-static {v1, v0, p0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static getSlotInputIndex(Lc/v;I)I
    .locals 4

    const/4 v0, 0x0

    if-ltz p1, :cond_2

    const/16 v1, 0x8

    if-lt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->ensureSlotsMigrated(Landroid/content/SharedPreferences;)V

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_IN:[I

    aget v1, v1, p1

    if-eqz p0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gp_slot_in_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_MASKS:[I

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    invoke-static {v1, v0, p0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private static handleDoorsOverlayGamepad(I)V
    .locals 3

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->dismiss()V

    return-void

    :cond_0
    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eq p0, v0, :cond_3

    const/16 v0, 0x9

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->getActiveGamepadRoot()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    invoke-static {v2, v0, p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleViewTreeGamepad(Lc/v;Landroid/view/View;IZ)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sFocusFallbackIdx:I

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->toggleTabFromGamepad()V

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->getActiveGamepadRoot()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-static {p0, v0}, Lcom/d4trainer/plus/GamepadManager;->collectFocusableViews(Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->setPanelFocus(Landroid/view/View;I)V

    :cond_4
    return-void
.end method

.method private static handleEventOnMain(II)V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onNativeStatus(Lc/v;II)Z
    move-result v1
    if-eqz v1, :gamepad_input
    return-void

    :gamepad_input
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isEnabled(Lc/v;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    if-ne p0, v1, :cond_2

    :try_start_0
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->handleToggleMenu(Lc/v;)V

    return-void

    :cond_2
    const/16 v2, 0xe

    if-ne p0, v2, :cond_4

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->exitActiveMode()V

    const-string p0, "Controller mode exited"

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    const/16 v2, 0x64

    if-ne p0, v2, :cond_5

    invoke-static {v0, p1}, Lcom/d4trainer/plus/GamepadManager;->executeTriggerSlot(Lc/v;I)V

    return-void

    :cond_5
    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->handleDoorsOverlayGamepad(I)V

    return-void

    :cond_6
    iget-boolean v2, v0, Lc/v;->u:Z

    if-eqz v2, :cond_7

    iget-boolean v2, v0, Lc/v;->v:Z

    if-nez v2, :cond_7

    iget-object v2, v0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_7

    iget-object v2, v0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v2

    if-nez v2, :cond_7

    iget-object p1, v0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-static {v0, p1, p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleViewTreeGamepad(Lc/v;Landroid/view/View;IZ)V

    return-void

    :cond_7
    iget-boolean v2, v0, Lc/v;->u:Z

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v2, :cond_c

    iget-boolean v2, v0, Lc/v;->v:Z

    if-nez v2, :cond_c

    iget-object v2, v0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz v2, :cond_c

    iget-object v2, v0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_c

    const/16 p1, 0x8

    if-ne p0, p1, :cond_8

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    invoke-static {v0, v4}, Lcom/d4trainer/plus/GamepadManager;->cycleCategoryTab(Lc/v;I)V

    return-void

    :cond_8
    const/16 p1, 0x9

    if-ne p0, p1, :cond_9

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    invoke-static {v0, v1}, Lcom/d4trainer/plus/GamepadManager;->cycleCategoryTab(Lc/v;I)V

    return-void

    :cond_9
    const/16 p1, 0xd

    if-ne p0, p1, :cond_b

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    iget-boolean p0, v0, Lc/v;->v:Z

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Lc/v;->t(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    return-void

    :cond_b
    iget-object p1, v0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-static {v0, p1, p0, v3}, Lcom/d4trainer/plus/GamepadManager;->handleViewTreeGamepad(Lc/v;Landroid/view/View;IZ)V

    return-void

    :cond_c
    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    iget-boolean p0, v0, Lc/v;->u:Z

    if-eqz p0, :cond_15

    iget-boolean p0, v0, Lc/v;->v:Z

    if-nez p0, :cond_d

    goto :goto_1

    :cond_d
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Lc/v;->t(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    goto/16 :goto_2

    :pswitch_1
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->toggleCurrentFavorite(Lc/v;)V

    goto/16 :goto_2

    :pswitch_2
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-virtual {v0}, Lc/v;->o()V

    iget-object p0, v0, Lc/v;->o:Lc/o;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lc/o;->n(I)V

    goto/16 :goto_2

    :pswitch_3
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-virtual {v0}, Lc/v;->o()V

    iget-object p0, v0, Lc/v;->o:Lc/o;

    const/4 p1, -0x5

    invoke-virtual {p0, p1}, Lc/o;->n(I)V

    goto/16 :goto_2

    :pswitch_4
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {v0, v1}, Lcom/d4trainer/plus/GamepadManager;->cycleCategoryTab(Lc/v;I)V

    goto/16 :goto_2

    :pswitch_5
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {v0, v4}, Lcom/d4trainer/plus/GamepadManager;->cycleCategoryTab(Lc/v;I)V

    goto/16 :goto_2

    :pswitch_6
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    iget-object p0, v0, Lc/v;->n:Lc/C;

    if-eqz p0, :cond_f

    iget-object p0, v0, Lc/v;->n:Lc/C;

    iget-object p0, p0, Lc/C;->c:Landroid/widget/EditText;

    if-eqz p0, :cond_f

    iget-object p0, v0, Lc/v;->n:Lc/C;

    iget-object p0, p0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->hasFocus()Z

    move-result p0

    if-eqz p0, :cond_f

    iget-object p0, v0, Lc/v;->i:Ljava/lang/String;

    if-eqz p0, :cond_e

    iget-object p0, v0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_f

    :cond_e
    iget-object p0, v0, Lc/v;->n:Lc/C;

    invoke-virtual {p0}, Lc/C;->b()V

    goto :goto_2

    :cond_f
    invoke-static {v0}, Lc/v;->b(Lc/v;)V

    goto :goto_2

    :pswitch_7
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    iget-object p0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_10

    invoke-static {v0, p0}, Lc/v;->a(Lc/v;Le/h;)V

    :cond_10
    goto :goto_2

    :pswitch_8
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    iget-object p0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_11

    invoke-virtual {v0, v1, p0}, Lc/v;->c(ILe/h;)V

    :cond_11
    goto :goto_2

    :pswitch_9
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    iget-object p0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->k()Le/h;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-virtual {v0, v4, p0}, Lc/v;->c(ILe/h;)V

    :cond_12
    goto :goto_2

    :pswitch_a
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    if-nez p1, :cond_13

    invoke-virtual {v0}, Lc/v;->o()V

    :cond_13
    iget-object p0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {p0, v1}, Lc/o;->n(I)V

    goto :goto_2

    :pswitch_b
    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isMenuNavActive(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_15

    if-nez p1, :cond_14

    invoke-virtual {v0}, Lc/v;->o()V

    :cond_14
    iget-object p0, v0, Lc/v;->o:Lc/o;

    invoke-virtual {p0, v4}, Lc/o;->n(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :cond_15
    :goto_2
    nop

    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static handleToggleMenu(Lc/v;)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->dismiss()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lc/v;->v:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Lc/v;->t(Z)V

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->setMenuOpenDirect(Z)V

    invoke-virtual {p0}, Lc/v;->g()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->k(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static handleViewTreeGamepad(Lc/v;Landroid/view/View;IZ)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x7

    const/4 v1, 0x0

    if-ne p2, v0, :cond_6

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    if-eqz p3, :cond_1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GamepadManager;->dismissModalSheet(Lc/v;Landroid/view/View;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    :cond_2
    instance-of p1, v1, Landroid/widget/EditText;

    if-eqz p1, :cond_4

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->hideImeForView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    if-eqz p0, :cond_3

    iget-boolean p0, p0, Lc/v;->w:Z

    :cond_3
    return-void

    :cond_4
    if-eqz p0, :cond_5

    invoke-static {p0}, Lc/v;->b(Lc/v;)V

    :cond_5
    :goto_0
    return-void

    :cond_6
    sget-object p3, Lcom/d4trainer/plus/GamepadManager;->sLastPanelRootRef:Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_7

    sget-object p3, Lcom/d4trainer/plus/GamepadManager;->sLastPanelRootRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    goto :goto_1

    :cond_7
    move-object p3, v1

    :goto_1
    const/4 v0, 0x0

    if-eq p3, p1, :cond_8

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p3, Lcom/d4trainer/plus/GamepadManager;->sLastPanelRootRef:Ljava/lang/ref/WeakReference;

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sFocusFallbackIdx:I

    :cond_8
    sget-object p3, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-static {p1, p3}, Lcom/d4trainer/plus/GamepadManager;->collectFocusableViews(Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object p3, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-nez p3, :cond_9

    return-void

    :cond_9
    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_a

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    :cond_a
    const/4 v2, -0x1

    if-eqz v1, :cond_b

    sget-object v3, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    goto :goto_2

    :cond_b
    move v3, v2

    :goto_2
    const/4 v4, 0x6

    if-gez v3, :cond_e

    invoke-virtual {p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_c

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    move v3, p1

    goto :goto_3

    :cond_c
    move v3, v2

    :goto_3
    if-ltz v3, :cond_d

    nop

    goto :goto_4

    :cond_d
    sget p1, Lcom/d4trainer/plus/GamepadManager;->sFocusFallbackIdx:I

    add-int/lit8 v1, p3, -0x1

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result v3

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroid/view/View;

    invoke-static {v1, v3}, Lcom/d4trainer/plus/GamepadManager;->setPanelFocus(Landroid/view/View;I)V

    if-eq p2, v4, :cond_e

    return-void

    :cond_e
    :goto_4
    const/4 p1, 0x1

    if-ne p2, v4, :cond_13

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Lc/v;->o()V

    :cond_f
    instance-of p2, v1, Landroid/widget/EditText;

    if-eqz p2, :cond_12

    if-eqz p0, :cond_10

    iget-boolean p2, p0, Lc/v;->w:Z

    if-nez p2, :cond_10

    invoke-virtual {p0, p1}, Lc/v;->u(Z)V

    :cond_10
    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    :try_start_0
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    if-eqz p0, :cond_11

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->length()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    :cond_11
    :goto_5
    nop

    invoke-virtual {v1}, Landroid/widget/EditText;->performClick()Z

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->showImeForView(Landroid/view/View;)V

    goto :goto_6

    :cond_12
    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    :goto_6
    return-void

    :cond_13
    const/4 v4, 0x4

    const/4 v5, 0x5

    if-eq p2, v4, :cond_14

    if-ne p2, v5, :cond_16

    :cond_14
    instance-of v4, v1, Landroid/widget/SeekBar;

    if-eqz v4, :cond_16

    check-cast v1, Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    div-int/lit8 p3, p0, 0x19

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    if-ne p2, v5, :cond_15

    goto :goto_7

    :cond_15
    neg-int p1, p1

    :goto_7
    add-int/2addr p3, p1

    invoke-static {p3, v0, p0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void

    :cond_16
    nop

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    return-void

    :pswitch_1
    sub-int/2addr p3, p1

    add-int/2addr v3, v5

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_8

    :pswitch_2
    sub-int/2addr v3, v5

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_8

    :pswitch_3
    add-int/2addr v3, p1

    rem-int p1, v3, p3

    goto :goto_8

    :pswitch_4
    sub-int/2addr v3, p1

    add-int/2addr v3, p3

    rem-int p1, v3, p3

    goto :goto_8

    :pswitch_5
    sget-object p2, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-static {p2, v3, p1}, Lcom/d4trainer/plus/GamepadManager;->findVerticalNeighbor(Ljava/util/ArrayList;II)I

    move-result p1

    goto :goto_8

    :pswitch_6
    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-static {p1, v3, v2}, Lcom/d4trainer/plus/GamepadManager;->findVerticalNeighbor(Ljava/util/ArrayList;II)I

    move-result p1

    nop

    :goto_8
    if-eqz p0, :cond_17

    invoke-virtual {p0}, Lc/v;->o()V

    :cond_17
    instance-of p0, v1, Landroid/widget/EditText;

    if-eqz p0, :cond_18

    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result p0

    if-eqz p0, :cond_18

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->hideImeForView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    :cond_18
    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->sNavViews:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GamepadManager;->setPanelFocus(Landroid/view/View;I)V

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->scrollAncestorToView(Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static hasInteractiveChild(Landroid/view/ViewGroup;)Z
    .locals 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->isClickable()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_3

    :cond_1
    instance-of v4, v3, Landroid/widget/SeekBar;

    if-nez v4, :cond_3

    instance-of v4, v3, Landroid/widget/EditText;

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v3}, Lcom/d4trainer/plus/GamepadManager;->hasInteractiveChild(Landroid/view/ViewGroup;)Z

    move-result v3

    if-eqz v3, :cond_4

    return v5

    :cond_3
    :goto_1
    return v5

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return v1
.end method

.method private static hideImeForView(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void
.end method

.method public static isAnalogModesEnabled(Lc/v;)Z
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "gp_analog_modes"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isBlockGameInMenu(Lc/v;)Z
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    const-string v1, "gp_block_game"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static isEnabled(Lc/v;)Z
    .locals 2

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    const/4 v1, 0x1

    if-ltz v0, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    const-string v0, "gp_enabled"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput p0, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    return p0
.end method

.method private static isGamepadKeyEvent(Landroid/view/KeyEvent;I)Z
    .locals 2

    const/16 v0, 0x60

    const/4 v1, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x6e

    if-gt p1, v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getSource()I

    move-result p0

    and-int/lit16 p1, p0, 0x401

    const/16 v0, 0x401

    if-ne p1, v0, :cond_1

    return v1

    :cond_1
    const p1, 0x1000010

    and-int v0, p0, p1

    if-ne v0, p1, :cond_2

    return v1

    :cond_2
    const/16 p1, 0x201

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static isMenuNavActive(Lc/v;)Z
    .locals 1

    if-eqz p0, :cond_0

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lc/v;->v:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isStickNavEnabled(Lc/v;)Z
    .locals 2

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    const/4 v1, 0x1

    if-ltz v0, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    const-string v0, "gp_stick_nav"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput p0, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    return p0
.end method

.method private static keyCodeToBit(I)I
    .locals 0

    sparse-switch p0, :sswitch_data_0

    const/4 p0, 0x0

    return p0

    :sswitch_0
    const/16 p0, 0x800

    return p0

    :sswitch_1
    const/16 p0, 0x400

    return p0

    :sswitch_2
    const/16 p0, 0x200

    return p0

    :sswitch_3
    const/16 p0, 0x100

    return p0

    :sswitch_4
    const/16 p0, 0x80

    return p0

    :sswitch_5
    const/16 p0, 0x40

    return p0

    :sswitch_6
    const/16 p0, 0x20

    return p0

    :sswitch_7
    const/16 p0, 0x10

    return p0

    :sswitch_8
    const/16 p0, 0x8

    return p0

    :sswitch_9
    const/4 p0, 0x4

    return p0

    :sswitch_a
    const/4 p0, 0x2

    return p0

    :sswitch_b
    const/4 p0, 0x1

    return p0

    :sswitch_c
    const p0, 0x8000

    return p0

    :sswitch_d
    const/16 p0, 0x4000

    return p0

    :sswitch_e
    const/16 p0, 0x2000

    return p0

    :sswitch_f
    const/16 p0, 0x1000

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x13 -> :sswitch_f
        0x14 -> :sswitch_e
        0x15 -> :sswitch_d
        0x16 -> :sswitch_c
        0x60 -> :sswitch_b
        0x61 -> :sswitch_a
        0x63 -> :sswitch_9
        0x64 -> :sswitch_8
        0x66 -> :sswitch_7
        0x67 -> :sswitch_6
        0x68 -> :sswitch_5
        0x69 -> :sswitch_4
        0x6a -> :sswitch_3
        0x6b -> :sswitch_2
        0x6c -> :sswitch_1
        0x6d -> :sswitch_0
    .end sparse-switch
.end method

.method public static onOverlayDetached()V
    .locals 3

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayHatBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayTrigBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayPrevBits:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayOpenFired:Z

    return-void
.end method

.method public static onOverlayKeyEvent(Lc/v;Landroid/view/KeyEvent;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    iget-boolean v1, p0, Lc/v;->u:Z

    if-eqz v1, :cond_8

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isEnabled(Lc/v;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    :cond_0
    sput-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->keyCodeToBit(I)I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    const/16 v2, 0x17

    if-ne v1, v2, :cond_1

    invoke-static {p1, v1}, Lcom/d4trainer/plus/GamepadManager;->isGamepadKeyEvent(Landroid/view/KeyEvent;I)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    invoke-static {p1, v1}, Lcom/d4trainer/plus/GamepadManager;->isGamepadKeyEvent(Landroid/view/KeyEvent;I)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_4

    move v4, v3

    goto :goto_1

    :cond_4
    move v4, v0

    :goto_1
    if-eqz v4, :cond_5

    sget v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    or-int/2addr v1, v2

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    goto :goto_2

    :cond_5
    if-ne v1, v3, :cond_7

    sget v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    not-int v2, v2

    and-int/2addr v1, v2

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    :goto_2
    sget v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    sget v2, Lcom/d4trainer/plus/GamepadManager;->sOverlayHatBits:I

    or-int/2addr v1, v2

    sget v2, Lcom/d4trainer/plus/GamepadManager;->sOverlayTrigBits:I

    or-int/2addr v1, v2

    if-eqz v4, :cond_6

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_6

    move v0, v3

    :cond_6
    invoke-static {p0, v1, v0}, Lcom/d4trainer/plus/GamepadManager;->processOverlayGamepadBits(Lc/v;IZ)V

    return v3

    :cond_7
    return v0

    :cond_8
    :goto_3
    return v0
.end method

.method public static onOverlayMotionEvent(Lc/v;Landroid/view/MotionEvent;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_f

    if-eqz p1, :cond_f

    iget-boolean v1, p0, Lc/v;->u:Z

    if-eqz v1, :cond_f

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isEnabled(Lc/v;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v1

    const/16 v2, 0x10

    and-int/2addr v1, v2

    if-nez v1, :cond_1

    return v0

    :cond_1
    sput-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    nop

    const/16 v1, 0xf

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/high16 v3, -0x41000000    # -0.5f

    cmpg-float v4, v1, v3

    const/high16 v5, 0x3f000000    # 0.5f

    if-gez v4, :cond_2

    const/16 v1, 0x4000

    goto :goto_0

    :cond_2
    cmpl-float v1, v1, v5

    if-lez v1, :cond_3

    const v1, 0x8000

    goto :goto_0

    :cond_3
    move v1, v0

    :goto_0
    cmpg-float v3, v2, v3

    if-gez v3, :cond_4

    or-int/lit16 v1, v1, 0x1000

    goto :goto_1

    :cond_4
    cmpl-float v2, v2, v5

    if-lez v2, :cond_5

    or-int/lit16 v1, v1, 0x2000

    :cond_5
    :goto_1
    sput v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayHatBits:I

    nop

    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v2, 0x17

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/16 v2, 0x12

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/16 v3, 0x16

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3ee66666    # 0.45f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_6

    const/16 v1, 0x40

    goto :goto_2

    :cond_6
    move v1, v0

    :goto_2
    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    or-int/lit16 v1, v1, 0x80

    :cond_7
    sput v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayTrigBits:I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isStickNavEnabled(Lc/v;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    sget v5, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    const v6, 0x3e99999a    # 0.3f

    cmpg-float v7, v3, v6

    if-gez v7, :cond_8

    cmpg-float v6, v4, v6

    if-gez v6, :cond_8

    move v5, v0

    goto :goto_5

    :cond_8
    cmpl-float v6, v4, v3

    const/4 v7, 0x0

    const v8, 0x3f147ae1    # 0.58f

    if-ltz v6, :cond_a

    cmpl-float v6, v4, v8

    if-lez v6, :cond_a

    cmpg-float p1, p1, v7

    if-gez p1, :cond_9

    const/4 p1, 0x2

    goto :goto_3

    :cond_9
    const/4 p1, 0x3

    :goto_3
    move v5, p1

    goto :goto_5

    :cond_a
    cmpl-float p1, v3, v4

    if-lez p1, :cond_c

    cmpl-float p1, v3, v8

    if-lez p1, :cond_c

    cmpg-float p1, v1, v7

    if-gez p1, :cond_b

    const/4 p1, 0x4

    goto :goto_4

    :cond_b
    const/4 p1, 0x5

    :goto_4
    move v5, p1

    :cond_c
    :goto_5
    sget p1, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    if-eq v5, p1, :cond_d

    sput v5, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    if-eqz v5, :cond_d

    invoke-static {v5, v0}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_d
    goto :goto_6

    :cond_e
    sput v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    :goto_6
    sget p1, Lcom/d4trainer/plus/GamepadManager;->sOverlayKeyBits:I

    sget v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayHatBits:I

    or-int/2addr p1, v1

    sget v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayTrigBits:I

    or-int/2addr p1, v1

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/GamepadManager;->processOverlayGamepadBits(Lc/v;IZ)V

    return v2

    :cond_f
    :goto_7
    return v0
.end method

.method public static onSessionConnected(Lc/v;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sput-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/GameVersionDetector;->refreshFromStateFile(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onDataVersionChanged(Lc/v;)V

    :cond_1
    iget-object v0, p0, Lc/v;->d:La/d;

    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtClient;->attach(La/d;)V

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sCallbackBinder:Landroid/os/Binder;

    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtClient;->registerGamepadCallback(Landroid/os/IBinder;)V

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpawnSettingsToNative(Lc/v;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sMenuStateInitialized:Z

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    return-void
.end method

.method public static onSessionEnded()V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->onOverlayDetached()V

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sMenuStateInitialized:Z

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sLastPushedMenuOpen:Z

    return-void
.end method

.method public static onTrainerDestroy()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->onSessionEnded()V

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    sput-object v0, Lcom/d4trainer/plus/GamepadManager;->sLastPanelRootRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static prefs(Lc/v;)Landroid/content/SharedPreferences;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->c:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static processOverlayGamepadBits(Lc/v;IZ)V
    .locals 7

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayPrevBits:I

    not-int v0, v0

    and-int/2addr v0, p1

    sput p1, Lcom/d4trainer/plus/GamepadManager;->sOverlayPrevBits:I

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    and-int v2, p1, p0

    if-ne v2, p0, :cond_1

    sget-boolean p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayOpenFired:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    sput-boolean p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayOpenFired:Z

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->setOverlayRepeatDir(I)V

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_0
    return-void

    :cond_1
    sput-boolean v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayOpenFired:Z

    nop

    and-int/lit16 p0, p1, 0x1000

    const/4 v2, 0x5

    const v3, 0x8000

    const/4 v4, 0x3

    const/4 v5, 0x4

    const/4 v6, 0x2

    if-eqz p0, :cond_2

    move p0, v6

    goto :goto_0

    :cond_2
    and-int/lit16 p0, p1, 0x2000

    if-eqz p0, :cond_3

    move p0, v4

    goto :goto_0

    :cond_3
    and-int/lit16 p0, p1, 0x4000

    if-eqz p0, :cond_4

    move p0, v5

    goto :goto_0

    :cond_4
    and-int p0, p1, v3

    if-eqz p0, :cond_5

    move p0, v2

    goto :goto_0

    :cond_5
    sget p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    if-eqz p0, :cond_6

    sget p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayStickDir:I

    goto :goto_0

    :cond_6
    move p0, v1

    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->setOverlayRepeatDir(I)V

    if-nez p2, :cond_12

    if-eqz v0, :cond_12

    and-int/lit16 p0, v0, 0x1000

    if-eqz p0, :cond_7

    invoke-static {v6, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_7
    and-int/lit16 p0, v0, 0x2000

    if-eqz p0, :cond_8

    invoke-static {v4, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_8
    and-int/lit16 p0, v0, 0x4000

    if-eqz p0, :cond_9

    invoke-static {v5, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_9
    and-int p0, v0, v3

    if-eqz p0, :cond_a

    invoke-static {v2, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_a
    and-int/lit8 p0, v0, 0x1

    if-eqz p0, :cond_b

    const/4 p0, 0x6

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_b
    and-int/lit8 p0, v0, 0x2

    if-eqz p0, :cond_c

    const/4 p0, 0x7

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_c
    and-int/lit8 p0, v0, 0x4

    if-eqz p0, :cond_d

    const/16 p0, 0xc

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_d
    and-int/lit8 p0, v0, 0x8

    if-eqz p0, :cond_e

    const/16 p0, 0xd

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_e
    and-int/lit8 p0, v0, 0x10

    if-eqz p0, :cond_f

    const/16 p0, 0x8

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_f
    and-int/lit8 p0, v0, 0x20

    if-eqz p0, :cond_10

    const/16 p0, 0x9

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_10
    and-int/lit8 p0, v0, 0x40

    if-eqz p0, :cond_11

    const/16 p0, 0xa

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_11
    and-int/lit16 p0, v0, 0x80

    if-eqz p0, :cond_12

    const/16 p0, 0xb

    invoke-static {p0, v1}, Lcom/d4trainer/plus/GamepadManager;->handleEventOnMain(II)V

    :cond_12
    return-void
.end method

.method public static pushConfig(Lc/v;)V
    .locals 5

    if-nez p0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    :cond_0
    if-nez p0, :cond_1

    return-void

    :cond_1
    const/16 v0, 0xd

    new-array v0, v0, [I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isEnabled(Lc/v;)Z

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result v3

    aget v1, v1, v3

    const/4 v3, 0x1

    aput v1, v0, v3

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isBlockGameInMenu(Lc/v;)Z

    move-result v1

    const/4 v3, 0x2

    aput v1, v0, v3

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isStickNavEnabled(Lc/v;)Z

    move-result v1

    const/4 v3, 0x3

    aput v1, v0, v3

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->isAnalogModesEnabled(Lc/v;)Z

    move-result v1

    const/4 v3, 0x4

    aput v1, v0, v3

    nop

    :goto_0
    const/16 v1, 0x8

    if-ge v2, v1, :cond_2

    add-int/lit8 v1, v2, 0x5

    sget-object v3, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_MASKS:[I

    invoke-static {p0, v2}, Lcom/d4trainer/plus/GamepadManager;->getSlotInputIndex(Lc/v;I)I

    move-result v4

    aget v3, v3, v4

    aput v3, v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtClient;->pushGamepadConfig([I)V

    return-void
.end method

.method public static resetDefaults(Lc/v;)V
    .locals 7

    const/4 v0, 0x1

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    const/4 v1, 0x0

    sput v1, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    sput v0, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v2

    const/16 v3, 0x8

    if-eqz v2, :cond_1

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "gp_enabled"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v4, "gp_open_combo"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v4, "gp_block_game"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v4, "gp_stick_nav"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v4, "gp_analog_modes"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "gp_slot_in_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_IN:[I

    aget v6, v6, v4

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "gp_slot_fn_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_FN:[I

    aget v6, v6, v4

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const-string v4, "gp_slots_mig_v"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sSlotsMigrated:Z

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    if-eqz p0, :cond_3

    iget-object v2, p0, Lc/v;->e:Le/i;

    if-eqz v2, :cond_3

    const-string v2, "ext_gp_enable"

    invoke-static {p0, v2, v0}, Lcom/d4trainer/plus/GamepadManager;->syncToggleItem(Lc/v;Ljava/lang/String;Z)V

    const-string v2, "ext_gp_open_combo"

    invoke-static {p0, v2, v1}, Lcom/d4trainer/plus/GamepadManager;->syncOptionItem(Lc/v;Ljava/lang/String;I)V

    const-string v2, "ext_gp_block"

    invoke-static {p0, v2, v0}, Lcom/d4trainer/plus/GamepadManager;->syncToggleItem(Lc/v;Ljava/lang/String;Z)V

    const-string v2, "ext_gp_stick"

    invoke-static {p0, v2, v0}, Lcom/d4trainer/plus/GamepadManager;->syncToggleItem(Lc/v;Ljava/lang/String;Z)V

    const-string v2, "ext_gp_analog"

    invoke-static {p0, v2, v0}, Lcom/d4trainer/plus/GamepadManager;->syncToggleItem(Lc/v;Ljava/lang/String;Z)V

    nop

    :goto_1
    if-ge v1, v3, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_gp_s_in_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_IN:[I

    aget v2, v2, v1

    invoke-static {p0, v0, v2}, Lcom/d4trainer/plus/GamepadManager;->syncOptionItem(Lc/v;Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_gp_s_fn_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/d4trainer/plus/GamepadManager;->DEFAULT_SLOT_FN:[I

    aget v2, v2, v1

    invoke-static {p0, v0, v2}, Lcom/d4trainer/plus/GamepadManager;->syncOptionItem(Lc/v;Ljava/lang/String;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    :cond_3
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method private static scrollAncestorToView(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_4

    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_3

    check-cast v0, Landroid/widget/ScrollView;

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p0, v1}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    sget-object v3, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p0

    if-ge v3, v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, v4, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p0

    if-le v1, v2, :cond_2

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sTmpRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result p0

    sub-int/2addr v1, p0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, v4, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    return-void

    :cond_3
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static setAnalogModesEnabled(Lc/v;Z)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gp_analog_modes"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method public static setBlockGameInMenu(Lc/v;Z)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gp_block_game"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method public static setEnabled(Lc/v;Z)V
    .locals 2

    sput p1, Lcom/d4trainer/plus/GamepadManager;->sCachedEnabled:I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gp_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method public static setMenuOpenDirect(Z)V
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/TouchControlHud;->onMenuOpenChanged(Z)V

    sget-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sMenuStateInitialized:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sLastPushedMenuOpen:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/GamepadManager;->sMenuStateInitialized:Z

    sput-boolean p0, Lcom/d4trainer/plus/GamepadManager;->sLastPushedMenuOpen:Z

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtClient;->pushMenuState(Z)V

    return-void
.end method

.method public static setOpenComboIndex(Lc/v;I)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/GamepadManager;->sCachedOpenComboIdx:I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gp_open_combo"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method private static setOverlayRepeatDir(I)V
    .locals 3

    sget v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    sput p0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatDir:I

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p0, :cond_1

    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->sOverlayRepeatTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x136

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method private static setPanelFocus(Landroid/view/View;I)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    sput p1, Lcom/d4trainer/plus/GamepadManager;->sFocusFallbackIdx:I

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusedViewRef:Ljava/lang/ref/WeakReference;

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sput-object p1, Lcom/d4trainer/plus/GamepadManager;->sSavedPrevFg:Landroid/graphics/drawable/Drawable;

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    if-nez p1, :cond_1

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    sput-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    const v0, 0x1878c4ff

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x400ccccd    # 2.2f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v1, -0x873b01

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1
    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->sFocusRing:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static setSlotFnIndex(Lc/v;II)V
    .locals 2

    if-ltz p1, :cond_2

    const/16 v0, 0x8

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_IDS:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "gp_slot_fn_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static setSlotInputIndex(Lc/v;II)V
    .locals 3

    if-ltz p1, :cond_4

    const/16 v0, 0x8

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_MASKS:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lcom/d4trainer/plus/GamepadManager;->clamp(III)I

    move-result p2

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->ensureSlotsMigrated(Landroid/content/SharedPreferences;)V

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gp_slot_in_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    sget-object p1, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_MASKS:[I

    aget p1, p1, p2

    sget-object p2, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_MASKS:[I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result v0

    aget p2, p2, v0

    if-eqz p1, :cond_2

    if-ne p1, p2, :cond_2

    if-eqz p0, :cond_2

    const-string p1, "Same input as Open/Close Menu trigger"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    and-int/lit8 p2, p1, 0x10

    if-eqz p2, :cond_3

    const p2, 0xf000

    and-int/2addr p1, p2

    if-eqz p1, :cond_3

    if-eqz p0, :cond_3

    const-string p1, "Note: LB + D-Pad conflicts with GTA V Weapon Wheel"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_3
    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static setStickNavEnabled(Lc/v;Z)V
    .locals 2

    sput p1, Lcom/d4trainer/plus/GamepadManager;->sCachedStickNav:I

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->prefs(Lc/v;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gp_stick_nav"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->pushConfig(Lc/v;)V

    return-void
.end method

.method private static showImeForView(Landroid/view/View;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void
.end method

.method public static syncMenuState(Lc/v;)V
    .locals 1

    if-eqz p0, :cond_0

    sput-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/GamepadManager;->sHost:Lc/v;

    :goto_0
    if-eqz p0, :cond_2

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_2

    iget-boolean p0, p0, Lc/v;->v:Z

    if-eqz p0, :cond_3

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 p0, 0x1

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    :goto_1
    if-nez p0, :cond_5

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->clearPanelFocus()V

    :cond_5
    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->setMenuOpenDirect(Z)V

    return-void
.end method

.method private static syncOptionItem(Lc/v;Ljava/lang/String;I)V
    .locals 0

    iget-object p0, p0, Lc/v;->e:Le/i;

    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/d;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Le/d;->d(IZ)V

    :cond_0
    return-void
.end method

.method private static syncToggleItem(Lc/v;Ljava/lang/String;Z)V
    .locals 0

    iget-object p0, p0, Lc/v;->e:Le/i;

    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/d;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Le/d;->b(ZZ)V

    :cond_0
    return-void
.end method

.method private static toggleCurrentFavorite(Lc/v;)V
    .locals 6

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->k()Le/h;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-boolean v1, v0, Le/h;->b:Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Le/h;->a:Le/d;

    if-eqz v1, :cond_a

    iget-object v1, v0, Le/h;->a:Le/d;

    invoke-static {v1}, Lc/o;->m(Le/d;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    :cond_1
    iget-object v0, v0, Le/h;->a:Le/d;

    iget-object v0, v0, Le/d;->a:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-virtual {p0}, Lc/v;->o()V

    iget-object v1, p0, Lc/v;->c:Lf/a;

    const-string v2, ""

    const-string v3, "favourites_csv"

    invoke-virtual {v1, v3, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_3

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    goto :goto_0

    :cond_4
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v2, v4, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x32

    const/4 v4, 0x1

    if-le v0, v1, :cond_6

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    nop

    :goto_2
    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v2}, Lf/a;->j(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lc/v;->o:Lc/o;

    iget-object v0, v0, Lc/o;->G:Ljava/util/HashSet;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->o:Lc/o;

    iget-object v0, v0, Lc/o;->G:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    iget-object v0, p0, Lc/v;->o:Lc/o;

    iget-object v0, v0, Lc/o;->G:Ljava/util/HashSet;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    :cond_7
    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->invalidate()V

    if-eqz v4, :cond_8

    const-string v0, "Pinned to Favourites"

    goto :goto_3

    :cond_8
    const-string v0, "Removed from Favourites"

    :goto_3
    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_9
    :goto_4
    return-void

    :cond_a
    :goto_5
    return-void

    :cond_b
    :goto_6
    return-void
.end method
