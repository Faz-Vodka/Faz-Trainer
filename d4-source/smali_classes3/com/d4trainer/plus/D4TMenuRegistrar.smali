.class public final Lcom/d4trainer/plus/D4TMenuRegistrar;
.super Ljava/lang/Object;
.source "D4TMenuRegistrar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;,
        Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;,
        Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;
    }
.end annotation


# static fields
.field private static final ALPHA_LABELS:[Ljava/lang/String;

.field private static final ALPHA_VALS:[I

.field private static final BULLET_SWAPS:[Ljava/lang/String;

.field private static final BULLET_SWAP_NAMES:[Ljava/lang/String;

.field private static final CAM_MODES:[Ljava/lang/String;

.field private static final CLOUDS:[Ljava/lang/String;

.field private static final FX_GUN_MODES:[Ljava/lang/String;

.field private static final HEADLIGHT_MODES:[Ljava/lang/String;

.field private static final LOOP_PTFX_MODES:[Ljava/lang/String;

.field private static final MOODS:[Ljava/lang/String;

.field private static final NEON_NAMES:[Ljava/lang/String;

.field private static final NEON_RGB:[[I

.field private static final ORIG_TEXTS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PAINT_FINISHES:[Ljava/lang/String;

.field private static final PAINT_IDS:[I

.field private static final PAINT_NAMES:[Ljava/lang/String;

.field private static final PED_SHOOTERS:[Ljava/lang/String;

.field private static final PLATE_PRESETS:[Ljava/lang/String;

.field private static final PLATE_STYLES:[Ljava/lang/String;

.field public static final PREF_SPAWN_AT_PLAYER:Ljava/lang/String; = "sp_at_player"

.field private static final RGB_PRESETS:[[I

.field private static final RGB_PRESET_NAMES:[Ljava/lang/String;

.field private static final SIGNALS:[Ljava/lang/String;

.field private static final TIMECYCLES:[Ljava/lang/String;

.field private static final TYPE_ACTION:I = 0x3

.field private static final TYPE_HEADER:I = 0xb

.field private static final TYPE_INFO:I = 0xa

.field private static final TYPE_OPTION:I = 0x5

.field private static final TYPE_SLIDER:I = 0x4

.field private static final TYPE_SUBMENU:I = 0x1

.field private static final TYPE_TEXT:I = 0x7

.field private static final TYPE_TOGGLE:I = 0x2

.field private static final TYRE_SMOKE_NAMES:[Ljava/lang/String;

.field private static final TYRE_SMOKE_RGB:[[I

.field private static final VEH_SHOOTERS:[Ljava/lang/String;

.field private static final WALKS:[Ljava/lang/String;

.field private static final WARD_MODE_COMP:I = 0x0

.field private static final WARD_MODE_COMP_TEX:I = 0x1

.field private static final WARD_MODE_PROP:I = 0x2

.field private static final WARD_MODE_PROP_TEX:I = 0x3

.field private static final WARD_SLOT_COMP_TEX:I = 0xc

.field private static final WARD_SLOT_COUNT:I = 0x13

.field private static final WARD_SLOT_PROP_TEX:I = 0x12

.field private static final WEAP_TINTS:[Ljava/lang/String;

.field private static final WHEEL_TYPES:[Ljava/lang/String;

.field private static final WINDOW_TINTS:[Ljava/lang/String;

.field private static final XENON_COLORS:[Ljava/lang/String;

.field private static volatile cameraEpoch:I

.field private static pendingRefresh:Ljava/lang/Runnable;

.field private static final requested:[I

.field private static sForgeToggleItem:Le/d;

.field private static sGravToggleItem:Le/d;

.field private static sGuideNitroRow:Le/d;

.field private static sGuideOpenRow:Le/d;

.field private static sLengthSliderItem:Le/d;

.field private static volatile sMainHandler:Landroid/os/Handler;

.field private static volatile sVehFilterRunning:Z

.field private static final sWardItems:[Le/d;

.field private static final sWardLastIdx:[I

.field private static final sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

.field private static sWidthSliderItem:Le/d;

.field private static selectionSerial:I

.field private static topDown:Le/d;

.field private static wardrobeGeneration:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetALPHA_VALS()[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->ALPHA_VALS:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetBULLET_SWAP_NAMES()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->BULLET_SWAP_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetCLOUDS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->CLOUDS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetNEON_RGB()[[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->NEON_RGB:[[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPAINT_IDS()[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_IDS:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPED_SHOOTERS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PED_SHOOTERS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPLATE_PRESETS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PLATE_PRESETS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRGB_PRESETS()[[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->RGB_PRESETS:[[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTIMECYCLES()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->TIMECYCLES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTYRE_SMOKE_RGB()[[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->TYRE_SMOKE_RGB:[[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetVEH_SHOOTERS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->VEH_SHOOTERS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetpendingRefresh()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetrequested()[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->requested:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsForgeToggleItem()Le/d;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sForgeToggleItem:Le/d;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsGravToggleItem()Le/d;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGravToggleItem:Le/d;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsMainHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsWardItems()[Le/d;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsWardLastIdx()[I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLastIdx:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsWardLists()[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetselectionSerial()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->selectionSerial:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetwardrobeGeneration()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->wardrobeGeneration:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputpendingRefresh(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsMainHandler(Landroid/os/Handler;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsVehFilterRunning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sVehFilterRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputselectionSerial(I)V
    .locals 0

    sput p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->selectionSerial:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyWardrobeCompanionPayload(Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->applyWardrobeCompanionPayload(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcollectSpawnFlags(Lc/v;)I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->collectSpawnFlags(Lc/v;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdismissTouchHudIfMode(I)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->dismissTouchHudIfMode(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smexitOtherTouchHudMode(I)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->exitOtherTouchHudMode(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisOnlineBlocked(Lc/v;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smrunWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->runWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsyncSizeSliders(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSizeSliders(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsyncWardrobeSelectors(Lc/v;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsyncWardrobeSelectors(Lc/v;ZI)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtoastOnlineBlocked(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->toastOnlineBlocked(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateWardrobeSlotState(III)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateWardrobeSlotState(III)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 27

    const-string v6, "Stressed"

    const-string v7, "Sulking"

    const-string v0, "Normal"

    const-string v1, "Aiming"

    const-string v2, "Angry"

    const-string v3, "Drunk"

    const-string v4, "Happy"

    const-string v5, "Injured"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->MOODS:[Ljava/lang/String;

    const-string v11, "Fire"

    const-string v12, "Tough Guy"

    const-string v1, "Default"

    const-string v2, "Drunk"

    const-string v3, "Gangster"

    const-string v4, "Female"

    const-string v5, "Injured"

    const-string v6, "Fat"

    const-string v7, "Business"

    const-string v8, "Hobo"

    const-string v9, "Swagger"

    const-string v10, "Alien"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->WALKS:[Ljava/lang/String;

    const-string v9, "Bloom"

    const-string v10, "MP_corona_switch"

    const-string v1, "Default"

    const-string v2, "cinema"

    const-string v3, "NG_filmic01"

    const-string v4, "stoned"

    const-string v5, "underwater"

    const-string v6, "UFO"

    const-string v7, "REDMIST"

    const-string v8, "hud_def_desat_Trevor"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->TIMECYCLES:[Ljava/lang/String;

    const-string v12, "Stormy 01"

    const-string v13, "Wispy"

    const-string v1, "Default"

    const-string v2, "Altostratus"

    const-string v3, "Cirrus"

    const-string v4, "Clear 01"

    const-string v5, "Cloudy 01"

    const-string v6, "Contrails"

    const-string v7, "Horizon"

    const-string v8, "Nimbus"

    const-string v9, "Puffs"

    const-string v10, "Rain"

    const-string v11, "Snowy 01"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->CLOUDS:[Ljava/lang/String;

    const-string v7, "insurgent"

    const-string v8, "bati"

    const-string v1, "Off"

    const-string v2, "adder"

    const-string v3, "zentorno"

    const-string v4, "rhino"

    const-string v5, "faggio"

    const-string v6, "lazer"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->VEH_SHOOTERS:[Ljava/lang/String;

    const-string v6, "s_m_y_swat_01"

    const-string v7, "s_m_m_movalien_01"

    const-string v1, "Off"

    const-string v2, "a_c_chop"

    const-string v3, "a_c_cow"

    const-string v4, "a_c_chimp"

    const-string v5, "s_m_y_clown_01"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PED_SHOOTERS:[Ljava/lang/String;

    const-string v7, "Railgun"

    const-string v8, "Molotov"

    const-string v1, "Off"

    const-string v2, "RPG Rocket"

    const-string v3, "Grenade"

    const-string v4, "Flare"

    const-string v5, "Firework"

    const-string v6, "Snowball"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->BULLET_SWAPS:[Ljava/lang/String;

    const-string v7, "WEAPON_RAILGUN"

    const-string v8, "WEAPON_MOLOTOV"

    const-string v1, "off"

    const-string v2, "WEAPON_RPG"

    const-string v3, "WEAPON_GRENADELAUNCHER"

    const-string v4, "WEAPON_FLAREGUN"

    const-string v5, "WEAPON_FIREWORK"

    const-string v6, "WEAPON_SNOWBALL"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->BULLET_SWAP_NAMES:[Ljava/lang/String;

    const-string v0, "Clown Burst"

    const-string v1, "Alien Plasma"

    const-string v2, "Off"

    const-string v3, "Fireworks"

    const-string v4, "Electric Sparks"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->FX_GUN_MODES:[Ljava/lang/String;

    const-string v8, "Water Splash"

    const-string v9, "Money Rain"

    const-string v3, "Off"

    const-string v4, "Clown Burst"

    const-string v5, "Firework Stars"

    const-string v6, "Alien Energy"

    const-string v7, "Electric Sparks"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->LOOP_PTFX_MODES:[Ljava/lang/String;

    const-string v9, "Orange"

    const-string v10, "Platinum"

    const-string v3, "Normal"

    const-string v4, "Green"

    const-string v5, "Gold"

    const-string v6, "Pink"

    const-string v7, "Army"

    const-string v8, "LSPD"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->WEAP_TINTS:[Ljava/lang/String;

    const-string v14, "Purple"

    const-string v15, "Blacklight"

    const-string v3, "White"

    const-string v4, "Blue"

    const-string v5, "Electric Blue"

    const-string v6, "Mint Green"

    const-string v7, "Lime Green"

    const-string v8, "Yellow"

    const-string v9, "Golden Shower"

    const-string v10, "Orange"

    const-string v11, "Red"

    const-string v12, "Pony Pink"

    const-string v13, "Hot Pink"

    filled-new-array/range {v3 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->XENON_COLORS:[Ljava/lang/String;

    const-string v0, "Always On"

    const-string v1, "High Beams"

    const-string v3, "Normal"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->HEADLIGHT_MODES:[Ljava/lang/String;

    const-string v8, "Limo"

    const-string v9, "Green"

    const-string v3, "None"

    const-string v4, "Pure Black"

    const-string v5, "Dark Smoke"

    const-string v6, "Light Smoke"

    const-string v7, "Stock"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->WINDOW_TINTS:[Ljava/lang/String;

    const-string v16, "Brushed Gold"

    const-string v17, "Matte Black"

    const-string v3, "Metallic Black"

    const-string v4, "Graphite"

    const-string v5, "Ice White"

    const-string v6, "Torino Red"

    const-string v7, "Formula Red"

    const-string v8, "Midnight Blue"

    const-string v9, "Ultra Blue"

    const-string v10, "Bright Green"

    const-string v11, "Race Yellow"

    const-string v12, "Sunrise Orange"

    const-string v13, "Hot Pink"

    const-string v14, "Schafter Purple"

    const-string v15, "Chrome"

    filled-new-array/range {v3 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_NAMES:[Ljava/lang/String;

    const/16 v0, 0xf

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_IDS:[I

    const-string v7, "Metal"

    const-string v8, "Chrome"

    const-string v3, "Normal"

    const-string v4, "Metallic"

    const-string v5, "Pearl"

    const-string v6, "Matte"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_FINISHES:[Ljava/lang/String;

    const-string v10, "Pure White"

    const-string v11, "Stealth Black"

    const-string v3, "Clear Custom RGB"

    const-string v4, "Ice Cyan"

    const-string v5, "Toxic Green"

    const-string v6, "Sunset Gold"

    const-string v7, "Candy Pink"

    const-string v8, "Midnight Violet"

    const-string v9, "Crimson Red"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->RGB_PRESET_NAMES:[Ljava/lang/String;

    const/4 v0, -0x1

    const/4 v1, 0x0

    filled-new-array {v0, v1, v1}, [I

    move-result-object v3

    const/16 v0, 0xdc

    const/16 v12, 0xff

    filled-new-array {v1, v0, v12}, [I

    move-result-object v4

    const/16 v13, 0x1e

    const/16 v14, 0x50

    filled-new-array {v13, v12, v14}, [I

    move-result-object v5

    const/16 v6, 0xb9

    const/16 v15, 0x14

    filled-new-array {v12, v6, v15}, [I

    move-result-object v6

    const/16 v7, 0x2d

    const/16 v8, 0xaf

    filled-new-array {v12, v7, v8}, [I

    move-result-object v7

    const/16 v8, 0x28

    const/16 v9, 0x7d

    filled-new-array {v9, v8, v12}, [I

    move-result-object v8

    const/16 v10, 0x12

    const/16 v11, 0x23

    const/16 v14, 0xeb

    filled-new-array {v14, v10, v11}, [I

    move-result-object v10

    move v11, v9

    move-object v9, v10

    filled-new-array {v12, v12, v12}, [I

    move-result-object v10

    const/16 v11, 0xa

    const/16 v0, 0xe

    const/16 v13, 0x8

    filled-new-array {v13, v11, v0}, [I

    move-result-object v11

    const/16 v0, 0x7d

    filled-new-array/range {v3 .. v11}, [[I

    move-result-object v3

    sput-object v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->RGB_PRESETS:[[I

    const-string v25, "Pink"

    const-string v26, "Black"

    const-string v18, "White"

    const-string v19, "Red"

    const-string v20, "Blue"

    const-string v21, "Yellow"

    const-string v22, "Orange"

    const-string v23, "Green"

    const-string v24, "Purple"

    filled-new-array/range {v18 .. v26}, [Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->TYRE_SMOKE_NAMES:[Ljava/lang/String;

    filled-new-array {v12, v12, v12}, [I

    move-result-object v18

    const/16 v3, 0xf4

    const/16 v4, 0x18

    filled-new-array {v3, v4, v4}, [I

    move-result-object v19

    const/16 v3, 0x5a

    filled-new-array {v15, v3, v12}, [I

    move-result-object v20

    const/16 v4, 0xe6

    filled-new-array {v12, v4, v15}, [I

    move-result-object v21

    filled-new-array {v12, v0, v1}, [I

    move-result-object v22

    const/16 v0, 0x3c

    filled-new-array {v15, v14, v0}, [I

    move-result-object v23

    const/16 v4, 0xa0

    const/16 v5, 0x1e

    filled-new-array {v4, v5, v12}, [I

    move-result-object v24

    const/16 v4, 0xb4

    filled-new-array {v12, v0, v4}, [I

    move-result-object v25

    filled-new-array {v15, v15, v15}, [I

    move-result-object v26

    filled-new-array/range {v18 .. v26}, [[I

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->TYRE_SMOKE_RGB:[[I

    const-string v24, "Gold"

    const-string v25, "Pure White"

    const-string v18, "Off"

    const-string v19, "Ice Cyan"

    const-string v20, "Electric Blue"

    const-string v21, "Crimson Red"

    const-string v22, "Neon Green"

    const-string v23, "Hot Pink"

    filled-new-array/range {v18 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->NEON_NAMES:[Ljava/lang/String;

    filled-new-array {v1, v1, v1, v1}, [I

    move-result-object v18

    const/4 v0, 0x1

    const/16 v5, 0xdc

    filled-new-array {v1, v5, v12, v0}, [I

    move-result-object v19

    const/16 v5, 0x50

    filled-new-array {v15, v5, v12, v0}, [I

    move-result-object v20

    const/16 v5, 0x1e

    filled-new-array {v12, v15, v5, v0}, [I

    move-result-object v21

    filled-new-array {v5, v12, v3, v0}, [I

    move-result-object v22

    filled-new-array {v12, v5, v4, v0}, [I

    move-result-object v23

    const/16 v3, 0xc8

    filled-new-array {v12, v3, v1, v0}, [I

    move-result-object v24

    filled-new-array {v12, v12, v12, v0}, [I

    move-result-object v25

    filled-new-array/range {v18 .. v25}, [[I

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->NEON_RGB:[[I

    const-string v10, "High End"

    const-string v11, "Benny\'s"

    const-string v3, "Sport"

    const-string v4, "Muscle"

    const-string v5, "Lowrider"

    const-string v6, "SUV"

    const-string v7, "Offroad"

    const-string v8, "Tuner"

    const-string v9, "Bike"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->WHEEL_TYPES:[Ljava/lang/String;

    const-string v7, "Blue/White 3"

    const-string v8, "Yankton"

    const-string v3, "Blue/White 1"

    const-string v4, "Yellow/Black"

    const-string v5, "Yellow/Blue"

    const-string v6, "Blue/White 2"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PLATE_STYLES:[Ljava/lang/String;

    const-string v9, "DRIFT"

    const-string v10, "VIP"

    const-string v3, "D4TRAINR"

    const-string v4, "LOSANTOS"

    const-string v5, "OUTLAW"

    const-string v6, "KING"

    const-string v7, "SPEED"

    const-string v8, "GHOST"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->PLATE_PRESETS:[Ljava/lang/String;

    const-string v0, "Right"

    const-string v3, "Hazards"

    const-string v4, "Left"

    filled-new-array {v2, v4, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->SIGNALS:[Ljava/lang/String;

    const-string v0, "Third Person Far"

    const-string v2, "First Person"

    const-string v3, "Third Person Near"

    const-string v4, "Third Person Mid"

    filled-new-array {v3, v4, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->CAM_MODES:[Ljava/lang/String;

    const-string v0, "25%"

    const-string v2, "0% Ghost"

    const-string v3, "100% Solid"

    const-string v4, "75%"

    const-string v5, "50%"

    filled-new-array {v3, v4, v5, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->ALPHA_LABELS:[Ljava/lang/String;

    const/16 v0, 0x7f

    const/16 v2, 0x3f

    const/16 v3, 0xbf

    filled-new-array {v12, v3, v0, v2, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->ALPHA_VALS:[I

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->ORIG_TEXTS:Ljava/util/WeakHashMap;

    const/16 v0, 0x13

    new-array v2, v0, [Le/d;

    sput-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    new-array v2, v0, [Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    sput-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    new-array v2, v0, [I

    sput-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLastIdx:[I

    new-array v0, v0, [I

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->requested:[I

    sput-boolean v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sVehFilterRunning:Z

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x6f
        0x1c
        0x1d
        0x8d
        0x46
        0x5c
        0x59
        0x26
        0x87
        0x91
        0x78
        0x9e
        0xc
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V
    .locals 3

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x3

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    sget-object p3, Le/j;->a:Le/j;

    invoke-virtual {v0, p3}, Le/b;->a(Le/j;)V

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    iget-object p3, p0, Lc/v;->e:Le/i;

    new-instance p4, Le/d;

    invoke-direct {p4, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p3, p4}, Le/i;->h(Le/d;)V

    iget-object p3, p0, Lc/v;->f:Lc/G;

    invoke-static {p0, p1, p2, p6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/a;)Le/a;

    move-result-object p0

    invoke-virtual {p3, p1, p0}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    move-object v0, p6

    new-instance p6, Lcom/d4trainer/plus/D4TMenuRegistrar$89;

    invoke-direct {p6, p0, v0, p7, p3}, Lcom/d4trainer/plus/D4TMenuRegistrar$89;-><init>(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {p0 .. p6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    return-void
.end method

.method private static addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Le/b;

    const/16 v1, 0xa

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    const-string p1, ""

    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    move-object p5, p1

    :goto_0
    iput-object p5, v0, Le/b;->h:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "guide info "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Le/b;->i:Ljava/lang/String;

    if-eqz p4, :cond_2

    goto :goto_1

    :cond_2
    move-object p4, p1

    :goto_1
    iput-object p4, v0, Le/b;->w:Ljava/lang/String;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    invoke-virtual {p0, p1}, Le/i;->h(Le/d;)V

    return-object p1

    :cond_3
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;
    .locals 3

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x5

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    sget-object p3, Le/j;->a:Le/j;

    invoke-virtual {v0, p3}, Le/b;->a(Le/j;)V

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    invoke-virtual {v0, p7, p6}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance p3, Le/d;

    invoke-direct {p3, v0}, Le/d;-><init>(Le/b;)V

    iget-object p4, p0, Lc/v;->e:Le/i;

    invoke-virtual {p4, p3}, Le/i;->h(Le/d;)V

    iget-object p4, p0, Lc/v;->f:Lc/G;

    invoke-static {p0, p1, p2, p8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p0

    invoke-virtual {p4, p1, p0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    return-object p3

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;
    .locals 9

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object p0

    return-object p0
.end method

.method private static addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/16 v1, 0xb

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    const-string p1, ""

    iput-object p1, v0, Le/b;->h:Ljava/lang/String;

    iput-object p1, v0, Le/b;->i:Ljava/lang/String;

    iget-object p0, p0, Lc/v;->e:Le/i;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p0, p1}, Le/i;->h(Le/d;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;
    .locals 13

    move-object v0, p2

    move-object/from16 v1, p3

    iget-object v2, p0, Lc/v;->e:Le/i;

    invoke-virtual {v2, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v2, v2, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Le/b;

    const/4 v2, 0x4

    invoke-direct {v3, p1, p2, v1, v2}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " > "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Le/b;->e:Ljava/lang/String;

    sget-object v1, Le/j;->a:Le/j;

    invoke-virtual {v3, v1}, Le/b;->a(Le/j;)V

    move-object/from16 v1, p4

    iput-object v1, v3, Le/b;->h:Ljava/lang/String;

    move-object/from16 v1, p5

    iput-object v1, v3, Le/b;->i:Ljava/lang/String;

    move-object/from16 v1, p15

    iput-object v1, v3, Le/b;->p:Ljava/lang/String;

    move-wide/from16 v4, p6

    move-wide/from16 v6, p8

    move-wide/from16 v8, p10

    move/from16 v10, p12

    move-wide/from16 v11, p13

    invoke-virtual/range {v3 .. v12}, Le/b;->c(DDDID)V

    new-instance v1, Le/d;

    invoke-direct {v1, v3}, Le/d;-><init>(Le/b;)V

    iget-object v2, p0, Lc/v;->e:Le/i;

    invoke-virtual {v2, v1}, Le/i;->h(Le/d;)V

    iget-object v2, p0, Lc/v;->f:Lc/G;

    move-object/from16 v3, p16

    invoke-static {p0, p1, p2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p0

    invoke-virtual {v2, p1, p0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    return-object v1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, p4, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object p3, v0, Le/b;->f:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    iput-object p5, v0, Le/b;->h:Ljava/lang/String;

    iput-object p6, v0, Le/b;->i:Ljava/lang/String;

    iget-object p0, p0, Lc/v;->e:Le/i;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p0, p1}, Le/i;->h(Le/d;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static addSubmenuLinkFront(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, p4, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object p3, v0, Le/b;->f:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " > "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    iput-object p5, v0, Le/b;->h:Ljava/lang/String;

    iput-object p6, v0, Le/b;->i:Ljava/lang/String;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    iget-object p3, p0, Lc/v;->e:Le/i;

    invoke-virtual {p3, p1}, Le/i;->h(Le/d;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    invoke-virtual {p0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object p2, p0, Le/l;->d:Ljava/util/ArrayList;

    if-eqz p2, :cond_1

    iget-object p2, p0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p0, p0, Le/l;->d:Ljava/util/ArrayList;

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private static addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;
    .locals 8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, p6

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    move-result-object p0

    return-object p0
.end method

.method private static addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;
    .locals 3

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x2

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Le/b;->e:Ljava/lang/String;

    sget-object p3, Le/j;->a:Le/j;

    invoke-virtual {v0, p3}, Le/b;->a(Le/j;)V

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    iput-boolean p6, v0, Le/b;->r:Z

    new-instance p3, Le/d;

    invoke-direct {p3, v0}, Le/d;-><init>(Le/b;)V

    iget-object p4, p0, Lc/v;->e:Le/i;

    invoke-virtual {p4, p3}, Le/i;->h(Le/d;)V

    iget-object p4, p0, Lc/v;->f:Lc/G;

    invoke-static {p0, p1, p2, p7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p0

    invoke-virtual {p4, p1, p0}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    return-object p3

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 3

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;-><init>(I)V

    new-instance v1, Le/b;

    const/4 v2, 0x5

    invoke-direct {v1, p2, p3, p4, v2}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, " > "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v1, Le/b;->e:Ljava/lang/String;

    sget-object p3, Le/j;->a:Le/j;

    invoke-virtual {v1, p3}, Le/b;->a(Le/j;)V

    iput-object p5, v1, Le/b;->h:Ljava/lang/String;

    iput-object p6, v1, Le/b;->i:Ljava/lang/String;

    iput-object v0, v1, Le/b;->q:Ljava/util/List;

    const/4 p3, 0x0

    iput p3, v1, Le/b;->t:I

    new-instance p4, Le/d;

    invoke-direct {p4, v1}, Le/d;-><init>(Le/b;)V

    sget-object p5, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    aput-object p4, p5, p1

    sget-object p5, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    aput-object v0, p5, p1

    sget-object p5, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLastIdx:[I

    aput p3, p5, p1

    iget-object p3, p0, Lc/v;->e:Le/i;

    invoke-virtual {p3, p4}, Le/i;->h(Le/d;)V

    iget-object p3, p0, Lc/v;->f:Lc/G;

    new-instance p4, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;

    invoke-direct {p4, p0, p1, p7, p8}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeSlotChange;-><init>(Lc/v;III)V

    invoke-virtual {p3, p2, p4}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static applyLanguageLive(Lc/v;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->localizeAllMenus(Le/i;)V

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->onLanguageChanged(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncLiveUiTexts(Lc/v;)V

    :try_start_0
    invoke-virtual {p0}, Lc/v;->p()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc/v;->q(Z)V

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->show(Lc/v;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_4
    :goto_0
    nop

    return-void
.end method

.method static applyPlayerModelChecked(Lc/v;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->toastOnlineBlocked(Lc/v;)V

    return-void

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_player_set_model:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$93;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$93;-><init>(Lc/v;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private static applyWardrobeCompanionPayload(Ljava/lang/String;I)V
    .locals 7

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_5

    :cond_0
    nop

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    const/16 v2, 0x2c

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gez v2, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    const/16 v4, 0x3d

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-le v4, v1, :cond_2

    if-ge v4, v3, :cond_2

    add-int/lit8 v5, v4, 0x1

    const/16 v6, 0x2f

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    goto :goto_2

    :cond_2
    const/4 v5, -0x1

    :goto_2
    if-le v4, v1, :cond_4

    add-int/lit8 v6, v4, 0x1

    if-le v5, v6, :cond_4

    if-ge v5, v3, :cond_4

    :try_start_0
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-ltz v1, :cond_3

    const/16 v5, 0xc

    if-ge v1, v5, :cond_3

    sget-object v5, Lcom/d4trainer/plus/D4TMenuRegistrar;->requested:[I

    aget v5, v5, v1

    if-gt v5, p1, :cond_3

    invoke-static {v1, v4, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateWardrobeSlotState(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    :cond_3
    :goto_3
    nop

    :cond_4
    if-gez v2, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v1, v2, 0x1

    goto :goto_0

    :cond_6
    :goto_4
    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method private static cancelRefresh()V
    .locals 2

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->wardrobeGeneration:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->wardrobeGeneration:I

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    sget-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    return-void
.end method

.method private static collectSpawnFlags(Lc/v;)I
    .locals 7

    nop

    nop

    nop

    nop

    nop

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_5

    iget-object v2, p0, Lc/v;->e:Le/i;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v2, v2, Le/i;->b:Ljava/util/LinkedHashMap;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v2, v2, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v3, "sp_set_auto_sit"

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-eqz v2, :cond_0

    iget-boolean v2, v2, Le/d;->r:Z

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    iget-object v3, p0, Lc/v;->e:Le/i;

    iget-object v3, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v4, "sp_set_del_old"

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_1

    iget-boolean v0, v3, Le/d;->r:Z

    :cond_1
    iget-object v3, p0, Lc/v;->e:Le/i;

    iget-object v3, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v4, "sp_set_invinc"

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_2

    iget-boolean v3, v3, Le/d;->r:Z

    goto :goto_1

    :cond_2
    move v3, v1

    :goto_1
    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v5, "sp_set_pre_up"

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le/d;

    if-eqz v4, :cond_3

    iget-boolean v4, v4, Le/d;->r:Z

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    iget-object p0, p0, Lc/v;->e:Le/i;

    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v5, "sp_set_persist"

    invoke-virtual {p0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/d;

    if-eqz p0, :cond_4

    iget-boolean p0, p0, Le/d;->r:Z

    move v6, v2

    move v2, v0

    move v0, v6

    goto :goto_3

    :cond_4
    move p0, v2

    move v2, v0

    move v0, p0

    move p0, v1

    goto :goto_3

    :cond_5
    move v2, v0

    move p0, v1

    move v3, p0

    move v4, v3

    :goto_3
    if-eqz v2, :cond_6

    const/4 v2, 0x2

    goto :goto_4

    :cond_6
    move v2, v1

    :goto_4
    or-int/2addr v0, v2

    if-eqz v3, :cond_7

    const/4 v2, 0x4

    goto :goto_5

    :cond_7
    move v2, v1

    :goto_5
    or-int/2addr v0, v2

    if-eqz v4, :cond_8

    const/16 v2, 0x8

    goto :goto_6

    :cond_8
    move v2, v1

    :goto_6
    or-int/2addr v0, v2

    if-eqz p0, :cond_9

    const/16 v1, 0x10

    :cond_9
    or-int p0, v0, v1

    return p0
.end method

.method private static dismissTouchHudIfMode(I)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->getActiveMode()I

    move-result v0

    if-ne v0, p0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->dismiss()V

    :cond_0
    return-void
.end method

.method private static ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v0, Le/l;

    invoke-direct {v0, p1, p2, p3}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$84;

    invoke-direct {v0, p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar$84;-><init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$86;

    invoke-direct {v0, p0, p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar$86;-><init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static execOption(Lc/v;Ljava/lang/String;)Le/c;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$88;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$88;-><init>(Lc/v;Ljava/lang/String;)V

    return-object v0
.end method

.method private static execToggle(Lc/v;Ljava/lang/String;)Le/c;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$87;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar$87;-><init>(Lc/v;Ljava/lang/String;)V

    return-object v0
.end method

.method private static exitOtherTouchHudMode(I)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->getActiveMode()I

    move-result v0

    if-eq v0, p0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->exitActiveMode()V

    :cond_0
    return-void
.end method

.method private static guardOnlineAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/a;)Le/a;
    .locals 0

    if-eqz p3, :cond_1

    invoke-static {p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isUiOnlyItem(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/d4trainer/plus/D4TMenuRegistrar$90;

    invoke-direct {p1, p0, p3}, Lcom/d4trainer/plus/D4TMenuRegistrar$90;-><init>(Lc/v;Le/a;)V

    return-object p1

    :cond_1
    :goto_0
    return-object p3
.end method

.method private static guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;
    .locals 0

    if-eqz p3, :cond_1

    invoke-static {p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isUiOnlyItem(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/d4trainer/plus/D4TMenuRegistrar$92;

    invoke-direct {p1, p0, p3}, Lcom/d4trainer/plus/D4TMenuRegistrar$92;-><init>(Lc/v;Le/c;)V

    return-object p1

    :cond_1
    :goto_0
    return-object p3
.end method

.method private static guardOnlineToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;
    .locals 0

    if-eqz p3, :cond_1

    invoke-static {p1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isUiOnlyItem(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/d4trainer/plus/D4TMenuRegistrar$91;

    invoke-direct {p1, p0, p3}, Lcom/d4trainer/plus/D4TMenuRegistrar$91;-><init>(Lc/v;Le/c;)V

    return-object p1

    :cond_1
    :goto_0
    return-object p3
.end method

.method private static isOnlineBlocked(Lc/v;)Z
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->d:La/d;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->d:La/d;

    iget-boolean p0, p0, La/d;->h:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isOnlineSessionFast()Z

    move-result p0

    return p0
.end method

.method public static isSpawnAtPlayerPos(Lc/v;)Z
    .locals 2

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->c:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x1

    if-eqz p0, :cond_2

    const-string v1, "sp_at_player"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    return v0
.end method

.method private static isUiOnlyItem(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const-string v1, "settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "about"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    return v0

    :cond_1
    const/4 p1, 0x0

    if-nez p0, :cond_2

    return p1

    :cond_2
    const-string v1, "ext_set_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "ext_gp_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "set_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "ext_main_exit_game"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move v0, p1

    goto :goto_1

    :cond_4
    :goto_0
    nop

    :goto_1
    return v0
.end method

.method static synthetic lambda$registerAllInner$1()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->editPosition(Z)V

    return-void
.end method

.method static synthetic lambda$registerAllInner$2()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->editPosition(Z)V

    return-void
.end method

.method static synthetic lambda$scheduleWardrobeSync$3(Lc/v;)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xc

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V

    return-void
.end method

.method static synthetic lambda$syncTopDown$0(ILc/v;Ljava/lang/String;)V
    .locals 1

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    if-ne p0, v0, :cond_2

    sget-object p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    if-eqz p0, :cond_2

    const-string p0, "0"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p2}, Le/d;->b(ZZ)V

    iget-object p0, p1, Lc/v;->o:Lc/o;

    if-eqz p0, :cond_1

    iget-object p0, p1, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->invalidate()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static localizeAllMenus(Le/i;)V
    .locals 11

    const-string v0, "b"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-class v1, Le/l;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-class v3, Le/d;

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-class v3, Le/d;

    const-string v4, "c"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-class v4, Le/d;

    const-string v5, "h"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-class v5, Le/d;

    const-string v6, "w"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object v6, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le/l;

    if-eqz v7, :cond_1

    iget-object v9, v7, Le/l;->b:Ljava/lang/String;

    if-nez v9, :cond_2

    goto :goto_0

    :cond_2
    iget-object v9, v7, Le/l;->a:Ljava/lang/String;

    if-eqz v9, :cond_3

    iget-object v9, v7, Le/l;->a:Ljava/lang/String;

    const-string v10, "ped_mod_pack_"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_3
    sget-object v9, Lcom/d4trainer/plus/D4TMenuRegistrar;->ORIG_TEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v9, v7}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    if-nez v9, :cond_4

    iget-object v9, v7, Le/l;->b:Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/d4trainer/plus/D4TMenuRegistrar;->ORIG_TEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v10, v7, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    aget-object v8, v9, v8

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-nez v1, :cond_7

    goto :goto_1

    :cond_7
    iget-object v6, v1, Le/d;->a:Ljava/lang/String;

    if-eqz v6, :cond_8

    iget-object v6, v1, Le/d;->a:Ljava/lang/String;

    const-string v7, "ext_pm_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, v1, Le/d;->a:Ljava/lang/String;

    const-string v7, "ext_pc_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, v1, Le/d;->a:Ljava/lang/String;

    const-string v7, "ext_wc_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_1

    :cond_8
    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->ORIG_TEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v6, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    if-nez v6, :cond_9

    iget-object v6, v1, Le/d;->b:Ljava/lang/String;

    iget-object v7, v1, Le/d;->h:Ljava/lang/String;

    iget-object v9, v1, Le/d;->w:Ljava/lang/String;

    iget-object v10, v1, Le/d;->c:Ljava/lang/String;

    filled-new-array {v6, v7, v9, v10}, [Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/d4trainer/plus/D4TMenuRegistrar;->ORIG_TEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v7, v1, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    aget-object v7, v6, v8

    if-eqz v7, :cond_a

    aget-object v7, v6, v8

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v1, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_a
    aget-object v7, v6, v2

    if-eqz v7, :cond_b

    aget-object v7, v6, v2

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v1, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_b
    const/4 v7, 0x2

    aget-object v9, v6, v7

    if-eqz v9, :cond_c

    aget-object v9, v6, v7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    sget-object v9, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideOpenRow:Le/d;

    if-eq v1, v9, :cond_c

    sget-object v9, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    if-eq v1, v9, :cond_c

    aget-object v7, v6, v7

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v1, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_c
    sget-object v7, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    if-ne v1, v7, :cond_d

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroGpButtonLabel()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v1, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_d
    const/4 v7, 0x3

    aget-object v9, v6, v7

    if-eqz v9, :cond_e

    aget-object v9, v6, v7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_e

    aget-object v6, v6, v7

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v1, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_e
    goto/16 :goto_1

    :catchall_0
    move-exception p0

    :cond_f
    nop

    return-void
.end method

.method private static moveBaseItemToSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    if-nez p2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/d;

    invoke-virtual {p0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz p1, :cond_5

    if-eqz v0, :cond_5

    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p1, Le/d;->d:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {p0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, v1, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v2, :cond_2

    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :try_start_0
    const-class v0, Le/d;

    const-string v1, "d"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    const-class p2, Le/d;

    const-string v0, "c"

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_4
    :goto_0
    nop

    const/4 p1, 0x0

    iput-object p1, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_5
    :goto_1
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static onCameraCommand(Le/d;)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    if-ne p0, v0, :cond_0

    sget p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    :cond_0
    return-void
.end method

.method public static onDataVersionChanged(Lc/v;)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->resetWardrobe()V

    if-eqz p0, :cond_4

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/GameVersionDetector;->is173(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->syncVersion(Z)V

    invoke-static {p0}, Lcom/d4trainer/plus/PedCatalog;->rebuildForDataVersion(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponCatalog;->rebuildForDataVersion(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->localizeAllMenus(Le/i;)V

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->refreshAboutDataRow(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->triggerVehicleCatalogLiveFilter(Lc/v;)V

    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->m:Lc/m;

    invoke-virtual {v0}, Lc/m;->invalidate()V

    :cond_2
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->invalidate()V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method public static onMenuOpening(Lc/v;)V
    .locals 2

    if-eqz p0, :cond_5

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncTopDown(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v0

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->applyLanguageLive(Lc/v;)V

    :cond_1
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/GameVersionDetector;->checkStateFileChanged(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onDataVersionChanged(Lc/v;)V

    :cond_2
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    const-string v1, "player_wardrobe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lc/v;->j:Ljava/util/HashSet;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->j:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V

    :cond_4
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->triggerVehicleCatalogLiveFilter(Lc/v;)V

    return-void

    :cond_5
    :goto_0
    return-void
.end method

.method public static onNativeStatus(Lc/v;II)Z
    .locals 1

    const/16 v0, 0x65

    if-ne p1, v0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncTopDown(Lc/v;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x66

    if-ne p1, v0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Vehicle initialization failed"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (0x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static onSessionEnded()V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->resetWardrobe()V

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    invoke-virtual {v0, v1, v1}, Le/d;->b(ZZ)V

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->dismiss()V

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->dismiss()V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onSessionDisconnected()V

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->onSessionEnded()V

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->resetLiveFilter()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->resetLiveFilter()V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->resetLiveFilter()V

    sput-boolean v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sVehFilterRunning:Z

    return-void
.end method

.method public static onSubmenuOpening(Lc/v;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "misc_ops"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncTopDown(Lc/v;)V

    :cond_1
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v0

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    if-eq v0, v1, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->applyLanguageLive(Lc/v;)V

    :cond_2
    const-string v0, "player_model_mods"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-static {p0, v1}, Lcom/d4trainer/plus/PedModScanner;->populateSubmenuAsync(Lc/v;Z)V

    goto :goto_0

    :cond_3
    const-string v0, "ped_cat_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedCatalog;->onSubmenuOpening(Lc/v;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string v0, "wpn_cat_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponCatalog;->onSubmenuOpening(Lc/v;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const-string v0, "player_wardrobe"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 p1, 0xa

    invoke-static {p0, v1, p1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V

    goto :goto_0

    :cond_6
    const-string v0, "settings_size"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSizeSliders(Lc/v;)V

    goto :goto_0

    :cond_7
    const-string v0, "veh_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->triggerVehicleCatalogLiveFilter(Lc/v;)V

    :cond_8
    :goto_0
    return-void

    :cond_9
    :goto_1
    return-void
.end method

.method public static onTrainerDestroy()V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->resetWardrobe()V

    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    const-string v2, "ext_topdown:0"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    :cond_0
    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->dismiss()V

    invoke-static {}, Lcom/d4trainer/plus/TouchControlHud;->dismiss()V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->dismiss()V

    invoke-static {}, Lcom/d4trainer/plus/GamepadManager;->onTrainerDestroy()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->clearPendingCallbacks()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->clearPendingCallbacks()V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnScanner;->clearPendingCallbacks()V

    invoke-static {}, Lcom/d4trainer/plus/PedModScanner;->clearPendingCallbacks()V

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    const/16 v3, 0x13

    if-ge v2, v3, :cond_1

    sget-object v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    aput-object v1, v3, v2

    sget-object v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    aput-object v1, v3, v2

    sget-object v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLastIdx:[I

    aput v0, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWidthSliderItem:Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sLengthSliderItem:Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGravToggleItem:Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sForgeToggleItem:Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideOpenRow:Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    return-void
.end method

.method private static rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v3, v1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Le/b;

    iget-object v5, v1, Le/d;->a:Ljava/lang/String;

    iget-object v6, v1, Le/d;->d:Ljava/lang/String;

    iget-object v7, v1, Le/d;->b:Ljava/lang/String;

    const/4 v8, 0x3

    invoke-direct {v4, v5, v6, v7, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    const-string v6, ""

    if-eqz v5, :cond_3

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v5, v6

    :goto_0
    iput-object v5, v4, Le/b;->e:Ljava/lang/String;

    sget-object v5, Le/j;->a:Le/j;

    invoke-virtual {v4, v5}, Le/b;->a(Le/j;)V

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v5, v6

    :goto_1
    iput-object v5, v4, Le/b;->h:Ljava/lang/String;

    iget-object v5, v1, Le/d;->i:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v6, v1, Le/d;->i:Ljava/lang/String;

    :cond_5
    iput-object v6, v4, Le/b;->i:Ljava/lang/String;

    new-instance v5, Le/d;

    invoke-direct {v5, v4}, Le/d;-><init>(Le/b;)V

    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, p1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v3, :cond_6

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v2, p0, Lc/v;->f:Lc/G;

    iget-object v1, v1, Le/d;->d:Ljava/lang/String;

    invoke-static {p0, p1, v1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/a;)Le/a;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-object v5

    :cond_7
    :goto_2
    return-object v0

    :cond_8
    :goto_3
    return-object v0
.end method

.method private static rebindBaseOption(Lc/v;Ljava/lang/String;Le/c;)Le/d;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    iget-object v1, p0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-eqz v1, :cond_8

    iget-object v2, v1, Le/d;->q:Ljava/util/List;

    if-eqz v2, :cond_8

    iget-object v2, v1, Le/d;->q:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    :cond_1
    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v3, v1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Le/b;

    iget-object v5, v1, Le/d;->a:Ljava/lang/String;

    iget-object v6, v1, Le/d;->d:Ljava/lang/String;

    iget-object v7, v1, Le/d;->b:Ljava/lang/String;

    const/4 v8, 0x5

    invoke-direct {v4, v5, v6, v7, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    const-string v6, ""

    if-eqz v5, :cond_3

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v5, v6

    :goto_0
    iput-object v5, v4, Le/b;->e:Ljava/lang/String;

    sget-object v5, Le/j;->a:Le/j;

    invoke-virtual {v4, v5}, Le/b;->a(Le/j;)V

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v5, v6

    :goto_1
    iput-object v5, v4, Le/b;->h:Ljava/lang/String;

    iget-object v5, v1, Le/d;->i:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v6, v1, Le/d;->i:Ljava/lang/String;

    :cond_5
    iput-object v6, v4, Le/b;->i:Ljava/lang/String;

    iget-object v5, v1, Le/d;->q:Ljava/util/List;

    iget-object v6, v1, Le/d;->q:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    iget v6, v1, Le/d;->t:I

    invoke-virtual {v4, v6, v5}, Le/b;->b(I[Ljava/lang/String;)V

    new-instance v5, Le/d;

    invoke-direct {v5, v4}, Le/d;-><init>(Le/b;)V

    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, p1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v3, :cond_6

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v2, p0, Lc/v;->f:Lc/G;

    iget-object v1, v1, Le/d;->d:Ljava/lang/String;

    invoke-static {p0, p1, v1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-object v5

    :cond_7
    :goto_2
    return-object v0

    :cond_8
    :goto_3
    return-object v0

    :cond_9
    :goto_4
    return-object v0
.end method

.method private static rebindBaseSlider(Lc/v;Ljava/lang/String;Le/c;)Le/d;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    iget-object v3, v0, Lc/v;->e:Le/i;

    if-eqz v3, :cond_9

    iget-object v3, v0, Lc/v;->e:Le/i;

    iget-object v3, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v3, v0, Lc/v;->e:Le/i;

    iget-object v3, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-nez v3, :cond_1

    return-object v2

    :cond_1
    iget-object v4, v0, Lc/v;->e:Le/i;

    iget-object v5, v3, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v4, v5}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v4

    if-eqz v4, :cond_8

    iget-object v5, v4, Le/l;->d:Ljava/util/ArrayList;

    if-nez v5, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object v5, v4, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    new-instance v6, Le/b;

    iget-object v7, v3, Le/d;->a:Ljava/lang/String;

    iget-object v8, v3, Le/d;->d:Ljava/lang/String;

    iget-object v9, v3, Le/d;->b:Ljava/lang/String;

    const/4 v10, 0x4

    invoke-direct {v6, v7, v8, v9, v10}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v7, v3, Le/d;->c:Ljava/lang/String;

    const-string v8, ""

    if-eqz v7, :cond_3

    iget-object v7, v3, Le/d;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v7, v8

    :goto_0
    iput-object v7, v6, Le/b;->e:Ljava/lang/String;

    sget-object v7, Le/j;->a:Le/j;

    invoke-virtual {v6, v7}, Le/b;->a(Le/j;)V

    iget-object v7, v3, Le/d;->h:Ljava/lang/String;

    if-eqz v7, :cond_4

    iget-object v7, v3, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v7, v8

    :goto_1
    iput-object v7, v6, Le/b;->h:Ljava/lang/String;

    iget-object v7, v3, Le/d;->i:Ljava/lang/String;

    if-eqz v7, :cond_5

    iget-object v7, v3, Le/d;->i:Ljava/lang/String;

    goto :goto_2

    :cond_5
    move-object v7, v8

    :goto_2
    iput-object v7, v6, Le/b;->i:Ljava/lang/String;

    iget-object v7, v3, Le/d;->p:Ljava/lang/String;

    if-eqz v7, :cond_6

    iget-object v8, v3, Le/d;->p:Ljava/lang/String;

    :cond_6
    iput-object v8, v6, Le/b;->p:Ljava/lang/String;

    iget-wide v7, v3, Le/d;->l:D

    iget-wide v9, v3, Le/d;->m:D

    iget-wide v11, v3, Le/d;->n:D

    iget v13, v3, Le/d;->o:I

    iget-wide v14, v3, Le/d;->s:D

    invoke-virtual/range {v6 .. v15}, Le/b;->c(DDDID)V

    new-instance v7, Le/d;

    invoke-direct {v7, v6}, Le/d;-><init>(Le/b;)V

    iget-object v6, v0, Lc/v;->e:Le/i;

    iget-object v6, v6, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v1, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v5, :cond_7

    iget-object v4, v4, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v5, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_7
    iget-object v4, v0, Lc/v;->f:Lc/G;

    iget-object v3, v3, Le/d;->d:Ljava/lang/String;

    move-object/from16 v5, p2

    invoke-static {v0, v1, v3, v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    iget-object v0, v0, Lc/v;->e:Le/i;

    iput-object v2, v0, Le/i;->c:Ljava/util/ArrayList;

    return-object v7

    :cond_8
    :goto_3
    return-object v2

    :cond_9
    :goto_4
    return-object v2
.end method

.method private static rebindBaseText(Lc/v;Ljava/lang/String;Le/c;)Le/d;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v3, v1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-nez v3, :cond_2

    goto :goto_3

    :cond_2
    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Le/b;

    iget-object v5, v1, Le/d;->a:Ljava/lang/String;

    iget-object v6, v1, Le/d;->d:Ljava/lang/String;

    iget-object v7, v1, Le/d;->b:Ljava/lang/String;

    const/4 v8, 0x7

    invoke-direct {v4, v5, v6, v7, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    const-string v6, ""

    if-eqz v5, :cond_3

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v5, v6

    :goto_0
    iput-object v5, v4, Le/b;->e:Ljava/lang/String;

    sget-object v5, Le/j;->a:Le/j;

    invoke-virtual {v4, v5}, Le/b;->a(Le/j;)V

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v5, v6

    :goto_1
    iput-object v5, v4, Le/b;->h:Ljava/lang/String;

    iget-object v5, v1, Le/d;->i:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v5, v1, Le/d;->i:Ljava/lang/String;

    goto :goto_2

    :cond_5
    move-object v5, v6

    :goto_2
    iput-object v5, v4, Le/b;->i:Ljava/lang/String;

    iput-object v6, v4, Le/b;->u:Ljava/lang/String;

    new-instance v5, Le/d;

    invoke-direct {v5, v4}, Le/d;-><init>(Le/b;)V

    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, p1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v3, :cond_6

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v2, p0, Lc/v;->f:Lc/G;

    iget-object v1, v1, Le/d;->d:Ljava/lang/String;

    invoke-static {p0, p1, v1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineChange(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-object v5

    :cond_7
    :goto_3
    return-object v0

    :cond_8
    :goto_4
    return-object v0
.end method

.method private static rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    iget-object v2, p0, Lc/v;->e:Le/i;

    iget-object v3, v1, Le/d;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Le/b;

    iget-object v5, v1, Le/d;->a:Ljava/lang/String;

    iget-object v6, v1, Le/d;->d:Ljava/lang/String;

    iget-object v7, v1, Le/d;->b:Ljava/lang/String;

    const/4 v8, 0x2

    invoke-direct {v4, v5, v6, v7, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    const-string v6, ""

    if-eqz v5, :cond_3

    iget-object v5, v1, Le/d;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v5, v6

    :goto_0
    iput-object v5, v4, Le/b;->e:Ljava/lang/String;

    sget-object v5, Le/j;->a:Le/j;

    invoke-virtual {v4, v5}, Le/b;->a(Le/j;)V

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v1, Le/d;->h:Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v5, v6

    :goto_1
    iput-object v5, v4, Le/b;->h:Ljava/lang/String;

    iget-object v5, v1, Le/d;->i:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v6, v1, Le/d;->i:Ljava/lang/String;

    :cond_5
    iput-object v6, v4, Le/b;->i:Ljava/lang/String;

    iget-boolean v5, v1, Le/d;->r:Z

    iput-boolean v5, v4, Le/b;->r:Z

    new-instance v5, Le/d;

    invoke-direct {v5, v4}, Le/d;-><init>(Le/b;)V

    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, p1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v3, :cond_6

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v2, p0, Lc/v;->f:Lc/G;

    iget-object v1, v1, Le/d;->d:Ljava/lang/String;

    invoke-static {p0, p1, v1, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->guardOnlineToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/c;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    iget-object p0, p0, Lc/v;->e:Le/i;

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-object v5

    :cond_7
    :goto_2
    return-object v0

    :cond_8
    :goto_3
    return-object v0
.end method

.method public static refreshAboutDataRow(Lc/v;)V
    .locals 3

    if-eqz p0, :cond_2

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v1, "about_product"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/d;

    if-eqz v0, :cond_1

    :try_start_0
    const-class v1, Le/d;

    const-string v2, "w"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getStatusBadgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static registerAll(Lc/v;)V
    .locals 2

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->f:Lc/G;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->registerAllInner(Lc/v;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "D4MenuRegistrar"

    const-string v1, "registerAll error"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method private static registerAllInner(Lc/v;)V
    .locals 64

    move-object/from16 v0, p0

    iget-object v1, v0, Lc/v;->d:La/d;

    invoke-static {v1}, Lcom/d4trainer/plus/D4ExtClient;->attach(La/d;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v2, "misc_topdown"

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    iget-object v1, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->init(Landroid/content/Context;)V

    iget-object v1, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    iget-object v1, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->is173(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Lcom/d4trainer/plus/DualVehicleCatalog;->syncVersion(Z)V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$2;

    invoke-direct {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$2;-><init>()V

    invoke-static {v1}, Lcom/d4trainer/plus/DualVehicleCatalog;->setLiveValidator(Lcom/d4trainer/plus/DualVehicleCatalog$ModelValidator;)V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$3;

    invoke-direct {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$3;-><init>()V

    invoke-static {v1}, Lcom/d4trainer/plus/DualVehicleCatalog;->setHashSpawner(Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v0, Lc/v;->e:Le/i;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->stripNonFunctionalItems(Le/i;)V

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->attach(Lc/v;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "veh_spawn_settings"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isSpawnAtPlayerPos(Lc/v;)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$4;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$4;-><init>(Lc/v;)V

    const-string v1, "ext_sp_at_player"

    const-string v2, "veh_spawn_settings"

    const-string v3, "Spawn at Player Position"

    const-string v4, "Spawns vehicles directly at the player\'s current position instead of 5m ahead (ON by default)."

    const-string v5, "spawn player position here exact location"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    move-result-object v1

    move-object/from16 v18, v1

    goto :goto_0

    :cond_0
    const/16 v18, 0x0

    :goto_0
    iget-object v1, v0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v2, "sp_set_persist"

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Le/d;

    if-eqz v12, :cond_1

    iget-object v1, v12, Le/d;->z:Le/c;

    iget-object v3, v0, Lc/v;->f:Lc/G;

    new-instance v4, Lcom/d4trainer/plus/D4TMenuRegistrar$5;

    invoke-direct {v4, v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$5;-><init>(Le/c;Lc/v;)V

    invoke-virtual {v3, v2, v4}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    :cond_1
    const-string v1, "spn_set_dyn"

    const-string v2, "spooner_dynamic"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "spn_set_freeze"

    const-string v3, "spooner_freeze_on_move"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "spn_set_invinc"

    const-string v4, "spooner_invincible"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "spn_set_still"

    const-string v5, "spooner_still_peds"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v1

    const/4 v13, 0x0

    move v2, v13

    :goto_1
    const/4 v3, 0x4

    if-ge v2, v3, :cond_3

    aget-object v3, v1, v2

    iget-object v4, v0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    aget-object v5, v3, v13

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le/d;

    if-eqz v4, :cond_2

    iget-object v4, v4, Le/d;->z:Le/c;

    iget-object v5, v0, Lc/v;->f:Lc/G;

    aget-object v6, v3, v13

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$6;

    invoke-direct {v7, v4, v0, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar$6;-><init>(Le/c;Lc/v;[Ljava/lang/String;)V

    invoke-virtual {v5, v6, v7}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpawnSettingsToNative(Lc/v;)V

    const-string v1, "ext_pl_forcefield:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "pl_forcefield"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseOption(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const-string v1, "ext_veh_jump:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_jump"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseOption(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    nop

    const-string v1, "ext_veh_tp_closest"

    const-string v2, "Teleported into closest vehicle"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v2, "veh_tp_closest"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_veh_slidy:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_slidy"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    const-string v1, "ext_veh_cruise:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_cruise"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    const-string v1, "ext_veh_tow:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_tow"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    const-string v1, "ext_veh_childlocks:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_childlocks"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    const-string v1, "ext_veh_mass:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_mass"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const-string v1, "ext_veh_water:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "veh_water"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    const-string v1, "ext_wp_rapidfire:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "wpn_rapid_fire"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    const-string v1, "ext_pl_burn:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "pl_burn"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    const-string v1, "ext_pl_underwater:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "pl_underwater"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    const-string v1, "ext_pl_ignored:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "pl_ignored"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    nop

    const-string v1, "ext_pl_ignore_ped:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_ignore_ped"

    const-string v2, "player_ops"

    const-string v3, "Ignore By Pedestrian Only"

    const-string v4, "Only civilians and ambient pedestrians ignore the player."

    const-string v5, "ignore pedestrian civilian npc calm only"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    new-array v1, v1, [Le/d;

    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$7;

    invoke-direct {v2, v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$7;-><init>([Le/d;Lc/v;)V

    const-string v3, "pl_wanted"

    invoke-static {v0, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseSlider(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v2

    aput-object v2, v1, v13

    const-wide/16 v14, 0x0

    if-eqz v2, :cond_10

    new-instance v3, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    invoke-direct {v3, v2, v14, v15}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$8;

    invoke-direct {v2, v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$8;-><init>([Le/d;Lc/v;)V

    const-string v3, "pl_freeze_wanted"

    invoke-static {v0, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const/4 v7, 0x1

    aput-object v2, v1, v7

    if-eqz v2, :cond_11

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$9;

    invoke-direct {v2, v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$9;-><init>([Le/d;Lc/v;)V

    const-string v3, "pl_never_wanted"

    invoke-static {v0, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    if-eqz v2, :cond_12

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_12
    const-string v1, "ext_misc_restricted:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v2, "misc_restricted"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13
    const-string v1, "ext_tp_forward"

    const-string v2, "Teleported 5m forward"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v2, "tp_forward"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$10;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$10;-><init>(Lc/v;)V

    const-string v2, "tp_waypoint"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$11;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$11;-><init>(Lc/v;)V

    const-string v2, "tp_objective"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$12;

    invoke-direct {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$12;-><init>()V

    const-string v2, "tp_x"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseSlider(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$13;

    invoke-direct {v2}, Lcom/d4trainer/plus/D4TMenuRegistrar$13;-><init>()V

    const-string v3, "tp_y"

    invoke-static {v0, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseSlider(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v2

    new-instance v3, Lcom/d4trainer/plus/D4TMenuRegistrar$14;

    invoke-direct {v3}, Lcom/d4trainer/plus/D4TMenuRegistrar$14;-><init>()V

    const-string v4, "tp_z"

    invoke-static {v0, v4, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseSlider(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v3

    if-eqz v1, :cond_14

    new-instance v4, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    invoke-direct {v4, v1, v14, v15}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    if-eqz v2, :cond_15

    new-instance v4, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    invoke-direct {v4, v2, v14, v15}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15
    if-eqz v3, :cond_16

    new-instance v4, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    const-wide/high16 v5, 0x403e000000000000L    # 30.0

    invoke-direct {v4, v3, v5, v6}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_16
    new-instance v4, Lcom/d4trainer/plus/D4TMenuRegistrar$15;

    invoke-direct {v4, v1, v2, v3, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$15;-><init>(Le/d;Le/d;Le/d;Lc/v;)V

    const-string v1, "tp_apply"

    invoke-static {v0, v1, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:450.70:5566.60:806.20"

    const-string v2, "Teleported to Mount Chiliad Summit"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v2, "tp_lm_chiliad"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-1336.00:-3044.00:13.90"

    const-string v2, "Teleported to LSIA"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v2, "tp_lm_lsia"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-2047.40:3132.10:32.80"

    const-string v2, "Teleported to Fort Zancudo"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v2, "tp_lm_zancudo"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-852.40:160.00:65.60"

    const-string v2, "Teleported to Michael\'s House"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v3, "tp_lm_michael"

    invoke-static {v0, v3, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:7.10:536.60:176.00"

    const-string v3, "Teleported to Franklin\'s House"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v3, "tp_lm_franklin_hills"

    invoke-static {v0, v3, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-14.30:-1441.20:31.10"

    const-string v3, "Teleported to Forum Drive"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v4, "tp_lm_franklin_aunt"

    invoke-static {v0, v4, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:1985.50:3812.20:32.20"

    const-string v4, "Teleported to Trevor\'s Trailer"

    invoke-static {v0, v1, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v5, "tp_lm_trevor"

    invoke-static {v0, v5, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-75.00:-818.20:326.20"

    const-string v5, "Teleported to Maze Bank Roof"

    invoke-static {v0, v1, v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v6, "tp_lm_mazebank"

    invoke-static {v0, v6, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-1850.10:-1231.80:13.00"

    const-string v6, "Teleported to Del Perro Pier"

    invoke-static {v0, v1, v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v7, "tp_lm_pier"

    invoke-static {v0, v7, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:711.40:1198.10:348.50"

    const-string v7, "Teleported to Vinewood Sign"

    invoke-static {v0, v1, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_vinewood"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-425.40:1123.60:325.90"

    const-string v11, "Teleported to Observatory"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_observatory"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:1747.00:3273.70:41.10"

    const-string v11, "Teleported to Sandy Airfield"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_sandy"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-275.50:6228.70:31.70"

    const-string v11, "Teleported to Paleto Bay"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_paleto"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:1679.00:2513.70:45.60"

    const-string v11, "Teleported to Bolingbroke Penitentiary"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_prison"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-1170.80:4926.60:224.20"

    const-string v11, "Teleported to Altruist Camp"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_altruist"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:126.10:-1278.60:29.30"

    const-string v11, "Teleported to Vanilla Unicorn"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_stripclub"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:255.80:217.00:101.70"

    const-string v11, "Teleported to Pacific Standard Bank"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_bank"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:135.70:-749.00:258.20"

    const-string v11, "Teleported to FIB Roof"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_fib"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:3614.40:3744.80:28.70"

    const-string v11, "Teleported to Humane Labs"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_humane"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:-365.40:-131.80:38.70"

    const-string v11, "Teleported to Los Santos Customs"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_lsc"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_tp_xyz:1273.90:-1719.30:54.80"

    const-string v11, "Teleported to Lester\'s House"

    invoke-static {v0, v1, v11}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v1

    const-string v11, "tp_lm_lester"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    const-string v1, "ext_wpn_tp_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v1

    const-string v11, "wpn_tp_gun"

    invoke-static {v0, v11, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseToggle(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v11, "player_model"

    invoke-virtual {v1, v11}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_18

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v11, "Mods"

    const-string v13, "player_model"

    const-string v14, "player_model_mods"

    invoke-static {v1, v14, v11, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v5

    const-string v5, "Browse installed character & skin dlc.rpf mods."

    move-object v11, v6

    const-string v6, "mods dlc rpf skin character addon ped model"

    move-object v13, v1

    const-string v1, "ext_pl_model_mods_link"

    move-object v14, v2

    const-string v2, "player_model"

    move-object v15, v3

    const-string v3, "player_model_mods"

    move-object/from16 v22, v4

    const-string v4, "Mods"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLinkFront(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/d4trainer/plus/PedCatalog;->registerCategories(Lc/v;)V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$16;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$16;-><init>(Lc/v;)V

    const-string v2, "pl_model_input"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseText(Lc/v;Ljava/lang/String;Le/c;)Le/d;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$17;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$17;-><init>(Lc/v;)V

    const-string v2, "pl_model_rand"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    goto :goto_2

    :cond_18
    move-object v14, v2

    move-object v15, v3

    move-object/from16 v22, v4

    move-object v13, v5

    move-object v11, v6

    :goto_2
    invoke-static {v0}, Lcom/d4trainer/plus/WeaponCatalog;->registerMenus(Lc/v;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "Vehicle Doors"

    const-string v3, "veh_doors"

    const-string v4, "vehicle_ops"

    invoke-static {v1, v3, v2, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Control doors, hood, trunk, front/rear bumpers, windows, roof & vehicle parts."

    const-string v6, "doors hood trunk bumper windows roof parts detach"

    const-string v1, "ext_link_veh_doors"

    const-string v2, "vehicle_ops"

    move-object/from16 v23, v3

    const-string v3, "veh_doors"

    move-object/from16 v24, v4

    const-string v4, "Vehicle Doors"

    move-object/from16 v25, v23

    move-object/from16 v23, v7

    move-object/from16 v7, v25

    move-object/from16 v25, v24

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLinkFront(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$18;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$18;-><init>(Lc/v;)V

    const-string v1, "ext_vd_visual"

    const-string v2, "veh_doors"

    const-string v3, "Visual Doors & Parts Panel"

    const-string v4, "Open the floating touch pill-grid to toggle doors, hood, trunk & bumpers live."

    const-string v5, "visual grid doors panel touch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_vd_hdr_doors"

    const-string v2, "DOORS"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_veh_doors_open_all"

    const-string v2, "Opened All Doors"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_open_all"

    const-string v2, "veh_doors"

    const-string v3, "Open All Doors"

    const-string v4, "Opens all vehicle doors, hood & trunk."

    const-string v5, "open all doors"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_doors_close_all"

    const-string v2, "Closed All Doors"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_close_all"

    const-string v2, "veh_doors"

    const-string v3, "Close All Doors"

    const-string v4, "Closes all open doors, hood & trunk."

    const-string v5, "close all doors"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:0"

    const-string v2, "Toggled Front Left Door"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_fl"

    const-string v2, "veh_doors"

    const-string v3, "Front Left Door"

    const-string v4, "Opens or closes Front Left door."

    const-string v5, "front left door"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:1"

    const-string v2, "Toggled Front Right Door"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_fr"

    const-string v2, "veh_doors"

    const-string v3, "Front Right Door"

    const-string v4, "Opens or closes Front Right door."

    const-string v5, "front right door"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:2"

    const-string v2, "Toggled Rear Left Door"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_rl"

    const-string v2, "veh_doors"

    const-string v3, "Rear Left Door"

    const-string v4, "Opens or closes Rear Left door."

    const-string v5, "rear left door"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:3"

    const-string v2, "Toggled Rear Right Door"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_rr"

    const-string v2, "veh_doors"

    const-string v3, "Rear Right Door"

    const-string v4, "Opens or closes Rear Right door."

    const-string v5, "rear right door"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:4"

    const-string v2, "Toggled Hood"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_hood"

    const-string v2, "veh_doors"

    const-string v3, "Hood"

    const-string v4, "Opens or closes vehicle hood."

    const-string v5, "hood bonnet"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_toggle:5"

    const-string v2, "Toggled Trunk"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_trunk"

    const-string v2, "veh_doors"

    const-string v3, "Trunk"

    const-string v4, "Opens or closes vehicle trunk."

    const-string v5, "trunk boot"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_doors_lock"

    const-string v2, "Toggled Door Locks"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_lock"

    const-string v2, "veh_doors"

    const-string v3, "Lock / Unlock Doors"

    const-string v4, "Toggles vehicle door lock state."

    const-string v5, "lock unlock doors"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_vd_hdr_parts"

    const-string v2, "BUMPERS & BODY PARTS"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_veh_bumper_break:0"

    const-string v2, "Front Bumper Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_fbumper"

    const-string v2, "veh_doors"

    const-string v3, "Break Front Bumper"

    const-string v4, "Detaches the front bumper from your vehicle."

    const-string v5, "front bumper break detach"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_bumper_break:1"

    const-string v2, "Rear Bumper Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_rbumper"

    const-string v2, "veh_doors"

    const-string v3, "Break Rear Bumper"

    const-string v4, "Detaches the rear bumper from your vehicle."

    const-string v5, "rear bumper break detach"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:0"

    const-string v2, "Front Left Door Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_fl"

    const-string v2, "veh_doors"

    const-string v3, "Detach Front Left Door"

    const-string v4, "Breaks off the Front Left door."

    const-string v5, "detach break front left"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:1"

    const-string v2, "Front Right Door Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_fr"

    const-string v2, "veh_doors"

    const-string v3, "Detach Front Right Door"

    const-string v4, "Breaks off the Front Right door."

    const-string v5, "detach break front right"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:2"

    const-string v2, "Rear Left Door Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_rl"

    const-string v2, "veh_doors"

    const-string v3, "Detach Rear Left Door"

    const-string v4, "Breaks off the Rear Left door."

    const-string v5, "detach break rear left"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:3"

    const-string v2, "Rear Right Door Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_rr"

    const-string v2, "veh_doors"

    const-string v3, "Detach Rear Right Door"

    const-string v4, "Breaks off the Rear Right door."

    const-string v5, "detach break rear right"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:4"

    const-string v2, "Hood Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_hood"

    const-string v2, "veh_doors"

    const-string v3, "Detach Hood"

    const-string v4, "Breaks off the vehicle hood."

    const-string v5, "detach break hood"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_door_break:5"

    const-string v2, "Trunk Detached"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_brk_trunk"

    const-string v2, "veh_doors"

    const-string v3, "Detach Trunk"

    const-string v4, "Breaks off the vehicle trunk."

    const-string v5, "detach break trunk"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_roof_toggle"

    const-string v2, "Toggled Convertible Roof"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_roof"

    const-string v2, "veh_doors"

    const-string v3, "Convertible Roof"

    const-string v4, "Raises or lowers convertible roof."

    const-string v5, "convertible roof top"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_engine_toggle"

    const-string v2, "Toggled Engine"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_engine"

    const-string v2, "veh_doors"

    const-string v3, "Toggle Vehicle Engine"

    const-string v4, "Turns the vehicle engine on or off."

    const-string v5, "engine toggle"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_fix_all"

    const-string v2, "Vehicle Repaired"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_repair"

    const-string v2, "veh_doors"

    const-string v3, "Repair & Restore All Parts"

    const-string v4, "Repairs all detached doors, bumpers, windows & body damage."

    const-string v5, "repair fix all parts"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_vd_hdr_win"

    const-string v2, "WINDOWS & EXTRAS"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_veh_windows_down"

    const-string v2, "Windows Rolled Down"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_win_dn"

    const-string v2, "veh_doors"

    const-string v3, "Roll Down All Windows"

    const-string v4, "Rolls down all vehicle windows."

    const-string v5, "windows down"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_windows_up"

    const-string v2, "Windows Rolled Up"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_win_up"

    const-string v2, "veh_doors"

    const-string v3, "Roll Up All Windows"

    const-string v4, "Rolls up all vehicle windows."

    const-string v5, "windows up"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_windows_smash"

    const-string v2, "Windows Smashed"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_win_sm"

    const-string v2, "veh_doors"

    const-string v3, "Smash All Windows"

    const-string v4, "Smashes all vehicle windows."

    const-string v5, "smash windows"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_windows_fix"

    const-string v2, "Windows Fixed"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_win_fx"

    const-string v2, "veh_doors"

    const-string v3, "Fix All Windows"

    const-string v4, "Repairs all broken vehicle windows."

    const-string v5, "fix windows"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_windscreen_pop"

    const-string v2, "Windscreen Popped"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_vd_windscr"

    const-string v2, "veh_doors"

    const-string v3, "Pop Out Windscreen"

    const-string v4, "Pops out the front windscreen."

    const-string v5, "windscreen pop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const/4 v7, 0x1

    :goto_3
    const/4 v1, 0x6

    if-gt v7, v1, :cond_19

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_vd_ex_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Toggle Extra "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Toggles vehicle extra component #"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " (if supported by model)."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "vehicle extra "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ext_veh_extra_toggle:"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v1

    const-string v1, "Toggled Extra "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v2, "veh_doors"

    move-object/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_19
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "veh_customs"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v4, "veh_customs"

    move-object v2, v4

    goto :goto_4

    :cond_1a
    move-object/from16 v2, v25

    :goto_4
    const-string v1, "ext_lsc_hdr"

    const-string v3, "D4 CUSTOMS"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_lsc_max_upgrade"

    const-string v3, "Max Upgrades Applied"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_max"

    const-string v3, "Max Upgrade Vehicle"

    const-string v4, "Installs max Engine, Brakes, Transmission, Suspension, Armor, Turbo & Xenon."

    const-string v5, "max lsc upgrade"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:12:1"

    const-string v3, "Brakes"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_brakes"

    const-string v3, "Cycle Brakes"

    const-string v4, "Cycles brake upgrade levels."

    const-string v5, "brakes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:13:1"

    const-string v3, "Transmission"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_trans"

    const-string v3, "Cycle Transmission"

    const-string v4, "Cycles transmission upgrades."

    const-string v5, "transmission gearbox"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:15:1"

    const-string v3, "Suspension"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_susp"

    const-string v3, "Cycle Suspension"

    const-string v4, "Cycles suspension height & stiffness."

    const-string v5, "suspension lower"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:14:1"

    const-string v3, "Horn"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_horn"

    const-string v3, "Cycle Horn"

    const-string v4, "Cycles custom vehicle horns."

    const-string v5, "horn sound"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:0:1"

    const-string v3, "Spoiler"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_spoiler"

    const-string v3, "Cycle Spoiler"

    const-string v4, "Cycles vehicle spoiler mods."

    const-string v5, "spoiler"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:1:1"

    const-string v3, "Front Bumper"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_fbumper"

    const-string v3, "Cycle Front Bumper"

    const-string v4, "Cycles front bumper mods."

    const-string v5, "front bumper"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:2:1"

    const-string v3, "Rear Bumper"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_rbumper"

    const-string v3, "Cycle Rear Bumper"

    const-string v4, "Cycles rear bumper mods."

    const-string v5, "rear bumper"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:3:1"

    const-string v3, "Side Skirts"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_skirts"

    const-string v3, "Cycle Side Skirts"

    const-string v4, "Cycles side skirt mods."

    const-string v5, "skirts"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:4:1"

    const-string v3, "Exhaust"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_exhaust"

    const-string v3, "Cycle Exhaust"

    const-string v4, "Cycles exhaust mods."

    const-string v5, "exhaust"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:5:1"

    const-string v3, "Roll Cage"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_cage"

    const-string v3, "Cycle Roll Cage / Frame"

    const-string v4, "Cycles chassis & roll cage mods."

    const-string v5, "roll cage frame"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:6:1"

    const-string v3, "Grille"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_grille"

    const-string v3, "Cycle Grille"

    const-string v4, "Cycles grille mods."

    const-string v5, "grille"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:7:1"

    const-string v3, "Hood"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_hood"

    const-string v3, "Cycle Hood"

    const-string v4, "Cycles hood mods."

    const-string v5, "hood"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:8:1"

    const-string v3, "Fender"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_fender"

    const-string v3, "Cycle Fender"

    const-string v4, "Cycles left/right fender mods."

    const-string v5, "fender"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:10:1"

    const-string v3, "Roof"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_roof"

    const-string v3, "Cycle Roof"

    const-string v4, "Cycles roof mods."

    const-string v5, "roof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_mod_cycle:23:1"

    const-string v3, "Wheels"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_rims"

    const-string v3, "Cycle Wheels / Rims"

    const-string v4, "Cycles rim styles in selected wheel category."

    const-string v5, "rims wheels"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_lsc_livery_cycle"

    const-string v3, "Livery"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execModCycle(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_lsc_livery"

    const-string v3, "Cycle Livery"

    const-string v4, "Cycles vehicle liveries."

    const-string v5, "livery"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_lsc_toggle:18:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_lsc_turbo"

    const-string v3, "Turbo Tuning"

    const-string v4, "Enables turbocharger tuning."

    const-string v5, "turbo"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_lsc_toggle:22:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_lsc_xenon"

    const-string v3, "Xenon Headlights"

    const-string v4, "Enables Xenon headlights."

    const-string v5, "xenon"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->XENON_COLORS:[Ljava/lang/String;

    const-string v1, "ext_lsc_xenon_color:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_xenon_col"

    const-string v3, "Xenon Color"

    const-string v4, "Sets Xenon headlight color."

    const-string v5, "xenon color"

    move-object/from16 v26, v23

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->HEADLIGHT_MODES:[Ljava/lang/String;

    const-string v1, "ext_lsc_headlights:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_lights"

    const-string v3, "Headlights Mode"

    const-string v4, "Normal, Always On, High Beams, or Off."

    const-string v5, "headlights beam"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->WINDOW_TINTS:[Ljava/lang/String;

    const-string v1, "ext_lsc_window_tint:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_tint"

    const-string v3, "Window Tint"

    const-string v4, "Sets vehicle window tint."

    const-string v5, "tint window"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    const-string v1, "ext_lsc_hdr_paint"

    const-string v3, "PAINT & WHEELS"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$19;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$19;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_paint"

    const-string v3, "Primary Paint"

    const-string v4, "Sets primary paint color."

    const-string v5, "primary paint color"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$20;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$20;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_paint_s"

    const-string v3, "Secondary Paint"

    const-string v4, "Sets secondary paint color."

    const-string v5, "secondary paint color"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$21;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$21;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_pearl"

    const-string v3, "Pearlescent Tint"

    const-string v4, "Sets metallic pearlescent sheen color."

    const-string v5, "pearlescent paint"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$22;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$22;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_whlcol"

    const-string v3, "Wheel Rim Color"

    const-string v4, "Sets alloy rim color."

    const-string v5, "wheel rim color"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PAINT_FINISHES:[Ljava/lang/String;

    const-string v1, "ext_lsc_paint_finish:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_finish"

    const-string v3, "Paint Finish"

    const-string v4, "Normal, Metallic, Pearl, Matte, Metal, or Chrome."

    const-string v5, "paint finish matte chrome"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->RGB_PRESET_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$23;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$23;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_rgb"

    const-string v3, "Custom RGB Paint"

    const-string v4, "Applies custom RGB paint preset or resets to standard."

    const-string v5, "custom rgb paint"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->NEON_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$24;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$24;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_neon"

    const-string v3, "Neon Underglow"

    const-string v4, "Sets 4-side underglow neons."

    const-string v5, "neon underglow"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->WHEEL_TYPES:[Ljava/lang/String;

    const-string v1, "ext_lsc_wheel_type:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_wheels"

    const-string v3, "Wheel Type"

    const-string v4, "Sets wheel category."

    const-string v5, "wheels rims"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->TYRE_SMOKE_NAMES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$25;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$25;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_smoke"

    const-string v3, "Tyre Smoke Color"

    const-string v4, "Sets custom burnout tyre smoke color."

    const-string v5, "tyre smoke burnout"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    nop

    const-string v1, "ext_lsc_bulletproof:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_lsc_bp_tyres"

    const-string v3, "Bulletproof Tyres"

    const-string v4, "Prevents tyres from bursting."

    const-string v5, "bulletproof tyres"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PLATE_STYLES:[Ljava/lang/String;

    const-string v1, "ext_lsc_plate_style:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_lsc_plate"

    const-string v3, "Plate Style"

    const-string v4, "Sets license plate style."

    const-string v5, "plate"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PLATE_PRESETS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$26;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$26;-><init>(Lc/v;)V

    const-string v1, "ext_lsc_platetxt"

    const-string v3, "Plate Text Preset"

    const-string v4, "Sets custom license plate text."

    const-string v5, "plate text custom"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    new-instance v16, Lcom/d4trainer/plus/D4TMenuRegistrar$27;

    invoke-direct/range {v16 .. v16}, Lcom/d4trainer/plus/D4TMenuRegistrar$27;-><init>()V

    const-wide/16 v6, 0x0

    move-object v0, v8

    move-object v1, v9

    const-wide/high16 v8, 0x402e000000000000L    # 15.0

    move-object v3, v10

    move-object v4, v11

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    move-object v5, v12

    const/4 v12, 0x0

    move-object/from16 v23, v13

    move-object/from16 v24, v14

    const-wide/16 v13, 0x0

    move-object/from16 v27, v1

    const-string v1, "ext_lsc_dirt"

    move-object/from16 v28, v3

    const-string v3, "Vehicle Dirt Level"

    move-object/from16 v29, v4

    const-string v4, "Sets vehicle mud & dirt level (0 = spotless, 15 = muddy)."

    move-object/from16 v30, v5

    const-string v5, "dirt clean wash mud"

    move-object/from16 v31, v15

    const-string v15, ""

    move-object/from16 v33, v0

    move-object/from16 v38, v22

    move-object/from16 v37, v23

    move-object/from16 v40, v24

    move-object/from16 v34, v27

    move-object/from16 v35, v28

    move-object/from16 v36, v29

    move-object/from16 v39, v31

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v16}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "Nitrous"

    const-string v9, "veh_nitrous"

    move-object/from16 v10, v25

    invoke-static {v1, v9, v2, v10}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Configure on-screen Nitrous boost, power level, flame color, control mode & indicator position."

    const-string v6, "nitrous nos boost turbo flame color indicator"

    const-string v1, "ext_link_veh_nitrous"

    const-string v2, "vehicle_ops"

    const-string v3, "veh_nitrous"

    const-string v4, "Nitrous"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->isNitroEnabled()Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$28;

    invoke-direct {v7}, Lcom/d4trainer/plus/D4TMenuRegistrar$28;-><init>()V

    const-string v1, "ext_nos_toggle"

    const-string v2, "veh_nitrous"

    const-string v3, "Nitro / NOS"

    const-string v4, "Enable Nitrous system (shows NOS button & indicator automatically while driving)."

    const-string v5, "nitro nos enable toggle boost"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    move-result-object v46

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_LEVEL_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroLevel()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$29;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$29;-><init>()V

    const-string v1, "ext_nos_level"

    const-string v2, "veh_nitrous"

    const-string v3, "Boost Level"

    const-string v4, "Select boost intensity: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), or 5 EXTREME (+150%)."

    const-string v5, "nitro boost level street race overdrive hyper extreme power"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v47

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_COLOR_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroColorIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$30;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$30;-><init>()V

    const-string v1, "ext_nos_color"

    const-string v2, "veh_nitrous"

    const-string v3, "NOS Color"

    const-string v4, "Changes both exhaust flame particle color and Nitro indicator bar color live."

    const-string v5, "nitro nos color flame exhaust indicator"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v48

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_CTRL_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroControlMode()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$31;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$31;-><init>()V

    const-string v1, "ext_nos_ctrl"

    const-string v2, "veh_nitrous"

    const-string v3, "Nitro Controls"

    const-string v4, "Hold Toggle: active while held; Touch Toggle: tap once ON, tap again OFF."

    const-string v5, "nitro controls hold touch toggle"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v49

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->NOS_GP_BTN_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroGpButtonIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$32;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$32;-><init>(Lc/v;)V

    const-string v1, "ext_nos_gp_btn"

    const-string v2, "veh_nitrous"

    const-string v3, "Gamepad Nitro Button"

    const-string v4, "Controller button to fire Nitrous while driving (supports Hold & Touch Toggle with RT gas and steering)."

    const-string v5, "nitro gamepad controller button trigger l3 r3 rb lb"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v50

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->CORNER_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroPosition()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$33;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$33;-><init>()V

    const-string v1, "ext_nos_pos"

    const-string v2, "veh_nitrous"

    const-string v3, "Indicator Position"

    const-string v4, "Select screen corner for the Nitro indicator capsule (safe-area aware)."

    const-string v5, "nitro indicator position corner top bottom left right"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v51

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "ext_nos_custom"

    const-string v2, "veh_nitrous"

    const-string v3, "Custom Position"

    const-string v4, "Drag the indicator anywhere on the screen."

    const-string v5, "nitro position hud"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_nos_hdr_extra"

    const-string v2, "EXTRA NITRO & BOOSTS"

    invoke-static {v0, v1, v9, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_veh_nitro_boost"

    const-string v2, "Nitro Boost!"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_nitro"

    const-string v2, "veh_nitrous"

    const-string v3, "Instant Nitro Boost"

    const-string v4, "Surges current vehicle forward with instant nitrous speed."

    const-string v5, "nitro boost turbo speed"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "veh_horn_boost"

    const-string v3, "Main > Vehicle Options > Nitrous > Race Boost On Horn"

    invoke-static {v1, v2, v9, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->moveBaseItemToSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_veh_inf_rocket:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_inf_rkt"

    const-string v2, "veh_nitrous"

    const-string v3, "Infinite Rocket Boost"

    const-string v4, "Unlimited Nitrous tank & instant rocket boost recharge for Oppressor, Vigilante & Rocket Voltic."

    const-string v5, "infinite rocket boost nitrous nos oppressor"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v9, v33

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "veh_speedos"

    const-string v3, "Speedometers"

    invoke-static {v1, v2, v3, v10}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "veh_speedos"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_1d

    iget-object v2, v1, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v2, :cond_1d

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_1b

    iget-object v4, v3, Le/d;->a:Ljava/lang/String;

    if-eqz v4, :cond_1b

    iget-object v4, v0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v3, v3, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    goto :goto_5

    :cond_1c
    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_1d
    nop

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->isSpeedoEnabled()Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$34;

    invoke-direct {v7}, Lcom/d4trainer/plus/D4TMenuRegistrar$34;-><init>()V

    const-string v1, "veh_speedo_on"

    const-string v2, "veh_speedos"

    const-string v3, "Speedometer"

    const-string v4, "Show minimalist floating speedometer overlay while inside a vehicle."

    const-string v5, "speedometer speed hud on off toggle"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    move-result-object v41

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getSpeedoUnitIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$35;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$35;-><init>()V

    const-string v1, "veh_speedo_unit"

    const-string v2, "veh_speedos"

    const-string v3, "Speed Unit"

    const-string v4, "Choose speedometer unit (KM/H or MPH)."

    const-string v5, "speedo unit kmh mph"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v42

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->CORNER_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getSpeedoPosition()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$36;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$36;-><init>()V

    const-string v1, "veh_speedo_pos"

    const-string v2, "veh_speedos"

    const-string v3, "Speedometer Position"

    const-string v4, "Select screen corner for the Speedometer overlay (stacks cleanly with Nitro indicator)."

    const-string v5, "speedometer position corner top bottom left right"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v43

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "veh_speedo_custom"

    const-string v2, "veh_speedos"

    const-string v3, "Custom Position"

    const-string v4, "Drag the indicator anywhere on the screen."

    const-string v5, "speedometer position hud"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_NUM_COLOR_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getSpeedoNumColorIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$37;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$37;-><init>()V

    const-string v1, "veh_speedo_num_col"

    const-string v2, "veh_speedos"

    const-string v3, "Speed Number Color"

    const-string v4, "Customize the color of the Speedometer digits live."

    const-string v5, "speedometer number digit color custom warna angka"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v44

    sget-object v6, Lcom/d4trainer/plus/NitroSpeedoHud;->SPEEDO_UNIT_COLOR_LABELS:[Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getSpeedoUnitColorIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$38;

    invoke-direct {v8}, Lcom/d4trainer/plus/D4TMenuRegistrar$38;-><init>()V

    const-string v1, "veh_speedo_unit_col"

    const-string v2, "veh_speedos"

    const-string v3, "Speed Unit Color"

    const-string v4, "Customize the color of the Speedometer unit label (KM/H or MPH) live."

    const-string v5, "speedometer unit label color custom warna satuan"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move-result-object v45

    invoke-static/range {v41 .. v51}, Lcom/d4trainer/plus/NitroSpeedoHud;->bindMenuItems(Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;Le/d;)V

    nop

    const-string v1, "ext_veh_make_saveable"

    const-string v2, "Vehicle ready to save in garage"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_saveable"

    const-string v2, "vehicle_ops"

    const-string v3, "Make Vehicle Saveable (Garage)"

    const-string v4, "Marks current vehicle as player-owned & releases mission lock so it saves cleanly in safehouse garages."

    const-string v5, "garage save vehicle own persist fix"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$39;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$39;-><init>(Lc/v;)V

    const-string v1, "ext_veh_fly_t"

    const-string v2, "vehicle_ops"

    const-string v3, "Vehicle Fly (Touch Controls)"

    const-string v4, "Fly any vehicle with custom on-screen Touch Controls."

    const-string v5, "fly vehicle air touch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_veh_instant_stop"

    const-string v2, "Vehicle Stopped"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_stop"

    const-string v2, "vehicle_ops"

    const-string v3, "Instant Full Brake"

    const-string v4, "Brings current vehicle to an immediate dead stop."

    const-string v5, "stop brake instant"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_rainbow_neon:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_rb_neon"

    const-string v2, "vehicle_ops"

    const-string v3, "Rainbow Neon Underglow"

    const-string v4, "Continuously cycles RGB colors across all 4 underglow neons."

    const-string v5, "rainbow neon underglow"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_veh_reduce_grip:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_drift"

    const-string v2, "vehicle_ops"

    const-string v3, "Drift / Low Grip Mode"

    const-string v4, "Reduces tyre grip for smooth drifting."

    const-string v5, "drift low grip slide"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_veh_strong_axles:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_strong"

    const-string v2, "vehicle_ops"

    const-string v3, "Heavy Armor & Strong Axles"

    const-string v4, "Prevents wheel bend and adds heavy crash resistance."

    const-string v5, "strong axles heavy armor"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$40;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$40;-><init>()V

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    move-object/from16 v33, v9

    const-wide/high16 v9, 0x4034000000000000L    # 20.0

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    const/4 v13, 0x1

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const-string v2, "ext_veh_torque"

    const-string v3, "vehicle_ops"

    const-string v4, "Torque Multiplier"

    const-string v5, "Multiplies vehicle engine torque."

    const-string v6, "torque power mult"

    const-string v16, "x"

    move-object/from16 v1, p0

    move-object/from16 v52, v33

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v2, v3, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v1, v35

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$41;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$41;-><init>()V

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x4069000000000000L    # 200.0

    const-wide/high16 v11, 0x4024000000000000L    # 10.0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-string v2, "ext_veh_topspeed"

    const-string v3, "vehicle_ops"

    const-string v4, "Top Speed Boost"

    const-string v5, "Increases vehicle top speed multiplier."

    const-string v6, "top speed boost"

    const-string v16, "%"

    move-object/from16 v53, v1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/16 v8, 0x0

    invoke-direct {v0, v2, v8, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v10, v53

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v0, "ext_veh_switch_seat"

    const-string v2, "Switched Seat"

    invoke-static {v1, v0, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_seat"

    const-string v2, "vehicle_ops"

    const-string v3, "Switch Vehicle Seat"

    const-string v4, "Cycles between driver & passenger seats in your current vehicle."

    const-string v5, "switch seat passenger"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_clone"

    const-string v2, "Vehicle Cloned"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_clone_act"

    const-string v2, "vehicle_ops"

    const-string v3, "Clone Vehicle"

    const-string v4, "Spawns an exact clone of your vehicle nearby."

    const-string v5, "clone duplicate"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_flip_upright"

    const-string v2, "Vehicle Flipped Upright"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_flip_act"

    const-string v2, "vehicle_ops"

    const-string v3, "Flip Upright"

    const-string v4, "Places your vehicle upright on the ground."

    const-string v5, "flip upright"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_alarm"

    const-string v2, "Alarm Triggered"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_alarm"

    const-string v2, "vehicle_ops"

    const-string v3, "Trigger Vehicle Alarm"

    const-string v4, "Triggers the car alarm siren & lights."

    const-string v5, "alarm siren"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_interior_light:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_intlight"

    const-string v2, "vehicle_ops"

    const-string v3, "Interior Light"

    const-string v4, "Toggles interior cabin light."

    const-string v5, "interior light"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v11, v52

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_veh_siren:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_veh_siren_t"

    const-string v2, "vehicle_ops"

    const-string v3, "Vehicle Siren"

    const-string v4, "Toggles emergency siren."

    const-string v5, "siren"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->SIGNALS:[Ljava/lang/String;

    const-string v1, "ext_veh_indicators:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_veh_sig"

    const-string v2, "vehicle_ops"

    const-string v3, "Turn Signals"

    const-string v4, "Controls left/right/hazard turn signals."

    const-string v5, "turn signal hazard"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v12, v34

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_veh_tyre_burst"

    const-string v2, "All Tyres Burst"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_burst_t"

    const-string v2, "vehicle_ops"

    const-string v3, "Burst All Tyres"

    const-string v4, "Bursts all tyres on current vehicle."

    const-string v5, "burst tyre"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_veh_tyre_fix"

    const-string v2, "All Tyres Fixed"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_veh_fix_t"

    const-string v2, "vehicle_ops"

    const-string v3, "Fix All Tyres"

    const-string v4, "Repairs all tyres on current vehicle."

    const-string v5, "fix tyre"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$42;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$42;-><init>(Lc/v;)V

    const-string v1, "ext_freecam_t"

    const-string v2, "player_ops"

    const-string v3, "FreeCam (Touch Controls)"

    const-string v4, "Detach camera and explore freely: swipe screen to look + touch Move/Altitude/TP controls."

    const-string v5, "freecam camera fly touch swipe"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$43;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$43;-><init>(Lc/v;)V

    const-string v1, "ext_noclip_t"

    const-string v2, "player_ops"

    const-string v3, "No-Clip Air Walk (Touch Controls)"

    const-string v4, "Pass through walls and fly using custom Touch Controls."

    const-string v5, "noclip air walk fly touch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "pl_proofs"

    const-string v3, "Damage Proofs"

    const-string v13, "player_ops"

    invoke-static {v1, v2, v3, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Toggle individual Bullet, Fire, Explosion, Collision, Melee & Drown immunities."

    const-string v6, "proofs bullet fire explosion melee drown"

    const-string v1, "ext_pl_proofs_link"

    const-string v2, "player_ops"

    const-string v3, "pl_proofs"

    const-string v4, "Damage Proofs"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_proof:0:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_bullet"

    const-string v2, "pl_proofs"

    const-string v3, "Bulletproof"

    const-string v4, "Immune to gunfire damage."

    const-string v5, "bullet proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_proof:1:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_fire"

    const-string v2, "pl_proofs"

    const-string v3, "Fireproof"

    const-string v4, "Immune to fire & flames."

    const-string v5, "fire proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_proof:2:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_exp"

    const-string v2, "pl_proofs"

    const-string v3, "Explosion-Proof"

    const-string v4, "Immune to explosions & RPGs."

    const-string v5, "explosion proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_proof:3:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_coll"

    const-string v2, "pl_proofs"

    const-string v3, "Collision-Proof"

    const-string v4, "Immune to vehicle crashes & falls."

    const-string v5, "collision crash proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_proof:4:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_melee"

    const-string v2, "pl_proofs"

    const-string v3, "Melee-Proof"

    const-string v4, "Immune to punches & melee attacks."

    const-string v5, "melee proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_proof:5:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_drown"

    const-string v2, "pl_proofs"

    const-string v3, "Drown-Proof"

    const-string v4, "Immune to drowning underwater."

    const-string v5, "drown water proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_no_headshot:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_prf_head"

    const-string v2, "pl_proofs"

    const-string v3, "Headshot Proof"

    const-string v4, "Disables critical headshot damage."

    const-string v5, "headshot critical proof"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "pl_speech"

    const-string v3, "Speech Player"

    invoke-static {v1, v2, v3, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Play protagonist ambient voice lines on command."

    const-string v6, "speech voice dialogue talk"

    const-string v1, "ext_pl_speech_link"

    const-string v2, "player_ops"

    const-string v3, "pl_speech"

    const-string v4, "Speech Player"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_speech:GENERIC_HI"

    const/4 v14, 0x0

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_hi"

    const-string v2, "pl_speech"

    const-string v3, "Say Hello"

    const-string v4, "Plays friendly greeting."

    const-string v5, "hi hello"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_BYE"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_bye"

    const-string v2, "pl_speech"

    const-string v3, "Say Goodbye"

    const-string v4, "Plays goodbye line."

    const-string v5, "bye"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_THANKS"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_thx"

    const-string v2, "pl_speech"

    const-string v3, "Say Thanks"

    const-string v4, "Plays thank you line."

    const-string v5, "thanks"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_INSULT_HIGH"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_ins"

    const-string v2, "pl_speech"

    const-string v3, "Insult"

    const-string v4, "Plays aggressive insult."

    const-string v5, "insult taunt"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_CURSE_HIGH"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_cur"

    const-string v2, "pl_speech"

    const-string v3, "Curse / Swear"

    const-string v4, "Plays angry curse line."

    const-string v5, "curse swear"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_WAR_CRY"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_war"

    const-string v2, "pl_speech"

    const-string v3, "Battle Cry"

    const-string v4, "Plays combat war cry."

    const-string v5, "war battle cry"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_CHEER"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_chr"

    const-string v2, "pl_speech"

    const-string v3, "Cheer"

    const-string v4, "Plays celebration cheer."

    const-string v5, "cheer happy"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_speech:GENERIC_SHOCKED_HIGH"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sp_shk"

    const-string v2, "pl_speech"

    const-string v3, "Shocked"

    const-string v4, "Plays shocked reaction."

    const-string v5, "shocked"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "player_anims"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_1e

    const-string v1, "player_anims"

    move-object v2, v1

    goto :goto_6

    :cond_1e
    move-object v2, v13

    :goto_6
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "anim_addons"

    const-string v4, "Animation Add-On"

    invoke-static {v1, v3, v4, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "Manage Animation List"

    const-string v4, "anim_addons"

    const-string v5, "anim_manage_list"

    invoke-static {v1, v5, v3, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Auto-detect & play custom add-on animation packs (.ycd)."

    const-string v6, "animation addon mod custom emote dance ycd"

    const-string v1, "ext_anim_addons_link"

    const-string v3, "anim_addons"

    const-string v4, "Animation Add-On"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLinkFront(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$44;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$44;-><init>(Lc/v;)V

    const-string v3, "pl_anim_stop"

    invoke-static {v0, v3, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->rebindBaseAction(Lc/v;Ljava/lang/String;Le/a;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/AnimAddOnPanel;->PLAYBACK_MODE_LABELS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$45;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$45;-><init>(Lc/v;)V

    const-string v1, "ext_pl_anim_mode"

    const-string v3, "Animation Style"

    const-string v4, "Controls playback mode for clip animations (Full Body Loop / Upper Body Walk / Play Once)."

    const-string v5, "animation style loop upper body once playback"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_1f

    iget-object v3, v0, Lc/v;->c:Lf/a;

    invoke-static {v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->getPlaybackMode(Lf/a;)I

    move-result v3

    iput v3, v1, Le/d;->t:I

    :cond_1f
    const-string v1, "ext_pl_anim_hdr_dance"

    const-string v3, "DANCE & PARTY"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "misschinese2_crystalmazemcs1_cs"

    const-string v7, "dance_loop_tao"

    const-string v1, "ext_pl_anim_club1"

    const-string v3, "Club Dance 1"

    const-string v4, "Groovy nightclub dance loop."

    const-string v5, "dance club party"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "special_ped@mountain_dancer@monologue_3@monologue_3a"

    const-string v7, "mnt_dnc_buttwag"

    const-string v1, "ext_pl_anim_club2"

    const-string v3, "Club Dance 2"

    const-string v4, "Upbeat party dance loop."

    const-string v5, "dance club groove"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "move_clown@p_m_two_idles@"

    const-string v7, "fidget_short_dance"

    const-string v1, "ext_pl_anim_silly"

    const-string v3, "Silly Dance"

    const-string v4, "Playful clown dance steps."

    const-string v5, "dance funny silly"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperdj"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_dj"

    const-string v3, "DJ Mix"

    const-string v4, "DJ turntable mixing hands."

    const-string v5, "dj music club mix"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperair_guitar"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_airg"

    const-string v3, "Air Guitar"

    const-string v4, "Rock out on invisible guitar."

    const-string v5, "air guitar rock music"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperair_synth"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_airs"

    const-string v3, "Air Synth"

    const-string v4, "Play invisible keyboard synth."

    const-string v5, "air synth keyboard music"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_CHEERING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_cheer"

    const-string v3, "Cheering"

    const-string v4, "Claps and cheers enthusiastically."

    const-string v5, "cheer clap happy party"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_STRIP_WATCH_STAND"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_clapw"

    const-string v3, "Clap & Watch"

    const-string v4, "Watches show while clapping."

    const-string v5, "clap watch cheer crowd"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_anim_hdr_emote"

    const-string v3, "EMOTES & GESTURES"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intuppersalute"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_salute"

    const-string v3, "Salute"

    const-string v4, "Military salute gesture."

    const-string v5, "salute respect military emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "friends@frj@ig_1"

    const-string v7, "wave_a"

    const-string v1, "ext_pl_anim_wave"

    const-string v3, "Wave Hello"

    const-string v4, "Friendly waving greeting."

    const-string v5, "wave hi hello greeting emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperthumbs_up"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_thumb"

    const-string v3, "Thumbs Up"

    const-string v4, "Gives an approving thumbs up."

    const-string v5, "thumbs up ok like emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperpeace"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_peace"

    const-string v3, "Peace Sign"

    const-string v4, "Flashes two-finger peace sign."

    const-string v5, "peace victory sign emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperface_palm"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_palm"

    const-string v3, "Facepalm"

    const-string v4, "Slaps forehead in disbelief."

    const-string v5, "facepalm fail sigh emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperslow_clap"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_sclap"

    const-string v3, "Slow Clap"

    const-string v4, "Sarcastic slow applause."

    const-string v5, "slow clap sarcastic emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperjazz_hands"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_jazz"

    const-string v3, "Jazz Hands"

    const-string v4, "Energetic jazz hands flourish."

    const-string v5, "jazz hands emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperno_way"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_noway"

    const-string v3, "No Way"

    const-string v4, "Shakes head and waves no."

    const-string v5, "no way refuse shake head"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperknuckle_crunch"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_knuck"

    const-string v3, "Knuckle Crunch"

    const-string v4, "Cracks knuckles before a fight."

    const-string v5, "knuckle crack fight emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperfinger"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_bird"

    const-string v3, "Middle Finger"

    const-string v4, "Rude middle finger taunt."

    const-string v5, "finger bird taunt rude"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intupperchicken_taunt"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_chick"

    const-string v3, "Chicken Taunt"

    const-string v4, "Flaps arms to mock opponent."

    const-string v5, "chicken taunt mock funny"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intcelebrationmale@finger_kiss"

    const-string v7, "finger_kiss"

    const-string v1, "ext_pl_anim_kiss"

    const-string v3, "Blow Kiss"

    const-string v4, "Blows a kiss celebration."

    const-string v5, "kiss blow emote love"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intcelebrationmale@bro_love"

    const-string v7, "bro_love"

    const-string v1, "ext_pl_anim_bro"

    const-string v3, "Bro Love"

    const-string v4, "Friendly fist-pump celebration."

    const-string v5, "bro love fist pump celebrate"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intcelebrationmale@freakout"

    const-string v7, "freakout"

    const-string v1, "ext_pl_anim_freak"

    const-string v3, "Freakout"

    const-string v4, "Dramatic panic freakout celebration."

    const-string v5, "freakout panic crazy emote"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_anim_hdr_fit"

    const-string v3, "FITNESS & SPORTS"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_MUSCLE_FLEX"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_flex"

    const-string v3, "Flex Muscles"

    const-string v4, "Shows off biceps and muscles."

    const-string v5, "flex muscle gym fitness"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_JOG_STANDING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_jog"

    const-string v3, "Jog in Place"

    const-string v4, "Warmup jogging on the spot."

    const-string v5, "jog run cardio fitness"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v6, "mini@triathlon"

    const-string v7, "idle_e"

    const-string v1, "ext_pl_anim_stretch"

    const-string v3, "Stretching"

    const-string v4, "Athletic warmup stretches."

    const-string v5, "stretch warmup sport fitness"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intcelebrationmale@shadow_boxing"

    const-string v7, "shadow_boxing"

    const-string v1, "ext_pl_anim_box"

    const-string v3, "Shadow Boxing"

    const-string v4, "Throws quick boxing punches."

    const-string v5, "boxing punch fight training"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "anim@mp_player_intcelebrationmale@karate_chops"

    const-string v7, "karate_chops"

    const-string v1, "ext_pl_anim_karate"

    const-string v3, "Karate Chops"

    const-string v4, "Performs martial arts chops."

    const-string v5, "karate kungfu martial arts"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_anim_hdr_chill"

    const-string v3, "CHILL & LIFESTYLE"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_AA_COFFEE"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sc_coff"

    const-string v3, "Drink Coffee"

    const-string v4, "Holds and sips coffee."

    const-string v5, "coffee drink scenario"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_DRINKING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_beer"

    const-string v3, "Drink Beer"

    const-string v4, "Drinks a bottle of beer."

    const-string v5, "beer drink alcohol chill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_SMOKING_POT"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_weed"

    const-string v3, "Smoke Joint"

    const-string v4, "Stands and smokes a joint."

    const-string v5, "smoke joint weed chill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_STAND_MOBILE"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_phone"

    const-string v3, "Text on Phone"

    const-string v4, "Checks and texts on smartphone."

    const-string v5, "phone mobile text chill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_MOBILE_FILM_SHOCKING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_film"

    const-string v3, "Record Video"

    const-string v4, "Films scene with phone camera."

    const-string v5, "film video phone camera"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_SUNBATHE"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sc_sun"

    const-string v3, "Sunbathe"

    const-string v4, "Lies down sunbathing."

    const-string v5, "sunbathe beach scenario"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_SUNBATHE_BACK"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_sunb"

    const-string v3, "Sunbathe (Back)"

    const-string v4, "Lies face-up sunbathing."

    const-string v5, "sunbathe back beach relax"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_PICNIC"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_sitg"

    const-string v3, "Sit on Ground"

    const-string v4, "Sits down casually on ground."

    const-string v5, "sit ground picnic relax"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v6, "timetable@ron@ig_5_p3"

    const-string v7, "ig_5_p3_base"

    const-string v1, "ext_pl_anim_sitr"

    const-string v3, "Sit Relaxed"

    const-string v4, "Relaxed seated lounge posture."

    const-string v5, "sit relax chair chill"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_LEANING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_lean"

    const-string v3, "Lean Wall"

    const-string v4, "Leans casually against a surface."

    const-string v5, "lean wall chill idle"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v6, "amb@world_human_hang_out_street@female_arms_crossed@base"

    const-string v7, "base"

    const-string v1, "ext_pl_anim_arms"

    const-string v3, "Cross Arms"

    const-string v4, "Stands with arms crossed."

    const-string v5, "cross arms fold idle pose"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_HANG_OUT_STREET"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_hang"

    const-string v3, "Street Hangout"

    const-string v4, "Casual street hangout idle."

    const-string v5, "hangout street idle chill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_PROSTITUTE_HIGH_CLASS"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_pose"

    const-string v3, "Posing Idle"

    const-string v4, "Stylish standing pose."

    const-string v5, "pose fashion idle"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_STAND_FISHING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_fish"

    const-string v3, "Fishing"

    const-string v4, "Holds a fishing rod by water."

    const-string v5, "fishing rod lake chill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_BUM_SLUMPED"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_slump"

    const-string v3, "Sleep / Slumped"

    const-string v4, "Lies slumped asleep on ground."

    const-string v5, "sleep slump nap rest"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_STUPOR"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_drunk"

    const-string v3, "Sit Drunk"

    const-string v4, "Sits dazed in a drunken stupor."

    const-string v5, "drunk stupor sit dizzy"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_anim_hdr_work"

    const-string v3, "WORK & ROLEPLAY"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_COP_IDLES"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_cop"

    const-string v3, "Cop Idle"

    const-string v4, "Police officer belt-rest posture."

    const-string v5, "cop police officer idle rp"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_SECURITY_SHINE_TORCH"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_torch"

    const-string v3, "Flashlight Patrol"

    const-string v4, "Shines security flashlight around."

    const-string v5, "flashlight torch guard patrol"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_PAPARAZZI"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sc_papa"

    const-string v3, "Paparazzi Camera"

    const-string v4, "Takes photos with camera."

    const-string v5, "camera photo scenario"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_TOURIST_MAP"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_map"

    const-string v3, "Check Map"

    const-string v4, "Opens and inspects tourist map."

    const-string v5, "map tourist read paper"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_CLIPBOARD"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_clipb"

    const-string v3, "Hold Clipboard"

    const-string v4, "Takes notes on a clipboard."

    const-string v5, "clipboard notes work inspect"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_WELDING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_sc_weld"

    const-string v3, "Welding Torch"

    const-string v4, "Welds with sparks."

    const-string v5, "weld sparks scenario"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_HAMMERING"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_hamm"

    const-string v3, "Hammering"

    const-string v4, "Hammers nails at work."

    const-string v5, "hammer construction work"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_CONST_DRILL"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_drill"

    const-string v3, "Jackhammer Drill"

    const-string v4, "Operates road construction drill."

    const-string v5, "drill jackhammer construction"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_GARDENER_LEAF_BLOWER"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_leaf"

    const-string v3, "Leaf Blower"

    const-string v4, "Clears leaves with a blower."

    const-string v5, "leaf blower gardener work"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_JANITOR"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_broom"

    const-string v3, "Sweep Broom"

    const-string v4, "Sweeps the floor with broom."

    const-string v5, "sweep broom janitor work"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_MAID_CLEAN"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_wash"

    const-string v3, "Clean Window"

    const-string v4, "Wipes and cleans glass window."

    const-string v5, "clean window maid wipe"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:WORLD_HUMAN_VEHICLE_MECHANIC"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_mech"

    const-string v3, "Car Mechanic"

    const-string v4, "Lies down repairing underneath."

    const-string v5, "mechanic repair under car"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:CODE_HUMAN_MEDIC_KNEEL"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_mkneel"

    const-string v3, "Medic Kneel"

    const-string v4, "Kneels to examine patient."

    const-string v5, "medic doctor kneel rp"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_scenario:CODE_HUMAN_MEDIC_TEND_TO_DEAD"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_anim_cpr"

    const-string v3, "CPR / Tend Medic"

    const-string v4, "Performs emergency medic aid."

    const-string v5, "cpr medic rescue doctor rp"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_anim_hdr_act"

    const-string v3, "ACTION & DRAMATIC"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "missminuteman_1ig_2"

    const-string v7, "handsup_base"

    const-string v1, "ext_pl_anim_hup"

    const-string v3, "Hands Up"

    const-string v4, "Raises both hands in surrender."

    const-string v5, "hands up surrender arrest rp"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "random@arrests@busted"

    const-string v7, "idle_a"

    const-string v1, "ext_pl_anim_kneel"

    const-string v3, "Surrender Kneel"

    const-string v4, "Kneels with hands behind head."

    const-string v5, "surrender kneel busted arrest"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "amb@code_human_cower@male@base"

    const-string v7, "base"

    const-string v1, "ext_pl_anim_cower"

    const-string v3, "Scared Cower"

    const-string v4, "Crouches in fear covering head."

    const-string v5, "scared cower hostage fear"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "misscarsteal4@aliens"

    const-string v7, "rehearsal_base_idle_director"

    const-string v1, "ext_pl_anim_think"

    const-string v3, "Think / Ponder"

    const-string v4, "Thoughtful chin-resting stance."

    const-string v5, "think ponder idea director"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "misslamar1dead_body"

    const-string v7, "dead_idle"

    const-string v1, "ext_pl_anim_fdead"

    const-string v3, "Fake Death"

    const-string v4, "Lies motionless playing dead."

    const-string v5, "fake dead pass out body"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "amb@medic@standing@kneel@base"

    const-string v7, "base"

    const-string v1, "ext_pl_anim_insp"

    const-string v3, "Inspect Ground"

    const-string v4, "Kneels closely inspecting ground."

    const-string v5, "inspect ground search crouch"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addClipAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "pl_ptfx"

    const-string v3, "Particle FX (TriggerFX)"

    invoke-static {v1, v2, v3, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Trigger instant or looped visual effects on your character & vehicle."

    const-string v6, "particle fx ptfx sparks fireworks clown alien"

    const-string v1, "ext_pl_ptfx_link"

    const-string v2, "player_ops"

    const-string v3, "pl_ptfx"

    const-string v4, "Particle FX (TriggerFX)"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->LOOP_PTFX_MODES:[Ljava/lang/String;

    const-string v1, "ext_pl_ptfx_loop:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_ptfx_loop"

    const-string v2, "pl_ptfx"

    const-string v3, "Looped Particle FX"

    const-string v4, "Continuously emits selected effect on player or vehicle."

    const-string v5, "loop ptfx trail"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "ext_pl_ptfx_once:1"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ptfx_1"

    const-string v2, "pl_ptfx"

    const-string v3, "Burst: Clown Smoke"

    const-string v4, "Triggers purple clown burst."

    const-string v5, "clown burst"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_ptfx_once:2"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ptfx_2"

    const-string v2, "pl_ptfx"

    const-string v3, "Burst: Firework Star"

    const-string v4, "Triggers firework starburst."

    const-string v5, "firework burst"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_ptfx_once:3"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ptfx_3"

    const-string v2, "pl_ptfx"

    const-string v3, "Burst: Alien Disintegrate"

    const-string v4, "Triggers alien plasma glow."

    const-string v5, "alien burst"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_ptfx_once:4"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ptfx_4"

    const-string v2, "pl_ptfx"

    const-string v3, "Burst: Electric Sparks"

    const-string v4, "Triggers electrical arcs."

    const-string v5, "electric sparks"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_pl_ptfx_once:6"

    invoke-static {v0, v1, v14}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ptfx_6"

    const-string v2, "pl_ptfx"

    const-string v3, "Burst: Money Rain"

    const-string v4, "Triggers shower of cash bills."

    const-string v5, "money cash rain"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_pl_tiny:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_tiny_t"

    const-string v2, "player_ops"

    const-string v3, "Tiny Player"

    const-string v4, "Shrinks player ped into mini scale."

    const-string v5, "tiny small shrink ped"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_pl_freeze:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_freeze_t"

    const-string v2, "player_ops"

    const-string v3, "Freeze Player Position"

    const-string v4, "Locks player position in place."

    const-string v5, "freeze player position"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_pl_scuba:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_scuba_t"

    const-string v2, "player_ops"

    const-string v3, "Scuba & Infinite Breath"

    const-string v4, "Equips scuba breathing & prevents drowning underwater."

    const-string v5, "scuba breath oxygen dive"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_pl_fast_regen:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_regen_t"

    const-string v2, "player_ops"

    const-string v3, "Fast Health Recharge"

    const-string v4, "Rapidly regenerates player health."

    const-string v5, "health regen recharge"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_pl_superman:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_sman_t"

    const-string v2, "player_ops"

    const-string v3, "Superman Flight Mode"

    const-string v4, "Fly straight toward where you look on foot."

    const-string v5, "superman fly flight air"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$46;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$46;-><init>()V

    move-wide/from16 v20, v8

    const-wide/16 v7, 0x0

    move-object v1, v10

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    move-object/from16 v33, v11

    move-object/from16 v34, v12

    const-wide v11, 0x3fc999999999999aL    # 0.2

    move-object v2, v13

    const/4 v13, 0x1

    const-wide/16 v14, 0x0

    move-object v3, v2

    const-string v2, "ext_pl_wet"

    move-object v4, v3

    const-string v3, "player_ops"

    move-object v5, v4

    const-string v4, "Wetness Level"

    move-object v6, v5

    const-string v5, "Adjusts ped clothing wetness height (0 = dry, 2 = soaked)."

    move-object/from16 v16, v6

    const-string v6, "wetness dry water"

    move-object/from16 v19, v16

    const-string v16, ""

    move-object/from16 v56, v1

    move-object/from16 v54, v33

    move-object/from16 v55, v34

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/16 v9, 0x0

    invoke-direct {v0, v2, v9, v10}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v11, v56

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v0, "ext_pl_give_chute"

    const-string v2, "Parachute Equipped"

    invoke-static {v1, v0, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_chute"

    const-string v2, "player_ops"

    const-string v3, "Give Parachute & Reserve"

    const-string v4, "Equips main and reserve parachutes immediately."

    const-string v5, "give parachute skydive"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_pl_full_armor"

    const-string v2, "Health & Armor Full"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_armor"

    const-string v2, "player_ops"

    const-string v3, "Refill Health & Armor"

    const-string v4, "Restores 100% health and full body armor."

    const-string v5, "armor health refill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->MOODS:[Ljava/lang/String;

    const-string v1, "ext_player_mood:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_pl_mood"

    const-string v2, "player_ops"

    const-string v3, "Player Mood"

    const-string v4, "Changes facial expression mood."

    const-string v5, "mood face expression"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v12, v55

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->WALKS:[Ljava/lang/String;

    const-string v1, "ext_player_walk:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_pl_walk"

    const-string v2, "player_ops"

    const-string v3, "Walking Style"

    const-string v4, "Changes ped movement/walking clipset."

    const-string v5, "walk movement style"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_vision_night:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_nv"

    const-string v2, "player_ops"

    const-string v3, "Night Vision"

    const-string v4, "Enables green Night Vision."

    const-string v5, "night vision"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v13, v54

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_vision_thermal:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_tv"

    const-string v2, "player_ops"

    const-string v3, "Thermal Vision"

    const-string v4, "Enables heat-signature Thermal Vision."

    const-string v5, "thermal vision"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->TIMECYCLES:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$47;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$47;-><init>(Lc/v;)V

    const-string v1, "ext_pl_tc"

    const-string v2, "player_ops"

    const-string v3, "Screen Filter (Timecycle)"

    const-string v4, "Applies visual screen timecycle filters."

    const-string v5, "timecycle filter vision"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_player_ghost_rider:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_ghost"

    const-string v2, "player_ops"

    const-string v3, "Ghost Rider Mode"

    const-string v4, "Fireproof flames on player & vehicle."

    const-string v5, "ghost rider fire"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_player_super_swim:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_pl_swim"

    const-string v2, "player_ops"

    const-string v3, "Super Swim"

    const-string v4, "Increases swimming speed."

    const-string v5, "super swim fast"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_player_ragdoll"

    const-string v2, "Ragdoll Triggered"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_rag"

    const-string v2, "player_ops"

    const-string v3, "Ragdoll Now"

    const-string v4, "Triggers ragdoll fall immediately."

    const-string v5, "ragdoll fall"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_player_suicide"

    const-string v2, "Done"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_pl_suicide"

    const-string v2, "player_ops"

    const-string v3, "Suicide"

    const-string v4, "Kills player ped immediately."

    const-string v5, "suicide kill"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "player_wardrobe"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_20

    const-string v1, "player_wardrobe"

    move-object v3, v1

    goto :goto_7

    :cond_20
    move-object/from16 v3, v19

    :goto_7
    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$48;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$48;-><init>(Lc/v;)V

    const-string v1, "ext_w_refresh"

    move-object v2, v3

    const-string v3, "Refresh Wardrobe Data"

    const-string v4, "Reloads all available clothing components, props & textures for the current character model."

    const-string v5, "refresh reload wardrobe data sync ped model"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    move-object v3, v2

    const-string v1, "ext_w_hdr_comp"

    const-string v2, "CLOTHING COMPONENTS"

    invoke-static {v0, v1, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x0

    const-string v2, "ext_w_head"

    const-string v4, "Head / Face"

    const-string v5, "Select head / face variation (all Story & Online styles)."

    const-string v6, "head face heritage"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x1

    const/4 v1, 0x1

    const-string v2, "ext_w_mask"

    const-string v4, "Mask / Beard"

    const-string v5, "Select mask / beard variation (all Story & Online styles)."

    const-string v6, "mask beard facewear"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x2

    const/4 v1, 0x2

    const-string v2, "ext_w_hair"

    const-string v4, "Hair"

    const-string v5, "Select hair variation (all Story & Online styles)."

    const-string v6, "hair style"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x3

    const/4 v1, 0x3

    const-string v2, "ext_w_torso"

    const-string v4, "Torso / Arms"

    const-string v5, "Select torso / arms variation (all Story & Online styles)."

    const-string v6, "torso arms upper"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x4

    const/4 v1, 0x4

    const-string v2, "ext_w_legs"

    const-string v4, "Legs / Pants"

    const-string v5, "Select legs / pants variation (all Story & Online styles)."

    const-string v6, "legs pants lower"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x5

    const/4 v1, 0x5

    const-string v2, "ext_w_bag"

    const-string v4, "Bag / Parachute"

    const-string v5, "Select bag / parachute variation (all Story & Online styles)."

    const-string v6, "bag parachute duffel"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x6

    const/4 v1, 0x6

    const-string v2, "ext_w_shoes"

    const-string v4, "Shoes"

    const-string v5, "Select shoes variation (all Story & Online styles)."

    const-string v6, "shoes feet boots"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x7

    const/4 v1, 0x7

    const-string v2, "ext_w_acc"

    const-string v4, "Accessories / Neck"

    const-string v5, "Select scarf, tie, chain or neck accessory variation."

    const-string v6, "accessories scarf tie chain neck"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/16 v7, 0x8

    const/16 v1, 0x8

    const-string v2, "ext_w_under"

    const-string v4, "Undershirt / Shirt"

    const-string v5, "Select undershirt / inner shirt variation."

    const-string v6, "undershirt inner shirt"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/16 v7, 0x9

    const/16 v1, 0x9

    const-string v2, "ext_w_armor"

    const-string v4, "Body Armor / Vest"

    const-string v5, "Select body armor / tactical vest variation."

    const-string v6, "body armor vest kevlar"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/16 v7, 0xa

    const/16 v1, 0xa

    const-string v2, "ext_w_decal"

    const-string v4, "Decals / Badges"

    const-string v5, "Select clothing decals, crew emblems & badges."

    const-string v6, "decals badges emblems"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/16 v7, 0xb

    const/16 v1, 0xb

    const-string v2, "ext_w_tops"

    const-string v4, "Tops / Jacket"

    const-string v5, "Select tops / jacket variation (all Story & Online styles)."

    const-string v6, "tops jacket shirt"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v1, 0xc

    const-string v2, "ext_w_comp_tex"

    const-string v4, "Component Texture"

    const-string v5, "Select color / texture variation for the last adjusted clothing component."

    const-string v6, "texture color variant style"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v1, "ext_w_hdr_prop"

    const-string v2, "PROPS & ACCESSORIES"

    invoke-static {v0, v1, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x2

    const/16 v1, 0xd

    const-string v2, "ext_w_hat"

    const-string v4, "Hat / Helmet"

    const-string v5, "Select hat / helmet variation (0 = none)."

    const-string v6, "hat helmet cap"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x1

    const/16 v1, 0xe

    const-string v2, "ext_w_glasses"

    const-string v4, "Glasses"

    const-string v5, "Select glasses variation (0 = none)."

    const-string v6, "glasses shades"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x2

    const/16 v1, 0xf

    const-string v2, "ext_w_ears"

    const-string v4, "Ears / Earrings"

    const-string v5, "Select earrings / earpiece variation (0 = none)."

    const-string v6, "ears earrings earpiece"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x6

    const/16 v1, 0x10

    const-string v2, "ext_w_watch"

    const-string v4, "Watch (Left Wrist)"

    const-string v5, "Select left-wrist watch variation (0 = none)."

    const-string v6, "watch wrist clock"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x7

    const/16 v1, 0x11

    const-string v2, "ext_w_bracelet"

    const-string v4, "Bracelet (Right Wrist)"

    const-string v5, "Select right-wrist bracelet variation (0 = none)."

    const-string v6, "bracelet wrist cuff"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/16 v1, 0x12

    const-string v2, "ext_w_prop_tex"

    const-string v4, "Prop Texture"

    const-string v5, "Select color / texture variation for the last adjusted prop."

    const-string v6, "prop texture color variant"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addWardrobeSelector(Lc/v;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    const-string v1, "ext_w_hdr_act"

    const-string v2, "OUTFIT ACTIONS"

    invoke-static {v0, v1, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$49;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$49;-><init>(Lc/v;)V

    const-string v1, "ext_w_rand"

    move-object v2, v3

    const-string v3, "Randomize Outfit"

    const-string v4, "Applies safe random clothing variations."

    const-string v5, "random clothes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    move-object v3, v2

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$50;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$50;-><init>(Lc/v;)V

    const-string v1, "ext_w_def"

    const-string v3, "Reset Default Outfit"

    const-string v4, "Restores default outfit for current model."

    const-string v5, "default clothes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    move-object v3, v2

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$51;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$51;-><init>(Lc/v;)V

    const-string v1, "ext_w_clrprops"

    const-string v3, "Clear All Props"

    const-string v4, "Removes all hats, glasses, earrings, watches & bracelets."

    const-string v5, "clear remove props hat glasses"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    move-object v3, v2

    const-string v1, "ext_ped_clean"

    const-string v2, "Player Cleaned"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_w_clean"

    move-object v2, v3

    const-string v3, "Clean & Dry Player"

    const-string v4, "Clears blood, dirt & wetness."

    const-string v5, "clean ped"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;Z)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$52;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$52;-><init>(Lc/v;)V

    const-string v1, "ext_wpn_grav"

    const-string v2, "weapon_ops"

    const-string v3, "Gravity Gun (Touch HUD)"

    const-string v4, "Physics telekinesis HUD: Grab, Pull, Push & Throw vehicles, peds & objects."

    const-string v5, "gravity gun telekinesis touch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGravToggleItem:Le/d;

    sget-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGravToggleItem:Le/d;

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$53;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$53;-><init>(Lc/v;)V

    const-string v1, "ext_wpn_forge"

    const-string v2, "weapon_ops"

    const-string v3, "Forge Gun (Touch HUD)"

    const-string v4, "Dedicated precision builder HUD: Pick, Rotate, Near/Far, Freeze in mid-air, Snap to ground & Delete."

    const-string v5, "forge gun build place rotate touch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sForgeToggleItem:Le/d;

    sget-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sForgeToggleItem:Le/d;

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_triggerbot:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_tbot"

    const-string v2, "weapon_ops"

    const-string v3, "Triggerbot (Auto-Aim Fire)"

    const-string v4, "Automatically fires a lethal headshot whenever you free-aim at an NPC."

    const-string v5, "triggerbot aimbot auto fire"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->BULLET_SWAPS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$54;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$54;-><init>(Lc/v;)V

    const-string v1, "ext_wpn_bswap"

    const-string v2, "weapon_ops"

    const-string v3, "Bullet Swap (Projectile Gun)"

    const-string v4, "Fires RPGs, Grenades, Flares, Fireworks, Snowballs, Railguns or Molotovs from any gun."

    const-string v5, "bullet gun projectile rpg"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->VEH_SHOOTERS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$55;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$55;-><init>(Lc/v;)V

    const-string v1, "ext_wpn_vshoot"

    const-string v2, "weapon_ops"

    const-string v3, "Vehicle Shooter Gun"

    const-string v4, "Fires selected vehicle out of your weapon."

    const-string v5, "vehicle gun shooter"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->PED_SHOOTERS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$56;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$56;-><init>(Lc/v;)V

    const-string v1, "ext_wpn_pshoot"

    const-string v2, "weapon_ops"

    const-string v3, "Ped & Animal Shooter Gun"

    const-string v4, "Launches selected ped or animal out of your weapon."

    const-string v5, "ped animal gun shooter"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->FX_GUN_MODES:[Ljava/lang/String;

    const-string v1, "ext_weap_fx_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_wpn_fxgun"

    const-string v2, "weapon_ops"

    const-string v3, "TriggerFX Impact Gun"

    const-string v4, "Spawns particle effects wherever your bullets land."

    const-string v5, "triggerfx gun impact ptfx"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_force_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_force"

    const-string v2, "weapon_ops"

    const-string v3, "Force Launch Gun"

    const-string v4, "Blasts any vehicle, ped, or object you shoot sky-high."

    const-string v5, "force launch gun"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_soul_switch:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_soul"

    const-string v2, "weapon_ops"

    const-string v3, "Soul-Switch Gun (SP)"

    const-string v4, "Shoot any NPC to instantly take over their body & position."

    const-string v5, "soul switch gun swap"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_magnet_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_magnet"

    const-string v2, "weapon_ops"

    const-string v3, "Magnet Gun"

    const-string v4, "Pulls nearby vehicles toward your aim point when shooting."

    const-string v5, "magnet gun"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_revival_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_revive"

    const-string v2, "weapon_ops"

    const-string v3, "Ped Revival Gun"

    const-string v4, "Shoot any dead ped to resurrect them."

    const-string v5, "revival gun revive"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_kaboom_gun:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_kaboom"

    const-string v2, "weapon_ops"

    const-string v3, "Kaboom Impact Gun"

    const-string v4, "Creates massive fiery blasts on bullet impact."

    const-string v5, "kaboom explosion gun"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_one_hit_kill:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_1hit"

    const-string v2, "weapon_ops"

    const-string v3, "One-Hit Kill"

    const-string v4, "100x player weapon damage."

    const-string v5, "one hit kill damage"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_autokill_enemies:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_autokill"

    const-string v2, "weapon_ops"

    const-string v3, "Auto-Kill Nearby Enemies"

    const-string v4, "Eliminates hostile enemies automatically."

    const-string v5, "auto kill enemies"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_inf_ammo:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_infres"

    const-string v2, "weapon_ops"

    const-string v3, "Infinite Reserve Ammo"

    const-string v4, "Never run out of reserve ammunition."

    const-string v5, "infinite ammo reserve"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_weap_invis:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wpn_invis"

    const-string v2, "weapon_ops"

    const-string v3, "Invisible Weapon"

    const-string v4, "Hides your equipped weapon model."

    const-string v5, "invisible weapon hide"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->WEAP_TINTS:[Ljava/lang/String;

    const-string v1, "ext_weap_tint:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_wpn_tint"

    const-string v2, "weapon_ops"

    const-string v3, "Weapon Tint"

    const-string v4, "Changes tint of current weapon."

    const-string v5, "weapon tint color"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    nop

    const-string v1, "ext_weap_attachments"

    const-string v2, "Weapon Attachments Applied"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wpn_att"

    const-string v2, "weapon_ops"

    const-string v3, "Attach All Weapon Mods"

    const-string v4, "Attaches suppressor, scope, flashlight & extended mag."

    const-string v5, "weapon attachments"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_weap_remove_all"

    const-string v2, "All Weapons Removed"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wpn_rem"

    const-string v2, "weapon_ops"

    const-string v3, "Remove All Weapons"

    const-string v4, "Clears all weapons from player."

    const-string v5, "remove weapons"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "ext_spn_scenes"

    const-string v3, "Manage Saved Files"

    const-string v7, "spooner_ops"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Tap a scene to load it."

    const-string v6, "save scene spooner objects"

    const-string v1, "ext_link_scenes"

    const-string v2, "spooner_ops"

    const-string v3, "ext_spn_scenes"

    const-string v4, "Manage Saved Files"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    invoke-virtual {v1, v7}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    const-string v14, "misc_ops"

    if-eqz v1, :cond_21

    move-object v2, v7

    goto :goto_8

    :cond_21
    move-object v2, v14

    :goto_8
    const-string v1, "ext_spn_hdr"

    const-string v3, "SPOONER TOUCH CONTROLS"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$57;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$57;-><init>(Lc/v;)V

    const-string v1, "ext_spn_touch"

    const-string v3, "Spooner Mode (FreeCam)"

    const-string v4, "Menyoo-style Spooner FreeCam with crosshair: swipe screen to look, grab/carry, switch CAM/OBJ, clone, lock & delete."

    const-string v5, "spooner mode freecam touch pad"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_spooner_select_aim"

    const-string v3, "Entity Selected"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_sel"

    const-string v3, "Select Entity In Front"

    const-string v4, "Selects entity in front of camera."

    const-string v5, "select entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "spn_props"

    const-string v4, "Selected Entity Properties"

    invoke-static {v1, v3, v4, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Invincible, Invisible, Gravity, Collision, Opacity, Attach, Clone & Teleport."

    const-string v6, "spooner entity properties alpha attach"

    const-string v1, "ext_spn_props_link"

    const-string v3, "spn_props"

    const-string v4, "Selected Entity Properties"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v15, v2

    const-string v1, "ext_spooner_freeze"

    const-string v2, "Toggled Freeze"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_frz"

    const-string v2, "spn_props"

    const-string v3, "Freeze / Unfreeze Entity"

    const-string v4, "Toggles freeze on selected entity."

    const-string v5, "freeze"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_invinc"

    const-string v2, "Toggled Invincible"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_inv"

    const-string v2, "spn_props"

    const-string v3, "Toggle Entity Invincible"

    const-string v4, "Makes selected entity indestructible."

    const-string v5, "invincible"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_invis"

    const-string v2, "Toggled Visibility"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_vis"

    const-string v2, "spn_props"

    const-string v3, "Toggle Entity Invisible"

    const-string v4, "Hides or shows selected entity."

    const-string v5, "invisible"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_gravity"

    const-string v2, "Toggled Gravity"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_grv"

    const-string v2, "spn_props"

    const-string v3, "Toggle Entity Gravity"

    const-string v4, "Enables or disables gravity on selected entity."

    const-string v5, "gravity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_collision"

    const-string v2, "Toggled Collision"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_col"

    const-string v2, "spn_props"

    const-string v3, "Toggle Entity Collision"

    const-string v4, "Enables or disables physical collision."

    const-string v5, "collision"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->ALPHA_LABELS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$58;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$58;-><init>(Lc/v;)V

    const-string v1, "ext_spn_p_alp"

    const-string v2, "spn_props"

    const-string v3, "Entity Opacity / Alpha"

    const-string v4, "Adjusts transparency of selected entity."

    const-string v5, "alpha opacity"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    const-string v1, "ext_spooner_attach"

    const-string v2, "Toggled Attachment"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_att"

    const-string v2, "spn_props"

    const-string v3, "Attach / Detach to Player"

    const-string v4, "Attaches selected entity onto player or vehicle."

    const-string v5, "attach detach"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_tp_to"

    const-string v2, "Teleported to Entity"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_tpto"

    const-string v2, "spn_props"

    const-string v3, "Teleport Player to Entity"

    const-string v4, "Warps player to selected entity."

    const-string v5, "tp entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_bring"

    const-string v2, "Brought Entity"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_brg"

    const-string v2, "spn_props"

    const-string v3, "Bring Entity to Player"

    const-string v4, "Moves selected entity in front of player."

    const-string v5, "bring entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_clone"

    const-string v2, "Cloned Entity"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_cln"

    const-string v2, "spn_props"

    const-string v3, "Clone Selected Entity"

    const-string v4, "Creates a duplicate of selected entity."

    const-string v5, "clone entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_drop"

    const-string v2, "Dropped Entity"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_drp"

    const-string v2, "spn_props"

    const-string v3, "Drop Entity to Ground"

    const-string v4, "Snaps selected entity onto ground."

    const-string v5, "drop entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_delete"

    const-string v2, "Entity Deleted"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_p_del"

    const-string v2, "spn_props"

    const-string v3, "Delete Selected Entity"

    const-string v4, "Deletes currently selected entity."

    const-string v5, "delete entity"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spn_hdr_sp"

    const-string v2, "QUICK SPAWN PROPS & ACTORS"

    invoke-static {v0, v1, v15, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_spooner_spawn:1:prop_mp_ramp_01"

    const-string v2, "Spawning Stunt Ramp"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_ramp"

    const-string v3, "Spawn Stunt Ramp"

    const-string v4, "Spawns & selects a stunt ramp."

    const-string v5, "ramp prop"

    move-object v2, v15

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:stt_prop_stunt_tube_s"

    const-string v3, "Spawning Stunt Tube"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_tube"

    const-string v3, "Spawn Stunt Tube"

    const-string v4, "Spawns & selects a stunt track tube."

    const-string v5, "stunt tube prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:prop_container_01a"

    const-string v3, "Spawning Container"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_cont"

    const-string v3, "Spawn Shipping Container"

    const-string v4, "Spawns & selects a container."

    const-string v5, "container prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:prop_barrel_exp_01a"

    const-string v3, "Spawning Barrel"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_barrel"

    const-string v3, "Spawn Explosive Barrel"

    const-string v4, "Spawns & selects an explosive barrel."

    const-string v5, "barrel prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:p_spinning_anus_s"

    const-string v3, "Spawning UFO"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_ufo"

    const-string v3, "Spawn Alien UFO"

    const-string v4, "Spawns & selects a UFO prop."

    const-string v5, "ufo alien prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:prop_ld_int_safe_01"

    const-string v3, "Spawning Safe"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_safe"

    const-string v3, "Spawn Gold Safe"

    const-string v4, "Spawns & selects a gold vault safe."

    const-string v5, "safe gold prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:1:prop_xmas_tree_int"

    const-string v3, "Spawning Tree"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_tree"

    const-string v3, "Spawn Christmas Tree"

    const-string v4, "Spawns & selects a festive tree."

    const-string v5, "xmas tree prop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:3:s_m_y_swat_01"

    const-string v3, "Spawning SWAT"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_ped_swat"

    const-string v3, "Spawn SWAT Officer"

    const-string v4, "Spawns & selects a SWAT ped."

    const-string v5, "swat ped"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:3:s_m_m_movalien_01"

    const-string v3, "Spawning Alien"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_ped_ali"

    const-string v3, "Spawn Space Alien"

    const-string v4, "Spawns & selects an alien ped."

    const-string v5, "alien ped"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_spooner_spawn:3:a_c_chop"

    const-string v3, "Spawning Chop"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_ped_chp"

    const-string v3, "Spawn Chop (Dog)"

    const-string v4, "Spawns & selects Chop the Rottweiler."

    const-string v5, "chop dog animal"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_spooner_delete_all"

    const-string v3, "Cleared Spawned Entities"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_spn_delall"

    const-string v3, "Delete All Spawned"

    const-string v4, "Deletes all Spooner-spawned entities."

    const-string v5, "delete all spooner"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_tp_up:50"

    const-string v2, "Warped Up 50m"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_up50"

    const-string v2, "teleport_ops"

    const-string v3, "Teleport Up 50m"

    const-string v4, "Warps straight up 50 meters (rooftops / skydive)."

    const-string v5, "tp up sky"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_tp_ground"

    const-string v2, "Warped to Ground"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_gnd"

    const-string v2, "teleport_ops"

    const-string v3, "Teleport to Ground"

    const-string v4, "Snaps cleanly down to ground elevation."

    const-string v5, "tp ground"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_tp_wp_here"

    const-string v2, "Waypoint Set"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_wphere"

    const-string v2, "teleport_ops"

    const-string v3, "Set Waypoint to Player"

    const-string v4, "Places map waypoint at your current location."

    const-string v5, "waypoint here"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "tp_safehouses"

    const-string v3, "Safehouses"

    const-string v7, "teleport_ops"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Michael, Franklin, Trevor & Floyd safehouses."

    const-string v6, "safehouse michael franklin trevor house"

    const-string v1, "ext_link_safe"

    const-string v2, "teleport_ops"

    const-string v3, "tp_safehouses"

    const-string v4, "Safehouses"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_tp_xyz:-813.6:179.5:72.2"

    move-object/from16 v2, v40

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_mich"

    const-string v2, "tp_safehouses"

    const-string v3, "Michael\'s Mansion"

    const-string v4, "Rockford Hills Mansion."

    const-string v5, "michael"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:7.1:536.6:176.0"

    const-string v2, "Teleported to Franklin\'s Villa"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_frk1"

    const-string v2, "tp_safehouses"

    const-string v3, "Franklin\'s House (Vinewood)"

    const-string v4, "Vinewood Hills Villa."

    const-string v5, "franklin vinewood"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-14.3:-1441.2:31.1"

    move-object/from16 v15, v39

    invoke-static {v0, v1, v15}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_frk2"

    const-string v2, "tp_safehouses"

    const-string v3, "Franklin\'s Aunt\'s House"

    const-string v4, "Forum Drive, Strawberry."

    const-string v5, "franklin aunt"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:1972.6:3817.0:33.4"

    move-object/from16 v2, v38

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_trev"

    const-string v2, "tp_safehouses"

    const-string v3, "Trevor\'s Trailer"

    const-string v4, "Sandy Shores Trailer."

    const-string v5, "trevor trailer"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-1155.4:-1518.5:10.6"

    const-string v2, "Teleported to Floyd\'s Apt"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_floyd"

    const-string v2, "tp_safehouses"

    const-string v3, "Floyd\'s Apartment"

    const-string v4, "Vespucci Beach Apartment."

    const-string v5, "floyd apartment"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:127.4:-1299.0:29.2"

    const-string v2, "Teleported to Strip Club"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_s_club"

    const-string v2, "tp_safehouses"

    const-string v3, "Vanilla Unicorn Office"

    const-string v4, "Strawberry Strip Club."

    const-string v5, "strip club"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "tp_shops"

    const-string v3, "Shops & Custom Garages"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Los Santos Customs, Ammu-Nation & Clothing Stores."

    const-string v6, "lsc customs garage shop ammunation clothes"

    const-string v1, "ext_link_shops"

    const-string v2, "teleport_ops"

    const-string v3, "tp_shops"

    const-string v4, "Shops & Custom Garages"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_tp_xyz:-362.5:-132.4:38.7"

    const-string v2, "Teleported to LSC Burton"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_lsc1"

    const-string v2, "tp_shops"

    const-string v3, "Los Santos Customs (Burton)"

    const-string v4, "Central LSC Garage."

    const-string v5, "lsc burton"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-1145.0:-1991.5:13.2"

    const-string v2, "Teleported to LSC Airport"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_lsc2"

    const-string v2, "tp_shops"

    const-string v3, "Los Santos Customs (Airport)"

    const-string v4, "LSIA LSC Garage."

    const-string v5, "lsc airport"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:725.5:-1088.8:22.2"

    const-string v2, "Teleported to LSC La Mesa"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_lsc3"

    const-string v2, "tp_shops"

    const-string v3, "Los Santos Customs (La Mesa)"

    const-string v4, "East LS LSC Garage."

    const-string v5, "lsc la mesa"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:1174.9:2645.2:37.8"

    const-string v2, "Teleported to LSC Harmony"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_lsc4"

    const-string v2, "tp_shops"

    const-string v3, "Los Santos Customs (Harmony)"

    const-string v4, "Route 68 LSC Garage."

    const-string v5, "lsc harmony"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:114.6:6620.8:31.8"

    const-string v2, "Teleported to Beeker\'s Garage"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_lsc5"

    const-string v2, "tp_shops"

    const-string v3, "Beeker\'s Garage (Paleto)"

    const-string v4, "Paleto Bay Custom Shop."

    const-string v5, "beekers paleto"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:18.6:-1110.8:29.8"

    const-string v2, "Teleported to Ammu-Nation"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_ammu"

    const-string v2, "tp_shops"

    const-string v3, "Ammu-Nation (Downtown)"

    const-string v4, "Pillbox Hill Weapons Store."

    const-string v5, "ammunation weapon store"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-714.8:-159.4:37.0"

    const-string v2, "Teleported to Ponsonbys"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_pons"

    const-string v2, "tp_shops"

    const-string v3, "Ponsonbys (Rockford Hills)"

    const-string v4, "Luxury Clothing Store."

    const-string v5, "ponsonbys clothes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:127.8:-212.2:54.6"

    const-string v2, "Teleported to Suburban"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_sub"

    const-string v2, "tp_shops"

    const-string v3, "Suburban (Hawick)"

    const-string v4, "Streetwear Clothing Store."

    const-string v5, "suburban clothes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-821.6:-1078.3:11.3"

    const-string v2, "Teleported to Binco"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_binc"

    const-string v2, "tp_shops"

    const-string v3, "Binco (Vespucci)"

    const-string v4, "Beach Clothing Store."

    const-string v5, "binco clothes"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "tp_extra_lm"

    const-string v3, "Landmarks, Sky & Underwater"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Maze Bank Roof, Vinewood Sign, Pier, High Altitude & Underwater."

    const-string v6, "maze bank vinewood sky underwater"

    const-string v1, "ext_link_xlm"

    const-string v2, "teleport_ops"

    const-string v3, "tp_extra_lm"

    const-string v4, "Landmarks, Sky & Underwater"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_tp_xyz:-75.0:-818.9:326.2"

    move-object/from16 v2, v37

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_maze"

    const-string v2, "tp_extra_lm"

    const-string v3, "Maze Bank Tower Roof"

    const-string v4, "Highest helipad in Los Santos."

    const-string v5, "maze bank"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:726.1:1196.9:326.5"

    move-object/from16 v2, v26

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_vine"

    const-string v2, "tp_extra_lm"

    const-string v3, "Vinewood Sign"

    const-string v4, "Iconic Vinewood Hills sign."

    const-string v5, "vinewood"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-1850.1:-1231.8:13.0"

    move-object/from16 v4, v36

    invoke-static {v0, v1, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_pier"

    const-string v2, "tp_extra_lm"

    const-string v3, "Del Perro Pier"

    const-string v4, "Fairground & Ferris Wheel."

    const-string v5, "pier beach"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-438.8:1076.1:352.4"

    const-string v2, "Teleported to Observatory"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_obs"

    const-string v2, "tp_extra_lm"

    const-string v3, "Galileo Observatory"

    const-string v4, "Panoramic city overlook."

    const-string v5, "observatory"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:924.9:47.0:81.1"

    const-string v2, "Teleported to Casino"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_cas"

    const-string v2, "tp_extra_lm"

    const-string v3, "Diamond Casino Exterior"

    const-string v4, "East Vinewood Casino."

    const-string v5, "casino"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:1741.5:3269.2:41.6"

    const-string v2, "Teleported to Sandy Airfield"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_sand"

    const-string v2, "tp_extra_lm"

    const-string v3, "Sandy Shores Airfield"

    const-string v4, "Blaine County Runway."

    const-string v5, "sandy airfield"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-105.0:6472.0:31.6"

    const-string v2, "Teleported to Paleto Bay"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_pale"

    const-string v2, "tp_extra_lm"

    const-string v3, "Paleto Bay"

    const-string v4, "Northern coastal town."

    const-string v5, "paleto bay"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:-75.0:-818.9:2500.0"

    const-string v2, "Teleported to High Altitude"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_sky"

    const-string v2, "tp_extra_lm"

    const-string v3, "High Altitude Skydive (2500m)"

    const-string v4, "Extreme skydiving altitude above Downtown."

    const-string v5, "high altitude skydive"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:760.5:7392.9:-125.0"

    const-string v2, "Teleported to Underwater UFO"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_ufo"

    const-string v2, "tp_extra_lm"

    const-string v3, "Underwater Sunken UFO"

    const-string v4, "Northern ocean seabed UFO wreck."

    const-string v5, "underwater ufo"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_tp_xyz:4273.9:2975.7:-170.7"

    const-string v2, "Teleported to Mystery Hatch"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_tp_htch"

    const-string v2, "tp_extra_lm"

    const-string v3, "Underwater Mystery Hatch"

    const-string v4, "Eastern seabed glowing hatch."

    const-string v5, "underwater hatch"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "tp_ipls"

    const-string v3, "IPL / Interior Teleports"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Load North Yankton, Aircraft Carrier, Super Yacht & Interiors."

    const-string v6, "ipl yankton carrier yacht interior"

    const-string v1, "ext_link_ipls"

    const-string v2, "teleport_ops"

    const-string v3, "tp_ipls"

    const-string v4, "IPL / Interior Teleports"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ext_ipl_load:north_yankton:1"

    const-string v2, "Teleported to North Yankton"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_ny"

    const-string v2, "tp_ipls"

    const-string v3, "North Yankton"

    const-string v4, "Loads North Yankton IPL and teleports."

    const-string v5, "north yankton"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:carrier:1"

    const-string v2, "Teleported to Carrier"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_car"

    const-string v2, "tp_ipls"

    const-string v3, "USS Luxington Carrier"

    const-string v4, "Loads Aircraft Carrier IPL and teleports."

    const-string v5, "carrier aircraft"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:yacht:1"

    const-string v2, "Teleported to Super Yacht"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_yacht"

    const-string v2, "tp_ipls"

    const-string v3, "Super Yacht"

    const-string v4, "Loads Super Yacht IPL and teleports."

    const-string v5, "yacht"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:cluckin_bell:1"

    const-string v2, "Teleported to Cluckin\' Bell"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_cb"

    const-string v2, "tp_ipls"

    const-string v3, "Cluckin\' Bell Factory"

    const-string v4, "Opens Cluckin\' Bell interior and teleports."

    const-string v5, "cluckin bell"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:jewelry:1"

    const-string v2, "Teleported to Vangelico"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_jewel"

    const-string v2, "tp_ipls"

    const-string v3, "Vangelico Jewelry Store"

    const-string v4, "Opens Jewelry Store interior and teleports."

    const-string v5, "jewelry vangelico"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:hospital:1"

    const-string v2, "Teleported to Hospital"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_hosp"

    const-string v2, "tp_ipls"

    const-string v3, "Pillbox Hill Hospital"

    const-string v4, "Opens Hospital interior and teleports."

    const-string v5, "hospital pillbox"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:morgue:1"

    const-string v2, "Teleported to Morgue"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_morgue"

    const-string v2, "tp_ipls"

    const-string v3, "Coroner Morgue"

    const-string v4, "Opens Morgue interior and teleports."

    const-string v5, "morgue coroner"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:lifeinvader:1"

    const-string v2, "Teleported to Lifeinvader"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_li"

    const-string v2, "tp_ipls"

    const-string v3, "Lifeinvader Office"

    const-string v4, "Opens Lifeinvader interior and teleports."

    const-string v5, "lifeinvader"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_ipl_load:cargoship:1"

    const-string v2, "Teleported to Cargo Ship"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_ipl_ship"

    const-string v2, "tp_ipls"

    const-string v3, "Cargo Ship"

    const-string v4, "Loads Cargo Ship IPL and teleports."

    const-string v5, "cargo ship"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "tp_saved_pos"

    const-string v3, "Save Position"

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Save and teleport back to your custom locations."

    const-string v6, "save position bookmark custom location coords"

    const-string v1, "ext_link_saved_pos"

    const-string v2, "teleport_ops"

    const-string v3, "tp_saved_pos"

    const-string v4, "Save Position"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "weather_ops"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_22

    const-string v1, "weather_ops"

    move-object v2, v1

    goto :goto_9

    :cond_22
    move-object v2, v14

    :goto_9
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "wth_snow"

    invoke-static {v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->removeItemById(Le/i;Ljava/lang/String;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$59;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$59;-><init>(Lc/v;)V

    const-string v1, "wth_snow"

    const-string v3, "Snow On Terrain"

    const-string v4, "Covers roads and landscape in snow."

    const-string v5, "snow ground winter"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->CLOUDS:[Ljava/lang/String;

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$60;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$60;-><init>(Lc/v;)V

    const-string v1, "ext_wth_cloud"

    const-string v3, "Cloud Hat Style"

    const-string v4, "Changes GTA V sky cloud formation."

    const-string v5, "cloud hat sky"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "time_ops"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_24

    const-string v1, "time_ops"

    move-object v2, v1

    goto :goto_a

    :cond_24
    move-object v2, v14

    :goto_a
    nop

    const-string v1, "ext_time_pause:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_t_pause"

    const-string v3, "Pause Clock Time"

    const-string v4, "Freezes the in-game sun & time of day."

    const-string v5, "pause freeze clock time"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_time_sync_sys:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_t_sync"

    const-string v3, "Sync With System Time"

    const-string v4, "Continuously syncs GTA V time with your device clock."

    const-string v5, "sync system clock real time"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$61;

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$61;-><init>(Le/d;)V

    move/from16 v32, v8

    const-wide/16 v7, 0x0

    move-wide/from16 v20, v9

    const-wide/high16 v9, 0x4037000000000000L    # 23.0

    move-object v3, v11

    move-object/from16 v34, v12

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    move-object/from16 v33, v13

    const/4 v13, 0x0

    move-object v4, v14

    const-wide/high16 v14, 0x4028000000000000L    # 12.0

    move-object/from16 v35, v3

    move-object v3, v2

    const-string v2, "ext_t_hour"

    move-object v5, v4

    const-string v4, "Hour"

    move-object v6, v5

    const-string v5, "Set in-game hour (0-23)."

    move-object/from16 v16, v6

    const-string v6, "hour clock time morning noon afternoon night"

    move-object/from16 v17, v16

    const-string v16, ""

    move-object/from16 v19, v17

    move-object/from16 v57, v33

    move-object/from16 v58, v34

    move-object/from16 v28, v35

    move-object/from16 v17, v0

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v20

    move-object v2, v3

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$62;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$62;-><init>(Le/d;)V

    const-wide v9, 0x404d800000000000L    # 59.0

    const-wide/16 v14, 0x0

    const-string v2, "ext_t_min"

    const-string v4, "Minute"

    const-string v5, "Set in-game minute (0-59)."

    const-string v6, "minute clock time"

    const-string v16, ""

    move-object/from16 v17, v1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v21

    move-object v2, v3

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$63;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$63;-><init>()V

    const-wide v7, 0x3fb999999999999aL    # 0.1

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    const-wide v11, 0x3fb999999999999aL    # 0.1

    const/4 v13, 0x1

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const-string v2, "ext_t_scale"

    const-string v4, "World Speed"

    const-string v5, "Adjusts world simulation speed (0.1x slow-motion to 1.0x normal)."

    const-string v6, "slow motion world speed time scale"

    const-string v16, "x"

    move-object/from16 v22, v0

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    move-object v14, v3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v2, v3, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v3, v28

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "ext_t_hdr_pre"

    const-string v2, "PRESETS"

    invoke-static {v1, v0, v14, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const/4 v1, 0x6

    const/4 v2, 0x0

    const-string v6, "Time set to Sunrise (06:00)"

    move-object/from16 v0, p0

    move-object/from16 v35, v3

    move-object/from16 v16, v19

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    move-object/from16 v3, v22

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;

    move-result-object v6

    move-object v7, v4

    move-object v8, v5

    const-string v1, "ext_t_sunrise"

    const-string v3, "Sunrise (06:00)"

    const-string v4, "Sets in-game time to 06:00 (Sunrise / Morning)."

    const-string v5, "sunrise morning dawn 06:00 time preset"

    move-object v2, v14

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const/16 v1, 0xc

    const/4 v2, 0x0

    const-string v6, "Time set to Noon (12:00)"

    move-object v4, v7

    move-object v5, v8

    move-object/from16 v3, v22

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_t_noon"

    const-string v3, "Noon (12:00)"

    const-string v4, "Sets in-game time to 12:00 (Noon / Midday)."

    const-string v5, "noon midday day 12:00 time preset"

    move-object v2, v14

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const/16 v1, 0x13

    const/4 v2, 0x0

    const-string v6, "Time set to Sunset (19:00)"

    move-object v4, v7

    move-object v5, v8

    move-object/from16 v3, v22

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_t_sunset"

    const-string v3, "Sunset (19:00)"

    const-string v4, "Sets in-game time to 19:00 (Sunset / Evening)."

    const-string v5, "sunset afternoon dusk evening 19:00 time preset"

    move-object v2, v14

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const/16 v1, 0x17

    const/4 v2, 0x0

    const-string v6, "Time set to Night (23:00)"

    move-object v4, v7

    move-object v5, v8

    move-object/from16 v3, v22

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_t_night"

    const-string v3, "Night (23:00)"

    const-string v4, "Sets in-game time to 23:00 (Night / Midnight)."

    const-string v5, "night midnight dark 23:00 time preset"

    move-object v2, v14

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "World Options"

    const-string v3, "main"

    const-string v4, "world_ops"

    invoke-static {v1, v4, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "World actions, traffic/ped density, EMP blackout, riot, fireworks & meteors."

    const-string v6, "world emp riot fireworks meteors traffic"

    const-string v1, "ext_main_world"

    const-string v2, "main"

    const-string v3, "world_ops"

    const-string v4, "World Options"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_wld_hdr_act"

    const-string v2, "WORLD ACTIONS"

    const-string v3, "world_ops"

    invoke-static {v0, v1, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_world_kill_enemies"

    const-string v2, "Eliminated Nearby Enemies"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_killen"

    move-object v2, v3

    const-string v3, "Kill Nearby Enemies"

    const-string v4, "Instantly eliminates hostile enemies around you."

    const-string v5, "kill enemies"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_world_explode_vehs"

    const-string v3, "Exploded Nearby Vehicles"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_expveh"

    const-string v3, "Explode Nearby Vehicles"

    const-string v4, "Detonates nearby traffic vehicles around you."

    const-string v5, "explode vehicles"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_world_clear_area"

    const-string v3, "Area Cleared"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_clear"

    const-string v3, "Clear Traffic & Peds"

    const-string v4, "Clears nearby vehicles, pedestrians, cops & projectiles."

    const-string v5, "clear area traffic peds"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_world_fireworks_burst"

    const-string v3, "Fireworks Launched"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_fw_once"

    const-string v3, "Launch Fireworks Burst"

    const-string v4, "Fires an instant colorful burst of fireworks overhead."

    const-string v5, "fireworks burst"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_world_meteor_strike"

    const-string v3, "Meteor Strike Triggered"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_met_once"

    const-string v3, "Drop Meteor Strike"

    const-string v4, "Calls down an immediate meteor strike nearby."

    const-string v5, "meteor strike"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_world_bounce_vehs"

    const-string v3, "Bounced Nearby Vehicles"

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_wld_jmp_once"

    const-string v3, "Bounce Nearby Vehicles"

    const-string v4, "Launches nearby traffic vehicles into the air."

    const-string v5, "bounce jump vehicles"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    const-string v1, "ext_wld_hdr_pop"

    const-string v3, "POPULATION DENSITY"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$64;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$64;-><init>()V

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    const-wide v11, 0x3fc999999999999aL    # 0.2

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    move-object v3, v2

    const-string v2, "ext_wld_vdens"

    const-string v4, "Traffic Density"

    const-string v5, "Scales ambient vehicle traffic (0.0x empty roads to 2.0x heavy)."

    const-string v6, "traffic vehicle density"

    const-string v16, "x"

    move-object/from16 v28, v1

    move-object v1, v0

    move-object/from16 v0, v28

    move-object/from16 v59, v19

    move-object/from16 v28, v35

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v2, v4, v5}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v1, v28

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$65;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$65;-><init>()V

    const-string v2, "ext_wld_pdens"

    const-string v4, "Pedestrian Density"

    const-string v5, "Scales ambient pedestrian density (0.0x empty to 2.0x crowded)."

    const-string v6, "pedestrian npc density"

    const-string v16, "x"

    move-object/from16 v60, v1

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v2, v4, v5}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v10, v60

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "ext_wld_hdr_mode"

    const-string v2, "CONTINUOUS MODES"

    invoke-static {v1, v0, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v0, "ext_world_emp:"

    invoke-static {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_emp"

    move-object v2, v3

    const-string v3, "EMP Blackout Mode"

    const-string v4, "Turns off all city artificial lights."

    const-string v5, "emp blackout lights"

    move-object/from16 v0, p0

    move-object/from16 v35, v10

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    move-object/from16 v8, v57

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_world_riot:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_riot"

    const-string v3, "Pedestrian Riot Mode"

    const-string v4, "Makes citizens riot across Los Santos."

    const-string v5, "riot massacre peds"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_world_freeze_peds:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_fpeds"

    const-string v3, "Freeze Nearby Peds"

    const-string v4, "Freezes nearby NPCs in place (unfreezes when turned off)."

    const-string v5, "freeze peds"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_world_fireworks:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_fw"

    const-string v3, "Continuous Fireworks"

    const-string v4, "Continuously launches fireworks in the sky."

    const-string v5, "fireworks loop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_world_meteors:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_met"

    const-string v3, "Continuous Meteors"

    const-string v4, "Continuously triggers meteor impacts nearby."

    const-string v5, "meteor shower loop"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_world_jump_around:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_wld_jump"

    const-string v3, "Jump-Around Mode"

    const-string v4, "Continuously bounces nearby vehicles."

    const-string v5, "jump around vehicles"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_misc_mobile_radio:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_radio"

    const-string v2, "misc_ops"

    const-string v3, "Mobile Radio"

    const-string v4, "Listen to GTA V radio on foot."

    const-string v5, "mobile radio music"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_misc_radio_skip"

    const-string v2, "Skipped Radio Track"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_m_skip"

    const-string v2, "misc_ops"

    const-string v3, "Skip Radio Track"

    const-string v4, "Skips current radio track."

    const-string v5, "skip radio"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_misc_hide_radar:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_radar"

    const-string v2, "misc_ops"

    const-string v3, "Hide Radar / Minimap"

    const-string v4, "Hides minimap cleanly."

    const-string v5, "hide radar minimap"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_misc_hide_hud:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_fullhud"

    const-string v2, "misc_ops"

    const-string v3, "Hide Full HUD & Radar"

    const-string v4, "Clean cinematic screenshot mode hiding all HUD elements."

    const-string v5, "hide full hud cinematic"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_misc_bigmap:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_bigmap"

    const-string v2, "misc_ops"

    const-string v3, "Expanded Big Minimap"

    const-string v4, "Enlarges the radar minimap continuously."

    const-string v5, "big map radar expand"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->CAM_MODES:[Ljava/lang/String;

    const-string v1, "ext_misc_cam_mode:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execOption(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v7

    const-string v1, "ext_m_cammode"

    const-string v2, "misc_ops"

    const-string v3, "Camera View Mode"

    const-string v4, "Switch between Near, Mid, Far & First-Person camera."

    const-string v5, "camera view first third person"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Le/c;)Le/d;

    nop

    const-string v1, "ext_misc_cinematic:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_cinem"

    const-string v2, "misc_ops"

    const-string v3, "Cinematic Camera"

    const-string v4, "Toggles GTA V cinematic camera angle."

    const-string v5, "cinematic camera"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    nop

    const-string v1, "ext_misc_stop_shake:"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execToggle(Lc/v;Ljava/lang/String;)Le/c;

    move-result-object v6

    const-string v1, "ext_m_noshake"

    const-string v2, "misc_ops"

    const-string v3, "Stop Camera Shake"

    const-string v4, "Disables all explosion, vehicle, weapon & script camera shake."

    const-string v5, "stop camera shake no shake"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/c;)Le/d;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "misc_cutscenes"

    const-string v3, "Cutscene Player"

    move-object/from16 v7, v59

    invoke-static {v1, v2, v3, v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Play or stop classic Story Mode cutscenes."

    const-string v6, "cutscene player story movie"

    const-string v1, "ext_m_cut_link"

    const-string v2, "misc_ops"

    const-string v3, "misc_cutscenes"

    const-string v4, "Cutscene Player"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    const-string v1, "ext_misc_stop_cutscene"

    const-string v2, "Stopped Cutscene"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_cut_stop"

    const-string v2, "misc_cutscenes"

    const-string v3, "Stop Active Cutscene"

    const-string v4, "Skips current running cutscene immediately."

    const-string v5, "stop cutscene"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_misc_play_cutscene:pro_mcs_1"

    const-string v9, "Loading Cutscene..."

    invoke-static {v0, v1, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_cut_pro1"

    const-string v2, "misc_cutscenes"

    const-string v3, "Prologue: Bank Vault"

    const-string v4, "Plays Prologue heist cutscene."

    const-string v5, "prologue"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_misc_play_cutscene:arm_1_mcs_2_concat"

    invoke-static {v0, v1, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_cut_arm1"

    const-string v2, "misc_cutscenes"

    const-string v3, "Franklin & Lamar Intro"

    const-string v4, "Plays Armenian 1 intro cutscene."

    const-string v5, "franklin lamar"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_misc_play_cutscene:pro_mcs_7_concat"

    invoke-static {v0, v1, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_cut_fam1"

    const-string v2, "misc_cutscenes"

    const-string v3, "Michael & Therapist"

    const-string v4, "Plays Michael intro cutscene."

    const-string v5, "michael therapist"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    const-string v1, "ext_misc_play_cutscene:trv_1_mcs_1_p1"

    invoke-static {v0, v1, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar;->execAction(Lc/v;Ljava/lang/String;Ljava/lang/String;)Le/a;

    move-result-object v6

    const-string v1, "ext_cut_trv1"

    const-string v2, "misc_cutscenes"

    const-string v3, "Trevor Intro (Mr. Philips)"

    const-string v4, "Plays Trevor desert intro."

    const-string v5, "trevor intro"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;

    new-instance v17, Lcom/d4trainer/plus/D4TMenuRegistrar$66;

    invoke-direct/range {v17 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar$66;-><init>()V

    move-object/from16 v16, v7

    move-object/from16 v33, v8

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x4018000000000000L    # 6.0

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-string v2, "ext_m_fwant"

    const-string v3, "misc_ops"

    const-string v4, "Fake Wanted Level"

    const-string v5, "Displays cosmetic wanted stars."

    const-string v6, "fake wanted"

    move-object/from16 v19, v16

    const-string v16, ""

    move-object/from16 v1, p0

    move-object/from16 v61, v33

    move-object/from16 v62, v35

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    const-wide/16 v8, 0x0

    invoke-direct {v0, v2, v8, v9}, Lcom/d4trainer/plus/D4TMenuRegistrar$TrackedSlider;-><init>(Le/d;D)V

    move-object/from16 v3, v62

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$67;

    move-object/from16 v12, v58

    move-object/from16 v0, v61

    invoke-direct {v7, v0, v12, v3, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$67;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lc/v;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$68;

    invoke-direct {v6, v7, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$68;-><init>(Ljava/lang/Runnable;Lc/v;)V

    const-string v1, "ext_m_reset"

    const-string v2, "misc_ops"

    const-string v3, "Reset All Extra Toggles"

    const-string v4, "Resets all active trainer extra toggles & visual modes."

    const-string v5, "reset all toggles"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v2, "set_reset_all"

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/d;

    if-eqz v1, :cond_25

    iget-object v2, v1, Le/d;->y:Le/a;

    iget-object v6, v0, Lc/v;->f:Lc/G;

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$69;

    move-object/from16 v1, p0

    move-object v3, v7

    move-object/from16 v4, v18

    move-object/from16 v5, v30

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar$69;-><init>(Lc/v;Le/a;Ljava/lang/Runnable;Le/d;Le/d;)V

    move-object/from16 v63, v1

    move-object v1, v0

    move-object/from16 v0, v63

    const-string v2, "set_reset_all"

    invoke-virtual {v6, v2, v1}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    :cond_25
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v2, "settings"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_26

    const-string v14, "settings"

    move-object v2, v14

    goto :goto_b

    :cond_26
    move-object/from16 v2, v19

    :goto_b
    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "settings_size"

    const-string v4, "Set Width & Length"

    invoke-static {v1, v3, v4, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Adjust Trainer menu width and length using arrows or direct numeric input."

    const-string v6, "width length size resize menu panel dimensions"

    const-string v1, "ext_set_size_link"

    const-string v3, "settings_size"

    const-string v4, "Set Width & Length"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v19, v2

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->getEffectiveWidthPct(Lc/v;)I

    move-result v1

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->getEffectiveLengthPct(Lc/v;)I

    move-result v2

    int-to-double v14, v1

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$70;

    invoke-direct {v1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$70;-><init>(Lc/v;)V

    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    const-wide/high16 v11, 0x4014000000000000L    # 5.0

    const/4 v13, 0x0

    move v3, v2

    const-string v2, "ext_set_width"

    move v4, v3

    const-string v3, "settings_size"

    move v5, v4

    const-string v4, "Menu Width"

    move v6, v5

    const-string v5, "Use arrows (-/+5%) or tap value to type exact width (20% - 100%)."

    move/from16 v16, v6

    const-string v6, "menu width size resize horizontal"

    move/from16 v17, v16

    const-string v16, "%"

    move-object/from16 v63, v1

    move-object v1, v0

    move/from16 v0, v17

    move-object/from16 v17, v63

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v2

    sput-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWidthSliderItem:Le/d;

    int-to-double v14, v0

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$71;

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$71;-><init>(Lc/v;)V

    const-string v2, "ext_set_length"

    const-string v3, "settings_size"

    const-string v4, "Menu Length"

    const-string v5, "Use arrows (-/+5%) or tap value to type exact length (20% - 100%)."

    const-string v6, "menu length height size resize vertical"

    const-string v16, "%"

    move-object/from16 v17, v0

    invoke-static/range {v1 .. v17}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSlider(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDIDLjava/lang/String;Le/c;)Le/d;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sLengthSliderItem:Le/d;

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$72;

    invoke-direct {v6, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar$72;-><init>(Lc/v;)V

    const-string v1, "ext_set_size_reset"

    const-string v2, "settings_size"

    const-string v3, "Reset Width & Length"

    const-string v4, "Restore automatic menu width and height for the current screen."

    const-string v5, "reset width length default auto size"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    nop

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languages()[Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$73;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$73;-><init>(Lc/v;)V

    const-string v1, "ext_set_lang"

    const-string v3, "Language"

    const-string v4, "Switch Trainer UI language."

    const-string v5, "language bahasa"

    move-object/from16 v2, v19

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    const-string v1, "ext_set_gp_hdr"

    const-string v3, "Gamepad Trigger Set"

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isEnabled(Lc/v;)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$74;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$74;-><init>(Lc/v;)V

    const-string v1, "ext_gp_enable"

    const-string v3, "Gamepad Support"

    const-string v4, "Enable controller menu navigation and custom gamepad triggers."

    const-string v5, "gamepad controller support enable"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_LABELS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$75;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$75;-><init>(Lc/v;)V

    const-string v1, "ext_gp_open_combo"

    const-string v3, "Open / Close Menu Trigger"

    const-string v4, "Gamepad button combo used to open or close the Trainer menu."

    const-string v5, "gamepad open close menu combo trigger"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "Gamepad Trigger Set"

    const-string v9, "settings_gp_triggers"

    invoke-static {v1, v9, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Bind up to 8 gamepad combos to trigger Trainer functions instantly during gameplay."

    const-string v6, "gamepad trigger set slots shortcuts bindings"

    const-string v1, "ext_gp_slots_link"

    const-string v3, "settings_gp_triggers"

    const-string v4, "Function Trigger Slots (1-8)"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isBlockGameInMenu(Lc/v;)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$76;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$76;-><init>(Lc/v;)V

    const-string v1, "ext_gp_block"

    const-string v3, "Block Game Input in Menu"

    const-string v4, "Prevents GTA V from reacting to controller buttons & sticks while the menu is open."

    const-string v5, "gamepad block input menu"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    nop

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isStickNavEnabled(Lc/v;)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$77;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$77;-><init>(Lc/v;)V

    const-string v1, "ext_gp_stick"

    const-string v3, "Left Stick Menu Navigation"

    const-string v4, "Navigate Trainer rows and adjust values with the Left Analog Stick as well as D-Pad."

    const-string v5, "gamepad left stick navigation"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    nop

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->isAnalogModesEnabled(Lc/v;)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/plus/D4TMenuRegistrar$78;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$78;-><init>(Lc/v;)V

    const-string v1, "ext_gp_analog"

    const-string v3, "Gamepad FreeCam / Fly / Spooner"

    const-string v4, "Control FreeCam, No-Clip, Vehicle Fly, Spooner, Gravity & Forge Gun directly with gamepad."

    const-string v5, "gamepad analog freecam fly noclip spooner forge"

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addToggle(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLe/c;)Le/d;

    iget-object v1, v0, Lc/v;->e:Le/i;

    const-string v3, "Gamepad Controls Guide"

    const-string v7, "settings_gp_guide"

    invoke-static {v1, v7, v3, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->ensureSubmenu(Le/i;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "View the full list of controller bindings for menu navigation, FreeCam, Spooner, Gravity & Forge Gun."

    const-string v6, "gamepad controls map guide list help"

    const-string v1, "ext_gp_guide_link"

    const-string v3, "settings_gp_guide"

    const-string v4, "Gamepad Controls Guide"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSubmenuLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_LABELS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result v2

    aget-object v4, v1, v2

    const-string v1, "ext_gpg_hdr_menu"

    const-string v2, "MENU NAVIGATION"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Open / Close Menu"

    const-string v5, "Toggles the Trainer menu overlay from gameplay or closes it."

    const-string v1, "ext_gpg_open"

    const-string v2, "settings_gp_guide"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideOpenRow:Le/d;

    const-string v4, "D-Pad / L-Stick"

    const-string v5, "Navigate rows up and down or adjust option/slider values left and right."

    const-string v1, "ext_gpg_move"

    const-string v2, "settings_gp_guide"

    const-string v3, "Move Selection"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "A / Cross"

    const-string v5, "Opens highlighted submenu, toggles switch, or executes action."

    const-string v1, "ext_gpg_ok"

    const-string v2, "settings_gp_guide"

    const-string v3, "Select / Toggle"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "B / Circle"

    const-string v5, "Returns to the previous menu or closes the overlay from root."

    const-string v1, "ext_gpg_back"

    const-string v2, "settings_gp_guide"

    const-string v3, "Back / Close"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "LB / RB"

    const-string v5, "Jumps directly between quick category tabs."

    const-string v1, "ext_gpg_tabs"

    const-string v2, "settings_gp_guide"

    const-string v3, "Switch Category Tabs"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "LT / RT"

    const-string v5, "Pages up or down five rows at a time."

    const-string v1, "ext_gpg_page"

    const-string v2, "settings_gp_guide"

    const-string v3, "Fast Scroll (5 Rows)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "X / Square"

    const-string v5, "Pins or removes the selected feature from Favourites."

    const-string v1, "ext_gpg_fav"

    const-string v2, "settings_gp_guide"

    const-string v3, "Pin / Unpin Favourite"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "Y / Triangle"

    const-string v5, "Temporarily hides the panel to inspect the game world."

    const-string v1, "ext_gpg_peek"

    const-string v2, "settings_gp_guide"

    const-string v3, "Peek Through Overlay"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v1, "ext_gpg_hdr_fly"

    const-string v2, "FREECAM / NO-CLIP / VEH FLY"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Left Stick"

    const-string v5, "Strafe and move forward or backward smoothly."

    const-string v1, "ext_gpg_f_move"

    const-string v2, "settings_gp_guide"

    const-string v3, "Move / Fly Direction"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "Right Stick"

    const-string v5, "Rotate camera, heading, or vehicle orientation."

    const-string v1, "ext_gpg_f_look"

    const-string v2, "settings_gp_guide"

    const-string v3, "Look / Pitch & Yaw"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "RT / LT"

    const-string v5, "Smooth analog elevation control."

    const-string v1, "ext_gpg_f_alt"

    const-string v2, "settings_gp_guide"

    const-string v3, "Ascend / Descend"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "LB / RB"

    const-string v5, "Adjusts movement speed multiplier on the fly."

    const-string v1, "ext_gpg_f_spd"

    const-string v2, "settings_gp_guide"

    const-string v3, "Slower / Faster Speed"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "A / Cross"

    const-string v5, "Teleports to FreeCam spot or flips vehicle upright in Vehicle Fly."

    const-string v1, "ext_gpg_f_tp"

    const-string v2, "settings_gp_guide"

    const-string v3, "TP Here (FreeCam) / Flip (Fly)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "B / Circle"

    const-string v5, "Cleanly exits the active flight or camera mode."

    const-string v1, "ext_gpg_f_exit"

    const-string v2, "settings_gp_guide"

    const-string v3, "Exit Active Mode"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v1, "ext_gpg_hdr_nos"

    const-string v2, "NITROUS & PANELS"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroGpButtonLabel()Ljava/lang/String;

    move-result-object v4

    const-string v1, "ext_gpg_nos_fire"

    const-string v2, "settings_gp_guide"

    const-string v3, "Fire Nitrous (While Driving)"

    const-string v5, "Triggers Nitrous in Hold or Touch Toggle mode simultaneously with RT gas and steering."

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    const-string v4, "D-Pad / A / B"

    const-string v5, "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard, Color Studio & Input dialogs; LB/RB switches tabs."

    const-string v1, "ext_gpg_pnl_nav"

    const-string v2, "settings_gp_guide"

    const-string v3, "Doors, Add-On & Color Panels"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v1, "ext_gpg_hdr_spn"

    const-string v2, "OBJECT SPOONER"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "L3"

    const-string v5, "Switches between flying Spooner FreeCam (CAM) and precision entity movement (OBJ)."

    const-string v1, "ext_gpg_s_cam"

    const-string v2, "settings_gp_guide"

    const-string v3, "Switch Cam / Object Mode"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "A / Cross"

    const-string v5, "Grabs/carries aimed entity in CAM mode or selects entity in OBJ mode."

    const-string v1, "ext_gpg_s_grab"

    const-string v2, "settings_gp_guide"

    const-string v3, "Grab / Select Entity"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "L-Stick / R-Stick"

    const-string v5, "Translates entity with Left Stick and rotates with Right Stick."

    const-string v1, "ext_gpg_s_move"

    const-string v2, "settings_gp_guide"

    const-string v3, "Move / Rotate Entity"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "LB / RB"

    const-string v5, "Tilts selected entity roll axis smoothly."

    const-string v1, "ext_gpg_s_roll"

    const-string v2, "settings_gp_guide"

    const-string v3, "Roll Left / Right"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "R3 / R3 + D-Pad"

    const-string v5, "Tap R3 to level pitch & roll upright; hold R3 + D-Pad Up/Down to push further or pull closer."

    const-string v1, "ext_gpg_s_lvl"

    const-string v2, "settings_gp_guide"

    const-string v3, "Level Rotation / Carry Distance"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "X / Y"

    const-string v5, "X clones the selected entity; Y toggles freeze lock."

    const-string v1, "ext_gpg_s_act"

    const-string v2, "settings_gp_guide"

    const-string v3, "Clone / Lock Freeze"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "D-Pad Down / Up"

    const-string v5, "D-Pad Down places entity on ground; D-Pad Up deletes selected entity."

    const-string v1, "ext_gpg_s_drop"

    const-string v2, "settings_gp_guide"

    const-string v3, "Drop / Delete Entity"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "D-Pad L / R"

    const-string v5, "Adjusts Spooner movement and rotation speed."

    const-string v1, "ext_gpg_s_spd"

    const-string v2, "settings_gp_guide"

    const-string v3, "Slower / Faster Speed"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v1, "ext_gpg_hdr_gun"

    const-string v2, "GRAVITY GUN & FORGE GUN"

    invoke-static {v0, v1, v7, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "A / Cross"

    const-string v5, "Picks up aimed entity or releases held entity."

    const-string v1, "ext_gpg_g_grab"

    const-string v2, "settings_gp_guide"

    const-string v3, "Grab / Pick / Drop"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "X / Square"

    const-string v5, "Launches entity in Gravity Gun or snaps to ground in Forge Gun."

    const-string v1, "ext_gpg_g_act"

    const-string v2, "settings_gp_guide"

    const-string v3, "Throw (Grav) / Snap (Forge)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "Y / Triangle"

    const-string v5, "Locks held Forge entity frozen in space."

    const-string v1, "ext_gpg_g_frz"

    const-string v2, "settings_gp_guide"

    const-string v3, "Freeze in Mid-Air (Forge)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "RB"

    const-string v5, "Releases held Gravity Gun entity gently without throwing."

    const-string v1, "ext_gpg_g_drop"

    const-string v2, "settings_gp_guide"

    const-string v3, "Drop Held Entity (Grav)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "LB (Hold Obj)"

    const-string v5, "Deletes held Forge Gun entity (free LB opens Weapon Wheel)."

    const-string v1, "ext_gpg_g_del"

    const-string v2, "settings_gp_guide"

    const-string v3, "Delete Held Entity (Forge)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "D-Pad Up / Down"

    const-string v5, "Adjusts hold distance smoothly."

    const-string v1, "ext_gpg_g_dist"

    const-string v2, "settings_gp_guide"

    const-string v3, "Push Further / Pull Closer"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    const-string v4, "Right Stick"

    const-string v5, "Rotates pitch and yaw while positioning with Forge Gun."

    const-string v1, "ext_gpg_g_rot"

    const-string v2, "settings_gp_guide"

    const-string v3, "Rotate Held Entity (Forge)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addInfoRow(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Le/d;

    move/from16 v13, v32

    :goto_c
    const/16 v1, 0x8

    if-ge v13, v1, :cond_27

    nop

    add-int/lit8 v10, v13, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_gp_s_hdr_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TRIGGER SLOT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v9, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_gp_s_in_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Input"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Gamepad input combo that triggers Slot "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " during gameplay."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gamepad slot "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " input combo trigger"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->SLOT_COMBO_LABELS:[Ljava/lang/String;

    invoke-static {v0, v13}, Lcom/d4trainer/plus/GamepadManager;->getSlotInputIndex(Lc/v;I)I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$79;

    invoke-direct {v8, v0, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar$79;-><init>(Lc/v;I)V

    const-string v2, "settings_gp_triggers"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_gp_s_fn_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Slot "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Function"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Trainer function executed when Slot "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " input is pressed."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gamepad slot "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " function action trigger"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/d4trainer/plus/GamepadManager;->TRIGGER_FN_LABELS:[Ljava/lang/String;

    invoke-static {v0, v13}, Lcom/d4trainer/plus/GamepadManager;->getSlotFnIndex(Lc/v;I)I

    move-result v7

    new-instance v8, Lcom/d4trainer/plus/D4TMenuRegistrar$80;

    invoke-direct {v8, v0, v13}, Lcom/d4trainer/plus/D4TMenuRegistrar$80;-><init>(Lc/v;I)V

    const-string v2, "settings_gp_triggers"

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addOption(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILe/c;)Le/d;

    move v13, v10

    goto/16 :goto_c

    :cond_27
    const-string v1, "ext_gp_tools_hdr"

    const-string v2, "TOOLS"

    invoke-static {v0, v1, v9, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addSectionHeader(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$81;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$81;-><init>(Lc/v;)V

    const-string v1, "ext_gp_reset"

    const-string v2, "settings_gp_triggers"

    const-string v3, "Reset Gamepad Trigger Defaults"

    const-string v4, "Restores default menu combo and all 8 function trigger slots."

    const-string v5, "reset gamepad triggers defaults"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    new-instance v6, Lcom/d4trainer/plus/D4TMenuRegistrar$82;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$82;-><init>(Lc/v;)V

    const-string v1, "ext_main_exit_game"

    const-string v2, "main"

    const-string v3, "Exit Game"

    const-string v4, "Close game & trainer cleanly (no crash log)"

    const-string v5, "exit quit close shutdown keluar tutup game"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderMenusStandardOrder(Le/i;)V

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->refreshAboutDataRow(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, v0, Lc/v;->e:Le/i;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->localizeAllMenus(Le/i;)V

    invoke-static {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncLiveUiTexts(Lc/v;)V

    :cond_28
    return-void
.end method

.method private static removeItemById(Le/i;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/l;

    if-eqz v1, :cond_1

    iget-object v2, v1, Le/l;->d:Ljava/util/ArrayList;

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-eqz v2, :cond_3

    iget-object v2, v2, Le/d;->a:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    :cond_3
    goto :goto_1

    :cond_4
    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    iput-object p1, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private static reorderMenusStandardOrder(Le/i;)V
    .locals 83

    move-object/from16 v0, p0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v10, "main_settings"

    const-string v11, "ext_main_exit_game"

    const-string v1, "main_player"

    const-string v2, "main_vehicle"

    const-string v3, "main_teleport"

    const-string v4, "main_weapon"

    const-string v5, "main_weather"

    const-string v6, "main_time"

    const-string v7, "main_spooner"

    const-string v8, "main_misc"

    const-string v9, "ext_main_world"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "main"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v1, "player_model"

    invoke-static {}, Lcom/d4trainer/plus/PedCatalog;->getCategoryLinkOrder()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v81, "ext_pl_anim_fdead"

    const-string v82, "ext_pl_anim_insp"

    const-string v3, "ext_anim_addons_link"

    const-string v4, "pl_anim_stop"

    const-string v5, "ext_pl_anim_mode"

    const-string v6, "ext_pl_anim_hdr_dance"

    const-string v7, "pl_anim_party"

    const-string v8, "ext_pl_anim_club1"

    const-string v9, "ext_pl_anim_club2"

    const-string v10, "ext_pl_anim_silly"

    const-string v11, "ext_pl_anim_dj"

    const-string v12, "ext_pl_anim_airg"

    const-string v13, "ext_pl_anim_airs"

    const-string v14, "pl_anim_guitar"

    const-string v15, "ext_pl_anim_cheer"

    const-string v16, "ext_pl_anim_clapw"

    const-string v17, "ext_pl_anim_hdr_emote"

    const-string v18, "ext_pl_anim_salute"

    const-string v19, "ext_pl_anim_wave"

    const-string v20, "ext_pl_anim_thumb"

    const-string v21, "ext_pl_anim_peace"

    const-string v22, "ext_pl_anim_palm"

    const-string v23, "ext_pl_anim_sclap"

    const-string v24, "ext_pl_anim_jazz"

    const-string v25, "ext_pl_anim_noway"

    const-string v26, "ext_pl_anim_knuck"

    const-string v27, "ext_pl_anim_bird"

    const-string v28, "ext_pl_anim_chick"

    const-string v29, "ext_pl_anim_kiss"

    const-string v30, "ext_pl_anim_bro"

    const-string v31, "ext_pl_anim_freak"

    const-string v32, "ext_pl_anim_hdr_fit"

    const-string v33, "pl_anim_pushups"

    const-string v34, "pl_anim_situps"

    const-string v35, "pl_anim_yoga"

    const-string v36, "ext_pl_anim_flex"

    const-string v37, "ext_pl_anim_jog"

    const-string v38, "ext_pl_anim_stretch"

    const-string v39, "ext_pl_anim_box"

    const-string v40, "ext_pl_anim_karate"

    const-string v41, "ext_pl_anim_hdr_chill"

    const-string v42, "pl_anim_smoke"

    const-string v43, "ext_pl_anim_weed"

    const-string v44, "ext_sc_coff"

    const-string v45, "ext_pl_anim_beer"

    const-string v46, "ext_pl_anim_phone"

    const-string v47, "ext_pl_anim_film"

    const-string v48, "ext_sc_sun"

    const-string v49, "ext_pl_anim_sunb"

    const-string v50, "ext_pl_anim_sitg"

    const-string v51, "ext_pl_anim_sitr"

    const-string v52, "ext_pl_anim_lean"

    const-string v53, "ext_pl_anim_arms"

    const-string v54, "ext_pl_anim_hang"

    const-string v55, "ext_pl_anim_pose"

    const-string v56, "ext_pl_anim_fish"

    const-string v57, "ext_pl_anim_slump"

    const-string v58, "ext_pl_anim_drunk"

    const-string v59, "ext_pl_anim_hdr_work"

    const-string v60, "pl_anim_guard"

    const-string v61, "ext_pl_anim_cop"

    const-string v62, "ext_pl_anim_torch"

    const-string v63, "pl_anim_binoc"

    const-string v64, "ext_sc_papa"

    const-string v65, "ext_pl_anim_map"

    const-string v66, "ext_pl_anim_clipb"

    const-string v67, "ext_sc_weld"

    const-string v68, "ext_pl_anim_hamm"

    const-string v69, "ext_pl_anim_drill"

    const-string v70, "ext_pl_anim_leaf"

    const-string v71, "ext_pl_anim_broom"

    const-string v72, "ext_pl_anim_wash"

    const-string v73, "ext_pl_anim_mech"

    const-string v74, "ext_pl_anim_mkneel"

    const-string v75, "ext_pl_anim_cpr"

    const-string v76, "ext_pl_anim_hdr_act"

    const-string v77, "ext_pl_anim_hup"

    const-string v78, "ext_pl_anim_kneel"

    const-string v79, "ext_pl_anim_cower"

    const-string v80, "ext_pl_anim_think"

    filled-new-array/range {v3 .. v82}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "player_anims"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v50, "ext_pl_suicide"

    const-string v51, "pl_inject_money"

    const-string v3, "pl_model"

    const-string v4, "pl_wardrobe"

    const-string v5, "pl_anims"

    const-string v6, "ext_pl_mood"

    const-string v7, "ext_pl_walk"

    const-string v8, "ext_pl_speech_link"

    const-string v9, "ext_pl_ptfx_link"

    const-string v10, "pl_bodyguard"

    const-string v11, "ext_pl_proofs_link"

    const-string v12, "pl_replenish"

    const-string v13, "ext_pl_armor"

    const-string v14, "pl_refill_cover"

    const-string v15, "ext_pl_regen_t"

    const-string v16, "pl_god"

    const-string v17, "pl_invis"

    const-string v18, "pl_noragdoll"

    const-string v19, "pl_seatbelt"

    const-string v20, "pl_special"

    const-string v21, "pl_autoclean"

    const-string v22, "pl_superrun"

    const-string v23, "pl_superjump"

    const-string v24, "ext_pl_swim"

    const-string v25, "pl_underwater"

    const-string v26, "ext_pl_scuba_t"

    const-string v27, "pl_forcefield"

    const-string v28, "pl_ignored"

    const-string v29, "ext_pl_ignore_ped"

    const-string v30, "pl_wanted"

    const-string v31, "pl_freeze_wanted"

    const-string v32, "pl_never_wanted"

    const-string v33, "pl_burn"

    const-string v34, "ext_pl_ghost"

    const-string v35, "ext_pl_sman_t"

    const-string v36, "ext_noclip_t"

    const-string v37, "ext_freecam_t"

    const-string v38, "pl_movespeed"

    const-string v39, "pl_sweat"

    const-string v40, "ext_pl_wet"

    const-string v41, "pl_noise"

    const-string v42, "pl_collision"

    const-string v43, "ext_pl_tiny_t"

    const-string v44, "ext_pl_freeze_t"

    const-string v45, "ext_pl_chute"

    const-string v46, "ext_pl_nv"

    const-string v47, "ext_pl_tv"

    const-string v48, "ext_pl_tc"

    const-string v49, "ext_pl_rag"

    filled-new-array/range {v3 .. v51}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "player_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v55, "veh_fire"

    const-string v56, "veh_delete"

    const-string v3, "veh_tp_closest"

    const-string v4, "veh_spawner"

    const-string v5, "veh_customs"

    const-string v6, "ext_link_veh_nitrous"

    const-string v7, "veh_weapons"

    const-string v8, "veh_multipliers"

    const-string v9, "veh_speedos"

    const-string v10, "veh_neons"

    const-string v11, "ext_link_veh_doors"

    const-string v12, "veh_pv"

    const-string v13, "veh_autodrive"

    const-string v14, "veh_slam"

    const-string v15, "veh_opacity"

    const-string v16, "veh_damage"

    const-string v17, "veh_god"

    const-string v18, "veh_invis"

    const-string v19, "veh_fix_wash"

    const-string v20, "veh_autorepair"

    const-string v21, "veh_autoflip"

    const-string v22, "ext_veh_flip_act"

    const-string v23, "veh_keep_engine"

    const-string v24, "veh_kill_engine"

    const-string v25, "veh_rainbow"

    const-string v26, "ext_veh_rb_neon"

    const-string v27, "veh_slidy"

    const-string v28, "ext_veh_drift"

    const-string v29, "veh_cruise"

    const-string v30, "veh_tow"

    const-string v31, "ext_veh_stop"

    const-string v32, "veh_supercar"

    const-string v33, "ext_veh_fly_t"

    const-string v34, "veh_glue"

    const-string v35, "veh_jump"

    const-string v36, "veh_hydraulics"

    const-string v37, "veh_water"

    const-string v38, "veh_mass"

    const-string v39, "ext_veh_strong"

    const-string v40, "ext_veh_torque"

    const-string v41, "ext_veh_topspeed"

    const-string v42, "veh_childlocks"

    const-string v43, "veh_doorlocks"

    const-string v44, "ext_veh_seat"

    const-string v45, "ext_veh_clone_act"

    const-string v46, "ext_veh_saveable"

    const-string v47, "ext_veh_intlight"

    const-string v48, "ext_veh_siren_t"

    const-string v49, "ext_veh_sig"

    const-string v50, "ext_veh_alarm"

    const-string v51, "ext_veh_burst_t"

    const-string v52, "ext_veh_fix_t"

    const-string v53, "veh_nograv"

    const-string v54, "veh_freeze"

    filled-new-array/range {v3 .. v56}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "vehicle_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v11, "veh_horn_boost"

    const-string v12, "ext_veh_inf_rkt"

    const-string v3, "ext_nos_toggle"

    const-string v4, "ext_nos_level"

    const-string v5, "ext_nos_color"

    const-string v6, "ext_nos_ctrl"

    const-string v7, "ext_nos_gp_btn"

    const-string v8, "ext_nos_pos"

    const-string v9, "ext_nos_hdr_extra"

    const-string v10, "ext_veh_nitro"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "veh_nitrous"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v14, "ext_link_saved_pos"

    const-string v15, "tp_custom"

    const-string v3, "tp_forward"

    const-string v4, "tp_waypoint"

    const-string v5, "tp_objective"

    const-string v6, "ext_tp_up50"

    const-string v7, "ext_tp_gnd"

    const-string v8, "ext_tp_wphere"

    const-string v9, "tp_landmarks"

    const-string v10, "ext_link_safe"

    const-string v11, "ext_link_shops"

    const-string v12, "ext_link_xlm"

    const-string v13, "ext_link_ipls"

    filled-new-array/range {v3 .. v15}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "teleport_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v34, "ext_wpn_soul"

    const-string v35, "ext_wpn_invis"

    const-string v3, "ext_wpn_selector_link"

    const-string v4, "ext_wpn_addons_direct"

    const-string v5, "wpn_give_all"

    const-string v6, "wpn_max_ammo"

    const-string v7, "ext_wpn_rem"

    const-string v8, "ext_wpn_att"

    const-string v9, "ext_wpn_tint"

    const-string v10, "wpn_inf_chutes"

    const-string v11, "wpn_inf_clip"

    const-string v12, "ext_wpn_infres"

    const-string v13, "wpn_exp_melee"

    const-string v14, "wpn_exp_ammo"

    const-string v15, "wpn_fire_ammo"

    const-string v16, "wpn_dmg"

    const-string v17, "ext_wpn_1hit"

    const-string v18, "wpn_bullet_time"

    const-string v19, "wpn_rapid_fire"

    const-string v20, "ext_wpn_tbot"

    const-string v21, "ext_wpn_autokill"

    const-string v22, "wpn_tp_gun"

    const-string v23, "wpn_del_gun"

    const-string v24, "ext_wpn_grav"

    const-string v25, "ext_wpn_forge"

    const-string v26, "ext_wpn_magnet"

    const-string v27, "ext_wpn_force"

    const-string v28, "ext_wpn_kaboom"

    const-string v29, "ext_wpn_bswap"

    const-string v30, "ext_wpn_vshoot"

    const-string v31, "ext_wpn_pshoot"

    const-string v32, "ext_wpn_fxgun"

    const-string v33, "ext_wpn_revive"

    filled-new-array/range {v3 .. v35}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "weapon_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v9, "wth_puddles"

    const-string v10, "wth_gravity"

    const-string v3, "wth_reset"

    const-string v4, "wth_preset"

    const-string v5, "ext_wth_cloud"

    const-string v6, "wth_snow"

    const-string v7, "wth_wind"

    const-string v8, "wth_waves"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "weather_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v12, "ext_t_sunset"

    const-string v13, "ext_t_night"

    const-string v3, "time_clock_sub"

    const-string v4, "ext_t_pause"

    const-string v5, "ext_t_sync"

    const-string v6, "ext_t_hour"

    const-string v7, "ext_t_min"

    const-string v8, "ext_t_scale"

    const-string v9, "ext_t_hdr_pre"

    const-string v10, "ext_t_sunrise"

    const-string v11, "ext_t_noon"

    filled-new-array/range {v3 .. v13}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "time_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v21, "ext_spn_ped_chp"

    const-string v22, "ext_spn_delall"

    const-string v3, "ext_spn_touch"

    const-string v4, "spn_spawn"

    const-string v5, "spn_db"

    const-string v6, "ext_spn_sel"

    const-string v7, "ext_spn_props_link"

    const-string v8, "ext_link_scenes"

    const-string v9, "spn_files"

    const-string v10, "spn_settings"

    const-string v11, "ext_spn_hdr_sp"

    const-string v12, "ext_spn_ramp"

    const-string v13, "ext_spn_tube"

    const-string v14, "ext_spn_cont"

    const-string v15, "ext_spn_barrel"

    const-string v16, "ext_spn_ufo"

    const-string v17, "ext_spn_safe"

    const-string v18, "ext_spn_tree"

    const-string v19, "ext_spn_ped_swat"

    const-string v20, "ext_spn_ped_ali"

    filled-new-array/range {v3 .. v22}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "spooner_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v19, "ext_m_fwant"

    const-string v20, "ext_m_reset"

    const-string v3, "misc_topdown"

    const-string v4, "misc_blackout"

    const-string v5, "misc_restricted"

    const-string v6, "misc_no_peds"

    const-string v7, "misc_no_traffic"

    const-string v8, "misc_clear_area"

    const-string v9, "ext_m_radio"

    const-string v10, "ext_m_skip"

    const-string v11, "misc_hud"

    const-string v12, "ext_m_radar"

    const-string v13, "ext_m_fullhud"

    const-string v14, "ext_m_bigmap"

    const-string v15, "ext_m_cammode"

    const-string v16, "ext_m_cinem"

    const-string v17, "ext_m_noshake"

    const-string v18, "ext_m_cut_link"

    filled-new-array/range {v3 .. v20}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "misc_ops"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const-string v24, "set_reset_all"

    const-string v25, "set_about"

    const-string v3, "set_themes"

    const-string v4, "set_colours"

    const-string v5, "set_bg_opacity"

    const-string v6, "set_ui_scale"

    const-string v7, "ext_set_size_link"

    const-string v8, "set_button"

    const-string v9, "set_pos"

    const-string v10, "set_toggle"

    const-string v11, "set_nav"

    const-string v12, "ext_set_lang"

    const-string v13, "set_haptics"

    const-string v14, "set_io"

    const-string v15, "ext_set_gp_hdr"

    const-string v16, "ext_gp_enable"

    const-string v17, "ext_gp_open_combo"

    const-string v18, "ext_gp_slots_link"

    const-string v19, "ext_gp_block"

    const-string v20, "ext_gp_stick"

    const-string v21, "ext_gp_analog"

    const-string v22, "ext_gp_guide_link"

    const-string v23, "set_reset_theme"

    filled-new-array/range {v3 .. v25}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "settings"

    invoke-static {v0, v2, v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-object v1, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void
.end method

.method private static reorderSubmenu(Le/i;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 10

    invoke-virtual {p0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object p0

    if-eqz p0, :cond_7

    iget-object p1, p0, Le/l;->d:Ljava/util/ArrayList;

    if-eqz p1, :cond_7

    iget-object p1, p0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    goto :goto_5

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    iget-object v1, p0, Le/l;->d:Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Z

    array-length v3, p2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, p2, v5

    move v7, v4

    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    aget-boolean v8, v2, v7

    if-eqz v8, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le/d;

    if-eqz v8, :cond_2

    iget-object v9, v8, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    aput-boolean v0, v2, v7

    goto :goto_3

    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    nop

    :goto_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v4, p2, :cond_6

    aget-boolean p2, v2, v4

    if-nez p2, :cond_5

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Le/d;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_6
    iget-object p1, p0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method private static resetWardrobe()V
    .locals 5

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->cancelRefresh()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x13

    if-ge v1, v2, :cond_0

    sget-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->requested:[I

    sget v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->selectionSerial:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    sput v3, Lcom/d4trainer/plus/D4TMenuRegistrar;->selectionSerial:I

    aput v3, v2, v1

    invoke-static {v1, v0, v4}, Lcom/d4trainer/plus/D4TMenuRegistrar;->updateWardrobeSlotState(III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static runWithFeedback(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->toastOnlineBlocked(Lc/v;)V

    return-void

    :cond_0
    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$83;

    invoke-direct {v0, p0, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar$83;-><init>(Lc/v;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {p1, p0, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method public static scheduleWardrobeSync(Lc/v;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    if-nez v0, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sMainHandler:Landroid/os/Handler;

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->cancelRefresh()V

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda1;-><init>(Lc/v;)V

    sput-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    sget-object p0, Lcom/d4trainer/plus/D4TMenuRegistrar;->pendingRefresh:Ljava/lang/Runnable;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method private static stripNonFunctionalItems(Le/i;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, v2, Le/d;->a:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, v2, Le/d;->a:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v3, ""

    :goto_1
    iget-object v2, v2, Le/d;->g:Le/j;

    sget-object v4, Le/j;->c:Le/j;

    if-eq v2, v4, :cond_3

    const-string v2, "main_players"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "misc_rect_mouse"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "set_show_unavail"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "set_experimental"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "pl_ward_rand"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "pl_ward_def"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_pause"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_sync"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_hour"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_minute"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_scale"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "time_preset"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "veh_fly"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "misc_freecam"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "spn_mode"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "veh_inf_boost"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "veh_speedo_mode"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "wpn_remove_all"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "misc_hud_hide"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    goto/16 :goto_0

    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_6
    iget-object v1, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/l;

    if-eqz v2, :cond_7

    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-nez v3, :cond_8

    goto :goto_3

    :cond_8
    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_9

    iget-object v3, v3, Le/d;->a:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    :cond_a
    goto :goto_4

    :cond_b
    goto :goto_3

    :cond_c
    const/4 v0, 0x0

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void
.end method

.method private static syncLiveUiTexts(Lc/v;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v1, "ext_set_lang"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/d;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    iput v1, v0, Le/d;->t:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    :try_start_1
    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->c:Landroid/widget/EditText;

    const-string v1, "Search features..."

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_3
    :goto_1
    nop

    :try_start_2
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->o:Lc/o;

    const-string v1, "No options available"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lc/o;->H:Ljava/lang/String;

    iget-object p0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->invalidate()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :cond_4
    :goto_2
    nop

    return-void
.end method

.method private static syncSizeSliders(Lc/v;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWidthSliderItem:Le/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWidthSliderItem:Le/d;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->getEffectiveWidthPct(Lc/v;)I

    move-result v2

    int-to-double v2, v2

    invoke-virtual {v0, v2, v3, v1}, Le/d;->e(DZ)V

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sLengthSliderItem:Le/d;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sLengthSliderItem:Le/d;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->getEffectiveLengthPct(Lc/v;)I

    move-result p0

    int-to-double v2, p0

    invoke-virtual {v0, v2, v3, v1}, Le/d;->e(DZ)V

    :cond_2
    return-void
.end method

.method public static syncSpawnSettingsToNative(Lc/v;)V
    .locals 5

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isSpawnAtPlayerPos(Lc/v;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_sp_at_player:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->collectSpawnFlags(Lc/v;)I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ext_sp_flags_sync:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ext_sp_persist_sync:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpoonerSettingsToNative(Lc/v;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->triggerVehicleCatalogLiveFilter(Lc/v;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static syncSpoonerSettingsToNative(Lc/v;)V
    .locals 6

    if-eqz p0, :cond_7

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    nop

    nop

    nop

    nop

    iget-object v0, p0, Lc/v;->e:Le/i;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->e:Le/i;

    iget-object v0, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v3, "spn_set_dyn"

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/d;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Le/d;->r:Z

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    iget-object v3, p0, Lc/v;->e:Le/i;

    iget-object v3, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v4, "spn_set_freeze"

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_2

    iget-boolean v3, v3, Le/d;->r:Z

    goto :goto_1

    :cond_2
    move v3, v1

    :goto_1
    iget-object v4, p0, Lc/v;->e:Le/i;

    iget-object v4, v4, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v5, "spn_set_invinc"

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le/d;

    if-eqz v4, :cond_3

    iget-boolean v4, v4, Le/d;->r:Z

    goto :goto_2

    :cond_3
    move v4, v2

    :goto_2
    iget-object p0, p0, Lc/v;->e:Le/i;

    iget-object p0, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v5, "spn_set_still"

    invoke-virtual {p0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/d;

    if-eqz p0, :cond_4

    iget-boolean v1, p0, Le/d;->r:Z

    :cond_4
    move p0, v1

    move v1, v3

    goto :goto_3

    :cond_5
    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v3, "spooner_dynamic"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v3, p0, Lc/v;->c:Lf/a;

    iget-object v3, v3, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v4, "spooner_freeze_on_move"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iget-object v4, p0, Lc/v;->c:Lf/a;

    iget-object v4, v4, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v5, "spooner_invincible"

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iget-object p0, p0, Lc/v;->c:Lf/a;

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v5, "spooner_still_peds"

    invoke-interface {p0, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    move p0, v1

    move v1, v3

    goto :goto_3

    :cond_6
    move p0, v1

    move v0, v2

    move v4, v0

    :goto_3
    nop

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ext_spn_settings:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v2, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_7
    :goto_4
    return-void
.end method

.method private static syncTopDown(Lc/v;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->topDown:Le/d;

    iget-boolean v0, v0, Le/d;->r:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->cameraEpoch:I

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/d4trainer/plus/D4TMenuRegistrar$$ExternalSyntheticLambda0;-><init>(ILc/v;)V

    const-class p0, Lcom/d4trainer/plus/D4TMenuRegistrar;

    const-string v0, "ext_topdown_state"

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static syncWardrobeSelectors(Lc/v;Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    :goto_0
    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncWardrobeSelectors(Lc/v;ZI)V

    return-void
.end method

.method private static syncWardrobeSelectors(Lc/v;ZI)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->isOnlineBlocked(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TMenuRegistrar;->toastOnlineBlocked(Lc/v;)V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->cancelRefresh()V

    sget v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->wardrobeGeneration:I

    sget v6, Lcom/d4trainer/plus/D4TMenuRegistrar;->selectionSerial:I

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    new-instance v1, Lcom/d4trainer/plus/D4TMenuRegistrar$94;

    move-object v4, p0

    move v3, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/d4trainer/plus/D4TMenuRegistrar$94;-><init>(IZLc/v;II)V

    const-string p0, "ext_wardrobe_info"

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method private static timePresetAction(Lc/v;IILe/d;Le/d;Le/d;Ljava/lang/String;)Le/a;
    .locals 8

    new-instance v0, Lcom/d4trainer/plus/D4TMenuRegistrar$85;

    move-object v6, p0

    move v3, p1

    move v5, p2

    move-object v1, p3

    move-object v2, p4

    move-object v4, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/d4trainer/plus/D4TMenuRegistrar$85;-><init>(Le/d;Le/d;ILe/d;ILc/v;Ljava/lang/String;)V

    return-object v0
.end method

.method private static toastOnlineBlocked(Lc/v;)V
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "Disabled in Online / GWSC session (single-player offline only)"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static triggerVehicleCatalogLiveFilter(Lc/v;)V
    .locals 4

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->isLiveFiltered()Z

    move-result v0

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sVehFilterRunning:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->collectActiveCodesCsv()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sVehFilterRunning:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_veh_filter_models:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/d4trainer/plus/D4TMenuRegistrar$1;

    invoke-direct {v2, p0}, Lcom/d4trainer/plus/D4TMenuRegistrar$1;-><init>(Lc/v;)V

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static updateGuideNitroBtnLabel(Lc/v;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->getNitroGpButtonLabel()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Le/d;

    const-string v2, "w"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sget-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideNitroRow:Le/d;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static updateGuideOpenComboLabel(Lc/v;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideOpenRow:Le/d;

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    sget-object v0, Lcom/d4trainer/plus/GamepadManager;->OPEN_COMBO_LABELS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/d4trainer/plus/GamepadManager;->getOpenComboIndex(Lc/v;)I

    move-result v1

    aget-object v0, v0, v1

    const-class v1, Le/d;

    const-string v2, "w"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sget-object v2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sGuideOpenRow:Le/d;

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {p0}, Lc/o;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static updateWardrobeSlotState(III)V
    .locals 2

    if-ltz p0, :cond_5

    const/16 v0, 0x13

    if-lt p0, v0, :cond_0

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLists:[Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;

    aget-object v0, v0, p0

    sget-object v1, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardItems:[Le/d;

    aget-object v1, v1, p0

    if-eqz v0, :cond_4

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p2}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->setCount(I)V

    invoke-virtual {v0}, Lcom/d4trainer/plus/D4TMenuRegistrar$WardrobeIndexList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-gez p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    if-le p1, p2, :cond_3

    move p1, p2

    :cond_3
    :goto_0
    iput p1, v1, Le/d;->t:I

    sget-object p2, Lcom/d4trainer/plus/D4TMenuRegistrar;->sWardLastIdx:[I

    aput p1, p2, p0

    return-void

    :cond_4
    :goto_1
    return-void

    :cond_5
    :goto_2
    return-void
.end method
