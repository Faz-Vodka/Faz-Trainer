.class public final Lcom/d4trainer/bodyguard/BodyguardCatalog;
.super Ljava/lang/Object;
.source "BodyguardCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;,
        Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;
    }
.end annotation


# static fields
.field public static final ATTACHMENT_LABELS:[Ljava/lang/String;

.field public static final ATTITUDES:[Ljava/lang/String;

.field public static final BLIP_COLORS:[Ljava/lang/String;

.field public static final COMBAT_ABILITIES:[Ljava/lang/String;

.field public static final COMBAT_MOVEMENTS:[Ljava/lang/String;

.field public static final COMBAT_RANGES:[Ljava/lang/String;

.field public static final DEFAULT_MODEL:Ljava/lang/String; = "s_m_m_security_01"

.field public static final DEFAULT_WEAPON:Ljava/lang/String; = "weapon_carbinerifle"

.field public static final FOLLOW_SPEEDS:[Ljava/lang/String;

.field public static final FORMATIONS:[Ljava/lang/String;

.field public static final ORDER_MODES:[Ljava/lang/String;

.field private static final PRESETS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;",
            ">;"
        }
    .end annotation
.end field

.field public static final SEAT_PREFS:[Ljava/lang/String;

.field public static final VEHICLE_MODES:[Ljava/lang/String;

.field private static final WEAPONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final WEAPON_TINTS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 38
    const/16 v0, 0xc

    new-array v1, v0, [Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v3, "Security Guard"

    const-string v4, "s_m_m_security_01"

    const-string v5, "Security"

    invoke-direct {v2, v3, v4, v5}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v4, "High Security"

    const-string v6, "s_m_m_highsec_01"

    invoke-direct {v2, v4, v6, v5}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v6, "s_m_y_swat_01"

    const-string v7, "Tactical"

    const-string v8, "SWAT Tactical"

    invoke-direct {v2, v8, v6, v7}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x2

    aput-object v2, v1, v6

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v7, "Army Marine"

    const-string v8, "s_m_y_marine_03"

    const-string v9, "Military"

    invoke-direct {v2, v7, v8, v9}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x3

    aput-object v2, v1, v7

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v8, "Merryweather"

    const-string v10, "s_m_y_blackops_01"

    invoke-direct {v2, v8, v10, v9}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x4

    aput-object v2, v1, v8

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v9, "Armored Guard"

    const-string v10, "s_m_m_armoured_01"

    invoke-direct {v2, v9, v10, v5}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x5

    aput-object v2, v1, v5

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v9, "s_m_y_cop_01"

    const-string v10, "Law"

    const-string v11, "Police Officer"

    invoke-direct {v2, v11, v9, v10}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x6

    aput-object v2, v1, v9

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v10, "FIB Agent"

    const-string v11, "s_m_m_fibsec_01"

    const-string v12, "Agency"

    invoke-direct {v2, v10, v11, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x7

    aput-object v2, v1, v10

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v11, "IAA Suit"

    const-string v13, "ig_fbisuit_01"

    invoke-direct {v2, v11, v13, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0x8

    aput-object v2, v1, v11

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v12, "Grove Street"

    const-string v13, "g_m_y_famfor_01"

    const-string v14, "Gang"

    invoke-direct {v2, v12, v13, v14}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x9

    aput-object v2, v1, v12

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v13, "Ballas Gang"

    const-string v15, "g_m_y_ballaorig_01"

    invoke-direct {v2, v13, v15, v14}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v13, 0xa

    aput-object v2, v1, v13

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    const-string v15, "Vagos Gang"

    move/from16 v16, v0

    const-string v0, "g_m_y_mexgoon_01"

    invoke-direct {v2, v15, v0, v14}, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xb

    aput-object v2, v1, v0

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    .line 53
    const/16 v1, 0x14

    new-array v1, v1, [Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Unarmed"

    const-string v15, "unarmed"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v3

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Pistol"

    const-string v15, "weapon_pistol"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v4

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Combat Pistol"

    const-string v15, "weapon_combatpistol"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "AP Pistol"

    const-string v15, "weapon_appistol"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v7

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Pistol .50"

    const-string v15, "weapon_pistol50"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v8

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Micro SMG"

    const-string v15, "weapon_microsmg"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "SMG"

    const-string v15, "weapon_smg"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v9

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Assault SMG"

    const-string v15, "weapon_assaultsmg"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v10

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Pump Shotgun"

    const-string v15, "weapon_pumpshotgun"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v11

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v14, "Assault Shotgun"

    const-string v15, "weapon_assaultshotgun"

    invoke-direct {v2, v14, v15}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v12

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v12, "Assault Rifle"

    const-string v14, "weapon_assaultrifle"

    invoke-direct {v2, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v13

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v12, "Carbine Rifle"

    const-string v13, "weapon_carbinerifle"

    invoke-direct {v2, v12, v13}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Advanced Rifle"

    const-string v12, "weapon_advancedrifle"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v0, v1, v16

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Special Carbine"

    const-string v12, "weapon_specialcarbine"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Combat MG"

    const-string v12, "weapon_combatmg"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Heavy Sniper"

    const-string v12, "weapon_heavysniper"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Minigun"

    const-string v12, "weapon_minigun"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "RPG"

    const-string v12, "weapon_rpg"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x11

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Stun Gun"

    const-string v12, "weapon_stungun"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x12

    aput-object v0, v1, v2

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    const-string v2, "Baseball Bat"

    const-string v12, "weapon_bat"

    invoke-direct {v0, v2, v12}, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x13

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    .line 76
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "Suppressor"

    aput-object v1, v0, v3

    const-string v1, "Ext. Clip"

    aput-object v1, v0, v4

    const-string v1, "Flashlight"

    aput-object v1, v0, v6

    const-string v1, "Scope"

    aput-object v1, v0, v7

    const-string v1, "Grip"

    aput-object v1, v0, v8

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ATTACHMENT_LABELS:[Ljava/lang/String;

    .line 80
    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "Normal"

    aput-object v1, v0, v3

    const-string v1, "Green"

    aput-object v1, v0, v4

    const-string v2, "Gold"

    aput-object v2, v0, v6

    const-string v2, "Pink"

    aput-object v2, v0, v7

    const-string v2, "Army"

    aput-object v2, v0, v8

    const-string v2, "LSPD"

    aput-object v2, v0, v5

    const-string v2, "Orange"

    aput-object v2, v0, v9

    const-string v12, "Platinum"

    aput-object v12, v0, v10

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPON_TINTS:[Ljava/lang/String;

    .line 84
    new-array v0, v7, [Ljava/lang/String;

    const-string v12, "Poor"

    aput-object v12, v0, v3

    const-string v12, "Average"

    aput-object v12, v0, v4

    const-string v12, "Professional"

    aput-object v12, v0, v6

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_ABILITIES:[Ljava/lang/String;

    .line 88
    new-array v0, v7, [Ljava/lang/String;

    const-string v12, "Near"

    aput-object v12, v0, v3

    const-string v12, "Medium"

    aput-object v12, v0, v4

    const-string v12, "Far"

    aput-object v12, v0, v6

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_RANGES:[Ljava/lang/String;

    .line 92
    new-array v0, v8, [Ljava/lang/String;

    const-string v12, "Stationary"

    aput-object v12, v0, v3

    const-string v12, "Defensive"

    aput-object v12, v0, v4

    const-string v12, "Offensive"

    aput-object v12, v0, v6

    const-string v12, "Aggressive"

    aput-object v12, v0, v7

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_MOVEMENTS:[Ljava/lang/String;

    .line 96
    new-array v0, v7, [Ljava/lang/String;

    const-string v12, "Neutral"

    aput-object v12, v0, v3

    const-string v12, "Respect"

    aput-object v12, v0, v4

    const-string v12, "Hostile"

    aput-object v12, v0, v6

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ATTITUDES:[Ljava/lang/String;

    .line 100
    new-array v0, v5, [Ljava/lang/String;

    const-string v12, "Default"

    aput-object v12, v0, v3

    const-string v12, "Circle"

    aput-object v12, v0, v4

    const-string v12, "Line Behind"

    aput-object v12, v0, v6

    const-string v12, "Front"

    aput-object v12, v0, v7

    const-string v12, "Side-by-Side"

    aput-object v12, v0, v8

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FORMATIONS:[Ljava/lang/String;

    .line 104
    new-array v0, v7, [Ljava/lang/String;

    const-string v12, "Walk"

    aput-object v12, v0, v3

    const-string v12, "Run"

    aput-object v12, v0, v4

    const-string v12, "Sprint"

    aput-object v12, v0, v6

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FOLLOW_SPEEDS:[Ljava/lang/String;

    .line 108
    new-array v0, v7, [Ljava/lang/String;

    const-string v12, "Enter Player Veh"

    aput-object v12, v0, v3

    const-string v12, "Own Escort SUV"

    aput-object v12, v0, v4

    const-string v12, "Stay On Foot"

    aput-object v12, v0, v6

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->VEHICLE_MODES:[Ljava/lang/String;

    .line 112
    new-array v0, v5, [Ljava/lang/String;

    const-string v12, "Any Free Seat"

    aput-object v12, v0, v3

    const-string v12, "Front Passenger"

    aput-object v12, v0, v4

    const-string v12, "Rear Left"

    aput-object v12, v0, v6

    const-string v12, "Rear Right"

    aput-object v12, v0, v7

    const-string v12, "Instant Warp"

    aput-object v12, v0, v8

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->SEAT_PREFS:[Ljava/lang/String;

    .line 116
    new-array v0, v11, [Ljava/lang/String;

    const-string v11, "Blue"

    aput-object v11, v0, v3

    aput-object v1, v0, v4

    const-string v1, "Cyan"

    aput-object v1, v0, v6

    const-string v1, "Yellow"

    aput-object v1, v0, v7

    aput-object v2, v0, v8

    const-string v1, "Red"

    aput-object v1, v0, v5

    const-string v1, "Purple"

    aput-object v1, v0, v9

    const-string v1, "White"

    aput-object v1, v0, v10

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->BLIP_COLORS:[Ljava/lang/String;

    .line 120
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "FOLLOW"

    aput-object v1, v0, v3

    const-string v1, "HOLD"

    aput-object v1, v0, v4

    const-string v1, "CEASE FIRE"

    aput-object v1, v0, v6

    const-string v1, "ATTACK"

    aput-object v1, v0, v7

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ORDER_MODES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    return-void
.end method

.method public static findLabelForModel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 191
    if-nez p0, :cond_0

    .line 192
    const-string p0, "Unknown"

    return-object p0

    .line 194
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 195
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 196
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    .line 197
    iget-object v2, v1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 198
    iget-object p0, v1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->label:Ljava/lang/String;

    return-object p0

    .line 195
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 201
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Custom"

    :cond_3
    return-object p0
.end method

.method public static findPresetIndex(Ljava/lang/String;)I
    .locals 3

    .line 170
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 171
    return v0

    .line 173
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 174
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 175
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 176
    return v1

    .line 174
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 179
    :cond_2
    return v0
.end method

.method public static findWeaponIndex(Ljava/lang/String;)I
    .locals 3

    .line 144
    const/16 v0, 0xb

    if-nez p0, :cond_0

    .line 145
    return v0

    .line 147
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 148
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 149
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->weaponId:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 150
    return v1

    .line 148
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 153
    :cond_2
    return v0
.end method

.method public static findWeaponLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 157
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 161
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 162
    sget-object v1, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->weaponId:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 163
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->label:Ljava/lang/String;

    return-object p0

    .line 161
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 166
    :cond_2
    return-object p0

    .line 158
    :cond_3
    :goto_1
    const-string p0, "Unarmed"

    return-object p0
.end method

.method public static getPresetLabels()[Ljava/lang/String;
    .locals 3

    .line 183
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 184
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 185
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->label:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 184
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 187
    :cond_0
    return-object v0
.end method

.method public static getPresets()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;",
            ">;"
        }
    .end annotation

    .line 128
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    return-object v0
.end method

.method public static getWeaponLabels()[Ljava/lang/String;
    .locals 3

    .line 136
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 137
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 138
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;->label:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 137
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 140
    :cond_0
    return-object v0
.end method

.method public static getWeapons()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardCatalog$WeaponItem;",
            ">;"
        }
    .end annotation

    .line 132
    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPONS:Ljava/util/List;

    return-object v0
.end method

.method public static isPresetModel(Ljava/lang/String;)Z
    .locals 3

    .line 205
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 206
    return v0

    .line 208
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 209
    move v1, v0

    :goto_0
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 210
    sget-object v2, Lcom/d4trainer/bodyguard/BodyguardCatalog;->PRESETS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 211
    const/4 p0, 0x1

    return p0

    .line 209
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 214
    :cond_2
    return v0
.end method

.method public static sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 218
    const-string v0, ""

    if-nez p0, :cond_0

    .line 219
    return-object v0

    .line 221
    :cond_0
    const-string v1, "|"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 222
    const-string v1, ";"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 223
    const-string v1, ":"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 224
    const-string v1, ","

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 225
    const-string v1, "="

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 226
    const-string v1, "\n"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 227
    const-string v1, "\r"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 228
    const-string v1, "\t"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 229
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 230
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_1

    .line 231
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 233
    :cond_1
    return-object p0
.end method

.method public static sanitizeTextInput(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 237
    const-string v0, ""

    if-nez p0, :cond_0

    .line 238
    return-object v0

    .line 240
    :cond_0
    const-string v1, "|"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 241
    const-string v1, ";"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 242
    const-string v1, ":"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 243
    const-string v1, ","

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 244
    const-string v1, "="

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 245
    const-string v1, "\n"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 246
    const-string v1, "\r"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 247
    const-string v1, "\t"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 248
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 249
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_1

    .line 250
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 252
    :cond_1
    return-object p0
.end method
