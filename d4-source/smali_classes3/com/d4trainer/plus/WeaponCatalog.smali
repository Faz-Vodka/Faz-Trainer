.class public final Lcom/d4trainer/plus/WeaponCatalog;
.super Ljava/lang/Object;
.source "WeaponCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/WeaponCatalog$CatDef;,
        Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;
    }
.end annotation


# static fields
.field private static final CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

.field public static final CAT_PREFIX:Ljava/lang/String; = "wpn_cat_"

.field private static final EMPTY:[Ljava/lang/String;

.field public static final ITEM_PREFIX:Ljava/lang/String; = "ext_wc_"

.field public static final LINK_PREFIX:Ljava/lang/String; = "ext_wpncat_"

.field public static final SELECTOR_SUBMENU_ID:Ljava/lang/String; = "wpn_selector"

.field private static final TYPE_ACTION:I = 0x3

.field private static final TYPE_SUBMENU:I = 0x1

.field private static volatile sStockCodes161:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sStockCodes173:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 24

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const/16 v1, 0xa

    new-array v1, v1, [Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    new-instance v2, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v19, "Stone Hatchet|WEAPON_STONE_HATCHET"

    const-string v20, "Fists (Unarmed)|WEAPON_UNARMED"

    const-string v3, "Knife|WEAPON_KNIFE"

    const-string v4, "Nightstick|WEAPON_NIGHTSTICK"

    const-string v5, "Hammer|WEAPON_HAMMER"

    const-string v6, "Baseball Bat|WEAPON_BAT"

    const-string v7, "Crowbar|WEAPON_CROWBAR"

    const-string v8, "Golf Club|WEAPON_GOLFCLUB"

    const-string v9, "Broken Bottle|WEAPON_BOTTLE"

    const-string v10, "Antique Cavalry Dagger|WEAPON_DAGGER"

    const-string v11, "Hatchet|WEAPON_HATCHET"

    const-string v12, "Brass Knuckles|WEAPON_KNUCKLE"

    const-string v13, "Machete|WEAPON_MACHETE"

    const-string v14, "Flashlight|WEAPON_FLASHLIGHT"

    const-string v15, "Switchblade|WEAPON_SWITCHBLADE"

    const-string v16, "Pool Cue|WEAPON_POOLCUE"

    const-string v17, "Pipe Wrench|WEAPON_WRENCH"

    const-string v18, "Battle Axe|WEAPON_BATTLEAXE"

    filled-new-array/range {v3 .. v20}, [Ljava/lang/String;

    move-result-object v7

    const-string v3, "Candy Cane|WEAPON_CANDYCANE"

    const-string v4, "The Shocker|WEAPON_STUNROD"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v8

    const-string v3, "melee"

    const-string v4, "Melee Weapons"

    const-string v5, "Knives, bats, axes, knuckles & close-combat weapons."

    const-string v6, "melee knife bat axe crowbar hammer machete"

    invoke-direct/range {v2 .. v8}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v3, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v22, "Navy Revolver|WEAPON_NAVYREVOLVER"

    const-string v23, "Perico Pistol|WEAPON_GADGETPISTOL"

    const-string v4, "Pistol|WEAPON_PISTOL"

    const-string v5, "Pistol Mk II|WEAPON_PISTOL_MK2"

    const-string v6, "Combat Pistol|WEAPON_COMBATPISTOL"

    const-string v7, "AP Pistol|WEAPON_APPISTOL"

    const-string v8, "Stun Gun|WEAPON_STUNGUN"

    const-string v9, "Stun Gun (MP)|WEAPON_STUNGUN_MP"

    const-string v10, "Pistol .50|WEAPON_PISTOL50"

    const-string v11, "SNS Pistol|WEAPON_SNSPISTOL"

    const-string v12, "SNS Pistol Mk II|WEAPON_SNSPISTOL_MK2"

    const-string v13, "Heavy Pistol|WEAPON_HEAVYPISTOL"

    const-string v14, "Vintage Pistol|WEAPON_VINTAGEPISTOL"

    const-string v15, "Flare Gun|WEAPON_FLAREGUN"

    const-string v16, "Marksman Pistol|WEAPON_MARKSMANPISTOL"

    const-string v17, "Heavy Revolver|WEAPON_REVOLVER"

    const-string v18, "Heavy Revolver Mk II|WEAPON_REVOLVER_MK2"

    const-string v19, "Double-Action Revolver|WEAPON_DOUBLEACTION"

    const-string v20, "Up-n-Atomizer|WEAPON_RAYPISTOL"

    const-string v21, "Ceramic Pistol|WEAPON_CERAMICPISTOL"

    filled-new-array/range {v4 .. v23}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "WM 29 Pistol|WEAPON_PISTOLXM3"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v9

    const-string v4, "handguns"

    const-string v5, "Handguns"

    const-string v6, "Pistols, revolvers, stun gun & sidearms."

    const-string v7, "pistol handgun revolver deagle stungun atomizer"

    invoke-direct/range {v3 .. v9}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x1

    aput-object v3, v1, v0

    new-instance v4, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v11, "Mini SMG|WEAPON_MINISMG"

    const-string v12, "Unholy Hellbringer|WEAPON_RAYCARBINE"

    const-string v5, "Micro SMG|WEAPON_MICROSMG"

    const-string v6, "SMG|WEAPON_SMG"

    const-string v7, "SMG Mk II|WEAPON_SMG_MK2"

    const-string v8, "Assault SMG|WEAPON_ASSAULTSMG"

    const-string v9, "Combat PDW|WEAPON_COMBATPDW"

    const-string v10, "Machine Pistol|WEAPON_MACHINEPISTOL"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "Tactical SMG|WEAPON_TECPISTOL"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v10

    const-string v5, "smg"

    const-string v6, "Submachine Guns"

    const-string v7, "Micro SMG, SMG Mk II, Combat PDW & machine pistols."

    const-string v8, "smg submachine pdw micro uzi mp5"

    invoke-direct/range {v4 .. v10}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x2

    aput-object v4, v1, v0

    new-instance v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v14, "Sweeper Shotgun|WEAPON_AUTOSHOTGUN"

    const-string v15, "Combat Shotgun|WEAPON_COMBATSHOTGUN"

    const-string v6, "Pump Shotgun|WEAPON_PUMPSHOTGUN"

    const-string v7, "Pump Shotgun Mk II|WEAPON_PUMPSHOTGUN_MK2"

    const-string v8, "Sawed-Off Shotgun|WEAPON_SAWNOFFSHOTGUN"

    const-string v9, "Assault Shotgun|WEAPON_ASSAULTSHOTGUN"

    const-string v10, "Bullpup Shotgun|WEAPON_BULLPUPSHOTGUN"

    const-string v11, "Musket|WEAPON_MUSKET"

    const-string v12, "Heavy Shotgun|WEAPON_HEAVYSHOTGUN"

    const-string v13, "Double Barrel Shotgun|WEAPON_DBSHOTGUN"

    filled-new-array/range {v6 .. v15}, [Ljava/lang/String;

    move-result-object v10

    sget-object v11, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const-string v6, "shotguns"

    const-string v7, "Shotguns"

    const-string v8, "Pump, sawed-off, assault, bullpup & combat shotguns."

    const-string v9, "shotgun pump sawedoff musket combat"

    invoke-direct/range {v5 .. v11}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x3

    aput-object v5, v1, v0

    new-instance v6, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v18, "Heavy Rifle|WEAPON_HEAVYRIFLE"

    const-string v19, "Service Carbine|WEAPON_TACTICALRIFLE"

    const-string v7, "Assault Rifle|WEAPON_ASSAULTRIFLE"

    const-string v8, "Assault Rifle Mk II|WEAPON_ASSAULTRIFLE_MK2"

    const-string v9, "Carbine Rifle|WEAPON_CARBINERIFLE"

    const-string v10, "Carbine Rifle Mk II|WEAPON_CARBINERIFLE_MK2"

    const-string v11, "Advanced Rifle|WEAPON_ADVANCEDRIFLE"

    const-string v12, "Special Carbine|WEAPON_SPECIALCARBINE"

    const-string v13, "Special Carbine Mk II|WEAPON_SPECIALCARBINE_MK2"

    const-string v14, "Bullpup Rifle|WEAPON_BULLPUPRIFLE"

    const-string v15, "Bullpup Rifle Mk II|WEAPON_BULLPUPRIFLE_MK2"

    const-string v16, "Compact Rifle|WEAPON_COMPACTRIFLE"

    const-string v17, "Military Rifle|WEAPON_MILITARYRIFLE"

    filled-new-array/range {v7 .. v19}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "Battle Rifle|WEAPON_BATTLERIFLE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v12

    const-string v7, "rifles"

    const-string v8, "Assault Rifles"

    const-string v9, "AK, Carbine, Special Carbine, Bullpup & Service rifles."

    const-string v10, "rifle assault carbine ak m4 bullpup military"

    invoke-direct/range {v6 .. v12}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x4

    aput-object v6, v1, v0

    new-instance v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v0, "Combat MG Mk II|WEAPON_COMBATMG_MK2"

    const-string v2, "Gusenberg Sweeper|WEAPON_GUSENBERG"

    const-string v3, "MG|WEAPON_MG"

    const-string v4, "Combat MG|WEAPON_COMBATMG"

    filled-new-array {v3, v4, v0, v2}, [Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const-string v8, "lmg"

    const-string v9, "Light Machine Guns"

    const-string v10, "MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper."

    const-string v11, "lmg mg machinegun gusenberg tommy"

    invoke-direct/range {v7 .. v13}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x5

    aput-object v7, v1, v0

    new-instance v8, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v6, "Marksman Rifle Mk II|WEAPON_MARKSMANRIFLE_MK2"

    const-string v7, "Precision Rifle|WEAPON_PRECISIONRIFLE"

    const-string v2, "Sniper Rifle|WEAPON_SNIPERRIFLE"

    const-string v3, "Heavy Sniper|WEAPON_HEAVYSNIPER"

    const-string v4, "Heavy Sniper Mk II|WEAPON_HEAVYSNIPER_MK2"

    const-string v5, "Marksman Rifle|WEAPON_MARKSMANRIFLE"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const-string v9, "snipers"

    const-string v10, "Sniper Rifles"

    const-string v11, "Sniper, Heavy Sniper Mk II, Marksman & Precision rifles."

    const-string v12, "sniper marksman precision rifle scope"

    invoke-direct/range {v8 .. v14}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x6

    aput-object v8, v1, v0

    new-instance v9, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v17, "Widowmaker|WEAPON_RAYMINIGUN"

    const-string v18, "Compact EMP Launcher|WEAPON_EMPLAUNCHER"

    const-string v10, "RPG|WEAPON_RPG"

    const-string v11, "Grenade Launcher|WEAPON_GRENADELAUNCHER"

    const-string v12, "Minigun|WEAPON_MINIGUN"

    const-string v13, "Firework Launcher|WEAPON_FIREWORK"

    const-string v14, "Railgun|WEAPON_RAILGUN"

    const-string v15, "Homing Launcher|WEAPON_HOMINGLAUNCHER"

    const-string v16, "Compact Grenade Launcher|WEAPON_COMPACTLAUNCHER"

    filled-new-array/range {v10 .. v18}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "Railgun XM3|WEAPON_RAILGUNXM3"

    const-string v2, "Snowball Launcher|WEAPON_SNOWLAUNCHER"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v15

    const-string v10, "heavy"

    const-string v11, "Heavy Weapons"

    const-string v12, "RPG, Minigun, Railgun, Grenade & Homing launchers."

    const-string v13, "heavy rpg minigun railgun launcher firework emp"

    invoke-direct/range {v9 .. v15}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v0, 0x7

    aput-object v9, v1, v0

    new-instance v2, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v11, "Tear Gas|WEAPON_SMOKEGRENADE"

    const-string v12, "Flare|WEAPON_FLARE"

    const-string v3, "Grenade|WEAPON_GRENADE"

    const-string v4, "BZ Gas|WEAPON_BZGAS"

    const-string v5, "Molotov Cocktail|WEAPON_MOLOTOV"

    const-string v6, "Sticky Bomb|WEAPON_STICKYBOMB"

    const-string v7, "Proximity Mine|WEAPON_PROXMINE"

    const-string v8, "Snowball|WEAPON_SNOWBALL"

    const-string v9, "Pipe Bomb|WEAPON_PIPEBOMB"

    const-string v10, "Baseball|WEAPON_BALL"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const-string v3, "throwables"

    const-string v4, "Throwables"

    const-string v5, "Grenades, C4 Sticky Bombs, Molotovs, Mines & Flares."

    const-string v6, "throwable grenade sticky bomb c4 molotov mine flare"

    invoke-direct/range {v2 .. v8}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v0, 0x8

    aput-object v2, v1, v0

    new-instance v3, Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const-string v0, "Fire Extinguisher|WEAPON_FIREEXTINGUISHER"

    const-string v2, "Parachute|GADGET_PARACHUTE"

    const-string v4, "Jerry Can|WEAPON_PETROLCAN"

    const-string v5, "Hazardous Jerry Can|WEAPON_HAZARDCAN"

    const-string v6, "Fertilizer Can|WEAPON_FERTILIZERCAN"

    filled-new-array {v4, v5, v6, v0, v2}, [Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/d4trainer/plus/WeaponCatalog;->EMPTY:[Ljava/lang/String;

    const-string v4, "misc"

    const-string v5, "Miscellaneous"

    const-string v6, "Jerry Cans, Fire Extinguisher & Parachute."

    const-string v7, "misc jerry can fire extinguisher parachute"

    invoke-direct/range {v3 .. v9}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v0, 0x9

    aput-object v3, v1, v0

    sput-object v1, Lcom/d4trainer/plus/WeaponCatalog;->CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes161:Ljava/util/Set;

    sput-object v0, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes173:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCodesToSet(Ljava/util/Set;[Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    const/16 v3, 0x7c

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-lez v3, :cond_1

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static findCategory(Ljava/lang/String;)Lcom/d4trainer/plus/WeaponCatalog$CatDef;
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/WeaponCatalog;->CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getStockCodeSet()Ljava/util/Set;
    .locals 48
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes173:Ljava/util/Set;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes161:Ljava/util/Set;

    :goto_0
    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    new-instance v1, Ljava/util/HashSet;

    const/16 v2, 0x100

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    sget-object v2, Lcom/d4trainer/plus/WeaponCatalog;->CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v3, :cond_3

    aget-object v6, v2, v5

    iget-object v7, v6, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->baseEntries:[Ljava/lang/String;

    invoke-static {v1, v7}, Lcom/d4trainer/plus/WeaponCatalog;->addCodesToSet(Ljava/util/Set;[Ljava/lang/String;)V

    if-eqz v0, :cond_2

    iget-object v6, v6, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->extra173Entries:[Ljava/lang/String;

    invoke-static {v1, v6}, Lcom/d4trainer/plus/WeaponCatalog;->addCodesToSet(Ljava/util/Set;[Ljava/lang/String;)V

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    const-string v46, "WEAPON_REMOTESNIPER"

    const-string v47, "WEAPON_GRENADELAUNCHER_SMOKE"

    const-string v6, "WEAPON_STRICKLER"

    const-string v7, "WEAPON_TRANQUILIZER"

    const-string v8, "WEAPON_DIGISCANNER"

    const-string v9, "WEAPON_METALDETECTOR"

    const-string v10, "WEAPON_HACKINGDEVICE"

    const-string v11, "WEAPON_ACIDPACKAGE"

    const-string v12, "WEAPON_BRIEFCASE"

    const-string v13, "WEAPON_BRIEFCASE_02"

    const-string v14, "WEAPON_BRIEFCASE_03"

    const-string v15, "WEAPON_GARBAGEBAG"

    const-string v16, "WEAPON_HANDCUFFS"

    const-string v17, "WEAPON_NIGHTVISION"

    const-string v18, "GADGET_NIGHTVISION"

    const-string v19, "WEAPON_COUGAR"

    const-string v20, "WEAPON_ANIMAL"

    const-string v21, "WEAPON_BARBED_WIRE"

    const-string v22, "WEAPON_BLEEDING"

    const-string v23, "WEAPON_DROWNING"

    const-string v24, "WEAPON_DROWNING_IN_VEHICLE"

    const-string v25, "WEAPON_ELECTRIC_FENCE"

    const-string v26, "WEAPON_EXHAUSTION"

    const-string v27, "WEAPON_EXPLOSION"

    const-string v28, "WEAPON_FALL"

    const-string v29, "WEAPON_FIRE"

    const-string v30, "WEAPON_HELI_CRASH"

    const-string v31, "WEAPON_HIT_BY_WATER_CANNON"

    const-string v32, "WEAPON_PASSENGER_ROCKET"

    const-string v33, "WEAPON_RAMMED_BY_CAR"

    const-string v34, "WEAPON_RUN_OVER_BY_CAR"

    const-string v35, "WEAPON_AIRSTRIKE_ROCKET"

    const-string v36, "WEAPON_AIR_DEFENCE_GUN"

    const-string v37, "WEAPON_BIRD_CRAP"

    const-string v38, "WEAPON_STINGER"

    const-string v39, "WEAPON_FIREWORK_ROCKET"

    const-string v40, "WEAPON_ASSAULTSNIPER"

    const-string v41, "WEAPON_ASSAULTMG"

    const-string v42, "WEAPON_PROGRAMMABLEAR"

    const-string v43, "WEAPON_RUBBERGUN"

    const-string v44, "WEAPON_LOUDHAILER"

    const-string v45, "WEAPON_HARPOON"

    filled-new-array/range {v6 .. v47}, [Ljava/lang/String;

    move-result-object v2

    nop

    :goto_2
    const/16 v3, 0x2a

    if-ge v4, v3, :cond_4

    aget-object v3, v2, v4

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    if-eqz v0, :cond_5

    sput-object v1, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes173:Ljava/util/Set;

    goto :goto_3

    :cond_5
    sput-object v1, Lcom/d4trainer/plus/WeaponCatalog;->sStockCodes161:Ljava/util/Set;

    :goto_3
    return-object v1
.end method

.method public static giveWeaponChecked(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_2
    move-object p2, p1

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_wp_give:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/WeaponCatalog$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/d4trainer/plus/WeaponCatalog$1;-><init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static isStockWeaponCode(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const-string v1, "VEHICLE_WEAPON_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "AMMO_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "COMPONENT_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "GROUP_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "LOADOUT_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "PICKUP_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "EFFECT_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/WeaponCatalog;->getStockCodeSet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v0

    :cond_3
    const-string v2, "WEAPON_"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "GADGET_"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    return v0

    :cond_5
    const/4 p0, 0x0

    return p0

    :cond_6
    :goto_0
    return v0

    :cond_7
    :goto_1
    return v0
.end method

.method public static onSubmenuOpening(Lc/v;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_7

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->f:Lc/G;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_6

    const-string v0, "wpn_cat_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lcom/d4trainer/plus/WeaponCatalog;->findCategory(Ljava/lang/String;)Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->baseEntries:[Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, p1, v1, v2}, Lcom/d4trainer/plus/WeaponCatalog;->populateEntries(Lc/v;Lcom/d4trainer/plus/WeaponCatalog$CatDef;[Ljava/lang/String;I)I

    move-result v1

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->extra173Entries:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_4

    iget-object v0, p1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->extra173Entries:[Ljava/lang/String;

    invoke-static {p0, p1, v0, v1}, Lcom/d4trainer/plus/WeaponCatalog;->populateEntries(Lc/v;Lcom/d4trainer/plus/WeaponCatalog$CatDef;[Ljava/lang/String;I)I

    :cond_4
    iget-object p0, p0, Lc/v;->e:Le/i;

    const/4 p1, 0x0

    iput-object p1, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_5
    :goto_0
    return-void

    :cond_6
    :goto_1
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method private static populateEntries(Lc/v;Lcom/d4trainer/plus/WeaponCatalog$CatDef;[Ljava/lang/String;I)I
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v2, :cond_4

    array-length v3, v2

    if-nez v3, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v3, v0, Lc/v;->e:Le/i;

    iget-object v4, v1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Select Weapon > "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " > "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    array-length v5, v2

    const/4 v6, 0x0

    move/from16 v7, p3

    move v8, v6

    :goto_0
    if-ge v8, v5, :cond_3

    aget-object v9, v2, v8

    const/16 v10, 0x7c

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-lez v10, :cond_2

    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-lt v11, v12, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v9, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->key:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "ext_wc_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v7, v7, 0x1

    iget-object v12, v3, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v12, v11}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    new-instance v12, Le/b;

    iget-object v13, v1, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    const/4 v14, 0x3

    invoke-direct {v12, v11, v13, v10, v14}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Le/b;->e:Ljava/lang/String;

    sget-object v13, Le/j;->a:Le/j;

    invoke-virtual {v12, v13}, Le/b;->a(Le/j;)V

    iput-object v9, v12, Le/b;->h:Ljava/lang/String;

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "weapon gun "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v12, Le/b;->i:Ljava/lang/String;

    new-instance v6, Le/d;

    invoke-direct {v6, v12}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v3, v6}, Le/i;->h(Le/d;)V

    iget-object v6, v0, Lc/v;->f:Lc/G;

    new-instance v12, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;

    invoke-direct {v12, v0, v9, v10}, Lcom/d4trainer/plus/WeaponCatalog$WeaponClick;-><init>(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v11, v12}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    :cond_2
    :goto_1
    add-int/lit8 v8, v8, 0x1

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_3
    return v7

    :cond_4
    :goto_2
    return p3
.end method

.method public static rebuildForDataVersion(Lc/v;)V
    .locals 13

    if-eqz p0, :cond_8

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "wpn_selector"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result p0

    sget-object v3, Lcom/d4trainer/plus/WeaponCatalog;->CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_7

    aget-object v7, v3, v6

    invoke-virtual {v7, p0}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->count(Z)I

    move-result v8

    iget-object v9, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v0, v9}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v9

    if-eqz v9, :cond_3

    iget-object v10, v9, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v10, :cond_3

    iget-object v10, v9, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Le/d;

    if-eqz v11, :cond_1

    iget-object v12, v11, Le/d;->a:Ljava/lang/String;

    if-eqz v12, :cond_1

    iget-object v12, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v11, v11, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    goto :goto_1

    :cond_2
    iget-object v9, v9, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    :cond_3
    iget-object v9, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v10, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v11, Le/l;

    iget-object v12, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-direct {v11, v12, v8, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v11}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v9, Le/b;

    iget-object v10, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    const/4 v11, 0x1

    invoke-direct {v9, v10, v1, v8, v11}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v8, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    iput-object v8, v9, Le/b;->f:Ljava/lang/String;

    iget-object v8, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Main > Weapon Options > Select Weapon > "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Le/b;->e:Ljava/lang/String;

    sget-object v8, Le/j;->a:Le/j;

    invoke-virtual {v9, v8}, Le/b;->a(Le/j;)V

    iget-object v8, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object v8, v9, Le/b;->h:Ljava/lang/String;

    iget-object v8, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->tags:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "weapon gun "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Le/b;->i:Ljava/lang/String;

    new-instance v8, Le/d;

    invoke-direct {v8, v9}, Le/d;-><init>(Le/b;)V

    iget-object v9, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v10, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    invoke-virtual {v9, v10, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_6

    iget-object v9, v2, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v9, :cond_6

    nop

    move v9, v5

    :goto_2
    iget-object v10, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_5

    iget-object v10, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le/d;

    if-eqz v10, :cond_4

    iget-object v12, v7, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    iget-object v10, v10, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v7, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, v9, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    nop

    goto :goto_3

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_5
    move v11, v5

    :goto_3
    if-nez v11, :cond_6

    iget-object v7, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_7
    const/4 p0, 0x0

    iput-object p0, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_8
    :goto_4
    return-void
.end method

.method public static registerMenus(Lc/v;)V
    .locals 12

    if-eqz p0, :cond_b

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lc/v;->f:Lc/G;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "weapon_ops"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v2, "wpn_selector"

    invoke-virtual {v0, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v3

    const-string v4, "Select Weapon"

    if-nez v3, :cond_2

    iget-object v3, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v5, Le/l;

    invoke-direct {v5, v2, v4, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const-string v3, "wpn_addons"

    invoke-virtual {v0, v3}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v5

    const-string v6, "My Add-On Weapons"

    if-nez v5, :cond_3

    iget-object v5, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v7, Le/l;

    invoke-direct {v7, v3, v6, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v3, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const-string v5, "wpn_manage_weapons"

    invoke-virtual {v0, v5}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v7

    if-nez v7, :cond_4

    iget-object v7, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v8, Le/l;

    const-string v9, "Manage Weapon List"

    invoke-direct {v8, v5, v9, v3}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v5, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v5, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v7, "ext_wpn_selector_link"

    invoke-virtual {v5, v7}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x1

    if-nez v5, :cond_5

    new-instance v5, Le/b;

    invoke-direct {v5, v7, v1, v4, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v2, v5, Le/b;->f:Ljava/lang/String;

    const-string v4, "Main > Weapon Options > Select Weapon"

    iput-object v4, v5, Le/b;->e:Ljava/lang/String;

    sget-object v4, Le/j;->a:Le/j;

    invoke-virtual {v5, v4}, Le/b;->a(Le/j;)V

    const-string v4, "Choose individual built-in GTA V weapons organized by category."

    iput-object v4, v5, Le/b;->h:Ljava/lang/String;

    const-string v4, "select weapon give individual gun pistol rifle shotgun sniper melee"

    iput-object v4, v5, Le/b;->i:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v5}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v4}, Le/i;->h(Le/d;)V

    :cond_5
    iget-object v4, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v5, "ext_wpn_addons_direct"

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    new-instance v4, Le/b;

    invoke-direct {v4, v5, v1, v6, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v3, v4, Le/b;->f:Ljava/lang/String;

    const-string v1, "Main > Weapon Options > My Add-On Weapons"

    iput-object v1, v4, Le/b;->e:Ljava/lang/String;

    sget-object v1, Le/j;->a:Le/j;

    invoke-virtual {v4, v1}, Le/b;->a(Le/j;)V

    const-string v1, "Auto-detected and saved custom add-on weapons."

    iput-object v1, v4, Le/b;->h:Ljava/lang/String;

    const-string v1, "add on addon custom mod weapons dlc rpf"

    iput-object v1, v4, Le/b;->i:Ljava/lang/String;

    new-instance v1, Le/d;

    invoke-direct {v1, v4}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v1}, Le/i;->h(Le/d;)V

    :cond_6
    iget-object v1, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    const-string v3, "ext_wpn_code_input"

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    new-instance v1, Le/b;

    const-string v4, "Give by Weapon Code"

    const/4 v5, 0x7

    invoke-direct {v1, v3, v2, v4, v5}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v4, "Main > Weapon Options > Select Weapon > Give by Weapon Code"

    iput-object v4, v1, Le/b;->e:Ljava/lang/String;

    sget-object v4, Le/j;->a:Le/j;

    invoke-virtual {v1, v4}, Le/b;->a(Le/j;)V

    const-string v4, "Enter any built-in or add-on weapon code (e.g. WEAPON_CARBINERIFLE or m4a1)."

    iput-object v4, v1, Le/b;->h:Ljava/lang/String;

    const-string v4, "give weapon code name input custom addon"

    iput-object v4, v1, Le/b;->i:Ljava/lang/String;

    const-string v4, ""

    iput-object v4, v1, Le/b;->u:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v1}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v4}, Le/i;->h(Le/d;)V

    iget-object v1, p0, Lc/v;->f:Lc/G;

    new-instance v4, Lcom/d4trainer/plus/WeaponCatalog$2;

    invoke-direct {v4, p0}, Lcom/d4trainer/plus/WeaponCatalog$2;-><init>(Lc/v;)V

    invoke-virtual {v1, v3, v4}, Lc/G;->d(Ljava/lang/String;Le/c;)V

    :cond_7
    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result p0

    sget-object v1, Lcom/d4trainer/plus/WeaponCatalog;->CATEGORIES:[Lcom/d4trainer/plus/WeaponCatalog$CatDef;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_a

    aget-object v5, v1, v4

    invoke-virtual {v5, p0}, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->count(Z)I

    move-result v6

    iget-object v7, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " ("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v0, v7}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v7

    if-nez v7, :cond_8

    iget-object v7, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v9, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v10, Le/l;

    iget-object v11, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-direct {v10, v11, v6, v2}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v9, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    iget-object v7, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v9, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    new-instance v7, Le/b;

    iget-object v9, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->linkId:Ljava/lang/String;

    invoke-direct {v7, v9, v2, v6, v8}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v6, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->subId:Ljava/lang/String;

    iput-object v6, v7, Le/b;->f:Ljava/lang/String;

    iget-object v6, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Main > Weapon Options > Select Weapon > "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Le/b;->e:Ljava/lang/String;

    sget-object v6, Le/j;->a:Le/j;

    invoke-virtual {v7, v6}, Le/b;->a(Le/j;)V

    iget-object v6, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object v6, v7, Le/b;->h:Ljava/lang/String;

    iget-object v5, v5, Lcom/d4trainer/plus/WeaponCatalog$CatDef;->tags:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "weapon gun "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v7, Le/b;->i:Ljava/lang/String;

    new-instance v5, Le/d;

    invoke-direct {v5, v7}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v5}, Le/i;->h(Le/d;)V

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_a
    const/4 p0, 0x0

    iput-object p0, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_b
    :goto_1
    return-void
.end method
