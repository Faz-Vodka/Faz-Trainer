.class public final Lcom/d4trainer/bodyguard/BodyguardConfig;
.super Ljava/lang/Object;
.source "BodyguardConfig.java"


# static fields
.field public static final MAX_SPAWN_COUNT:I = 0x7

.field public static final MIN_SPAWN_COUNT:I = 0x1

.field public static final PREF_KEY:Ljava/lang/String; = "d4t_bodyguard_cfg_v1"

.field public static final SCHEMA_VERSION:I = 0x2


# instance fields
.field private accuracy:I

.field private allowDriveby:Z

.field private ammo:I

.field private antiRagdoll:Z

.field private armor:I

.field private attachMask:I

.field private autoReplaceMissing:Z

.field private autoRespawnDead:Z

.field private autoTeleport:Z

.field private autoTeleportDist:F

.field private blipColor:I

.field private blipEnabled:Z

.field private combatAbility:I

.field private combatMovement:I

.field private combatRange:I

.field private customModel:Ljava/lang/String;

.field private fightPolice:Z

.field private followDistance:F

.field private followSpeed:I

.field private formation:I

.field private friendlyFire:Z

.field private health:I

.field private infiniteAmmo:Z

.field private invincible:Z

.field private labelEnabled:Z

.field private labelText:Ljava/lang/String;

.field private pedAttitude:I

.field private policeAttitude:I

.field private presetModel:Ljava/lang/String;

.field private randomOutfit:Z

.field private randomWeapon:Z

.field private respawnDelaySec:I

.field private seatPref:I

.field private shootRate:I

.field private spawnCount:I

.field private useCustomModel:Z

.field private vehicleMode:I

.field private weaponId:Ljava/lang/String;

.field private weaponTint:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x2

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    .line 18
    const-string v1, "s_m_m_security_01"

    iput-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    .line 19
    const-string v1, ""

    iput-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    .line 20
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    .line 23
    const-string v2, "weapon_carbinerifle"

    iput-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    .line 24
    const/16 v2, 0x3e7

    iput v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    .line 25
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    .line 26
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    .line 27
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    .line 28
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    .line 31
    const/16 v3, 0xfa

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    .line 32
    const/16 v3, 0x64

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    .line 33
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    .line 34
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    .line 37
    const/16 v3, 0x4b

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    .line 38
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    .line 39
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    .line 40
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    .line 41
    const/16 v3, 0xc8

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    .line 42
    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    .line 45
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    .line 46
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    .line 47
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    .line 50
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    .line 51
    const/high16 v3, 0x40600000    # 3.5f

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    .line 52
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    .line 53
    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    .line 54
    const/high16 v0, 0x42340000    # 45.0f

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    .line 57
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    .line 58
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    .line 59
    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    .line 62
    iput-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    .line 63
    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    .line 64
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    .line 65
    const-string v0, "Bodyguard"

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    .line 66
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    .line 69
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    .line 70
    const/4 v0, 0x5

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    .line 71
    iput-boolean v1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    .line 74
    return-void
.end method

.method private static clamp(III)I
    .locals 0

    .line 388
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

.method private static clampF(FFF)F
    .locals 1

    .line 389
    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method public static deserialize(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardConfig;
    .locals 8

    .line 310
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 311
    if-eqz p0, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 314
    :cond_0
    const/16 v1, 0xa

    const/16 v2, 0x3b

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 315
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 316
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2f

    .line 317
    aget-object v3, p0, v2

    .line 318
    if-nez v3, :cond_1

    goto/16 :goto_5

    .line 319
    :cond_1
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 320
    if-gtz v4, :cond_2

    goto/16 :goto_5

    .line 321
    :cond_2
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 322
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 323
    const-string v4, "spawnCount"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x2

    if-nez v4, :cond_2d

    const-string v4, "cnt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_4

    .line 324
    :cond_3
    const-string v4, "presetModel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    const-string v4, "pm"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_3

    .line 327
    :cond_4
    const-string v4, "customModel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    const-string v4, "cm"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto/16 :goto_2

    .line 328
    :cond_5
    const-string v4, "useCustomModel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29

    const-string v4, "uc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto/16 :goto_1

    .line 329
    :cond_6
    const-string v4, "wpn"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 330
    :cond_7
    const-string v4, "ammo"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x3e7

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAmmo(I)V

    goto/16 :goto_5

    .line 331
    :cond_8
    const-string v4, "infAmmo"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_9

    invoke-static {v3, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInfiniteAmmo(Z)V

    goto/16 :goto_5

    .line 332
    :cond_9
    const-string v4, "randWpn"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRandomWeapon(Z)V

    goto/16 :goto_5

    .line 333
    :cond_a
    const-string v4, "attach"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachMask(I)V

    goto/16 :goto_5

    .line 334
    :cond_b
    const-string v4, "tint"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponTint(I)V

    goto/16 :goto_5

    .line 335
    :cond_c
    const-string v4, "hp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/16 v4, 0xfa

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setHealth(I)V

    goto/16 :goto_5

    .line 336
    :cond_d
    const-string v4, "armor"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    const/16 v4, 0x64

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setArmor(I)V

    goto/16 :goto_5

    .line 337
    :cond_e
    const-string v4, "invinc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInvincible(Z)V

    goto/16 :goto_5

    .line 338
    :cond_f
    const-string v4, "noRag"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAntiRagdoll(Z)V

    goto/16 :goto_5

    .line 339
    :cond_10
    const-string v4, "acc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/16 v4, 0x4b

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAccuracy(I)V

    goto/16 :goto_5

    .line 340
    :cond_11
    const-string v4, "cAbil"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-static {v3, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatAbility(I)V

    goto/16 :goto_5

    .line 341
    :cond_12
    const-string v4, "cRng"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-static {v3, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatRange(I)V

    goto/16 :goto_5

    .line 342
    :cond_13
    const-string v4, "cMov"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-static {v3, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatMovement(I)V

    goto/16 :goto_5

    .line 343
    :cond_14
    const-string v4, "sRate"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    const/16 v4, 0xc8

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setShootRate(I)V

    goto/16 :goto_5

    .line 344
    :cond_15
    const-string v4, "fCops"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-static {v3, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFightPolice(Z)V

    goto/16 :goto_5

    .line 345
    :cond_16
    const-string v4, "polAtt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPoliceAttitude(I)V

    goto/16 :goto_5

    .line 346
    :cond_17
    const-string v4, "pedAtt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPedAttitude(I)V

    goto/16 :goto_5

    .line 347
    :cond_18
    const-string v4, "ff"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFriendlyFire(Z)V

    goto/16 :goto_5

    .line 348
    :cond_19
    const-string v4, "form"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFormation(I)V

    goto/16 :goto_5

    .line 349
    :cond_1a
    const-string v4, "fDist"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    const/high16 v4, 0x40600000    # 3.5f

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseFloat(Ljava/lang/String;F)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowDistance(F)V

    goto/16 :goto_5

    .line 350
    :cond_1b
    const-string v4, "fSpd"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-static {v3, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowSpeed(I)V

    goto/16 :goto_5

    .line 351
    :cond_1c
    const-string v4, "autoTp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-static {v3, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoTeleport(Z)V

    goto/16 :goto_5

    .line 352
    :cond_1d
    const-string v4, "tpDist"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    const/high16 v4, 0x42340000    # 45.0f

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseFloat(Ljava/lang/String;F)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoTeleportDist(F)V

    goto/16 :goto_5

    .line 353
    :cond_1e
    const-string v4, "vehMode"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setVehicleMode(I)V

    goto/16 :goto_5

    .line 354
    :cond_1f
    const-string v4, "seat"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSeatPref(I)V

    goto/16 :goto_5

    .line 355
    :cond_20
    const-string v4, "driveby"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-static {v3, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAllowDriveby(Z)V

    goto/16 :goto_5

    .line 356
    :cond_21
    const-string v4, "blip"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-static {v3, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipEnabled(Z)V

    goto/16 :goto_5

    .line 357
    :cond_22
    const-string v4, "blipCol"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    goto/16 :goto_5

    .line 358
    :cond_23
    const-string v4, "lbl"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelEnabled(Z)V

    goto/16 :goto_5

    .line 359
    :cond_24
    const-string v4, "lblTxt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    goto :goto_5

    .line 360
    :cond_25
    const-string v4, "randOut"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRandomOutfit(Z)V

    goto :goto_5

    .line 361
    :cond_26
    const-string v4, "autoRsp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoRespawnDead(Z)V

    goto :goto_5

    .line 362
    :cond_27
    const-string v4, "rspDel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    const/4 v4, 0x5

    invoke-static {v3, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRespawnDelaySec(I)V

    goto :goto_5

    .line 363
    :cond_28
    const-string v4, "autoRep"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoReplaceMissing(Z)V

    goto :goto_5

    .line 328
    :cond_29
    :goto_1
    invoke-static {v3, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseBool(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    goto :goto_5

    .line 327
    :cond_2a
    :goto_2
    invoke-static {v3}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    goto :goto_5

    .line 325
    :cond_2b
    :goto_3
    invoke-static {v3}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 326
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2c

    iput-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    .line 327
    :cond_2c
    goto :goto_5

    .line 323
    :cond_2d
    :goto_4
    invoke-static {v3, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 316
    :cond_2e
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 365
    :cond_2f
    iget-boolean p0, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    if-eqz p0, :cond_30

    iget-object p0, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_30

    .line 366
    iput-boolean v1, v0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    .line 368
    :cond_30
    return-object v0

    .line 312
    :cond_31
    :goto_6
    return-object v0
.end method

.method public static load(Lf/a;)Lcom/d4trainer/bodyguard/BodyguardConfig;
    .locals 2

    .line 372
    if-nez p0, :cond_0

    new-instance p0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    return-object p0

    .line 374
    :cond_0
    :try_start_0
    const-string v0, "d4t_bodyguard_cfg_v1"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->deserialize(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 375
    :catchall_0
    move-exception p0

    .line 376
    new-instance p0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    return-object p0
.end method

.method private static parseBool(Ljava/lang/String;Z)Z
    .locals 1

    .line 397
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 398
    :cond_0
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 399
    :cond_1
    return p1

    .line 398
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0

    .line 397
    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static parseFloat(Ljava/lang/String;F)F
    .locals 0

    .line 394
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return p1
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 391
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return p1
.end method


# virtual methods
.method public copy()Lcom/d4trainer/bodyguard/BodyguardConfig;
    .locals 1

    .line 245
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 246
    invoke-virtual {v0, p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->copyFrom(Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    .line 247
    return-object v0
.end method

.method public copyFrom(Lcom/d4trainer/bodyguard/BodyguardConfig;)V
    .locals 1

    .line 202
    if-nez p1, :cond_0

    return-void

    .line 203
    :cond_0
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    .line 204
    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    .line 205
    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    .line 206
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    .line 207
    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    .line 208
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    .line 209
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    .line 210
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    .line 211
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    .line 212
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    .line 213
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    .line 214
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    .line 215
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    .line 216
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    .line 217
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    .line 218
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    .line 219
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    .line 220
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    .line 221
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    .line 222
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    .line 223
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    .line 224
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    .line 225
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    .line 226
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    .line 227
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    .line 228
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    .line 229
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    .line 230
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    .line 231
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    .line 232
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    .line 233
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    .line 234
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    .line 235
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    .line 236
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    .line 237
    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    .line 238
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    .line 239
    iget-boolean v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    iput-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    .line 240
    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    .line 241
    iget-boolean p1, p1, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    .line 242
    return-void
.end method

.method public getAccuracy()I
    .locals 1

    .line 137
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    return v0
.end method

.method public getAmmo()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    return v0
.end method

.method public getArmor()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    return v0
.end method

.method public getAttachMask()I
    .locals 1

    .line 116
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    return v0
.end method

.method public getAutoTeleportDist()F
    .locals 1

    .line 167
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    return v0
.end method

.method public getBlipColor()I
    .locals 1

    .line 181
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    return v0
.end method

.method public getCombatAbility()I
    .locals 1

    .line 139
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    return v0
.end method

.method public getCombatMovement()I
    .locals 1

    .line 143
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    return v0
.end method

.method public getCombatRange()I
    .locals 1

    .line 141
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    return v0
.end method

.method public getCustomModel()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    return-object v0
.end method

.method public getEffectiveDisplayLabel()Ljava/lang/String;
    .locals 3

    .line 100
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveModel()Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isUseCustomModel()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Custom ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findLabelForModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getEffectiveModel()Ljava/lang/String;
    .locals 1

    .line 96
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    return-object v0

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v0, "s_m_m_security_01"

    :goto_0
    return-object v0
.end method

.method public getFollowDistance()F
    .locals 1

    .line 161
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    return v0
.end method

.method public getFollowSpeed()I
    .locals 1

    .line 163
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    return v0
.end method

.method public getFormation()I
    .locals 1

    .line 159
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    return v0
.end method

.method public getHealth()I
    .locals 1

    .line 127
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    return v0
.end method

.method public getLabelText()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    return-object v0
.end method

.method public getPedAttitude()I
    .locals 1

    .line 153
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    return v0
.end method

.method public getPoliceAttitude()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    return v0
.end method

.method public getPresetModel()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    return-object v0
.end method

.method public getRespawnDelaySec()I
    .locals 1

    .line 196
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    return v0
.end method

.method public getSeatPref()I
    .locals 1

    .line 173
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    return v0
.end method

.method public getShootRate()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    return v0
.end method

.method public getSpawnCount()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    return v0
.end method

.method public getVehicleMode()I
    .locals 1

    .line 171
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    return v0
.end method

.method public getWeaponId()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    return-object v0
.end method

.method public getWeaponTint()I
    .locals 1

    .line 123
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    return v0
.end method

.method public hasAttachment(I)Z
    .locals 2

    .line 118
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isAllowDriveby()Z
    .locals 1

    .line 175
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    return v0
.end method

.method public isAntiRagdoll()Z
    .locals 1

    .line 133
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    return v0
.end method

.method public isAutoReplaceMissing()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    return v0
.end method

.method public isAutoRespawnDead()Z
    .locals 1

    .line 194
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    return v0
.end method

.method public isAutoTeleport()Z
    .locals 1

    .line 165
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    return v0
.end method

.method public isBlipEnabled()Z
    .locals 1

    .line 179
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    return v0
.end method

.method public isFightPolice()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    return v0
.end method

.method public isFriendlyFire()Z
    .locals 1

    .line 155
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    return v0
.end method

.method public isInfiniteAmmo()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    return v0
.end method

.method public isInvincible()Z
    .locals 1

    .line 131
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    return v0
.end method

.method public isLabelEnabled()Z
    .locals 1

    .line 183
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    return v0
.end method

.method public isRandomOutfit()Z
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    return v0
.end method

.method public isRandomWeapon()Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    return v0
.end method

.method public isUseCustomModel()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public resetToDefaults()V
    .locals 1

    .line 251
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->copyFrom(Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    .line 252
    return-void
.end method

.method public save(Lf/a;)V
    .locals 2

    .line 381
    if-eqz p1, :cond_1

    iget-object v0, p1, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_1

    .line 383
    :cond_0
    :try_start_0
    iget-object p1, p1, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "d4t_bodyguard_cfg_v1"

    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->serialize()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    goto :goto_0

    .line 384
    :catchall_0
    move-exception p1

    .line 386
    :goto_0
    return-void

    .line 381
    :cond_1
    :goto_1
    return-void
.end method

.method public serialize()Ljava/lang/String;
    .locals 3

    .line 306
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->serializeCompact()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3b

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public serializeCompact()Ljava/lang/String;
    .locals 3

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 296
    const-string v1, "v="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 297
    const-string v1, ";cnt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 298
    const-string v1, ";pm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    const-string v1, ";cm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    const-string v1, ";uc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 301
    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->toNativeKvString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAccuracy(I)V
    .locals 2

    .line 138
    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    return-void
.end method

.method public setAllowDriveby(Z)V
    .locals 0

    .line 176
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    return-void
.end method

.method public setAmmo(I)V
    .locals 2

    .line 111
    const/4 v0, 0x0

    const/16 v1, 0x270f

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    return-void
.end method

.method public setAntiRagdoll(Z)V
    .locals 0

    .line 134
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    return-void
.end method

.method public setArmor(I)V
    .locals 2

    .line 130
    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    return-void
.end method

.method public setAttachMask(I)V
    .locals 2

    .line 117
    const/4 v0, 0x0

    const/16 v1, 0x1f

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    return-void
.end method

.method public setAttachment(IZ)V
    .locals 2

    .line 120
    nop

    .line 121
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    .line 120
    const/4 v1, 0x1

    if-eqz p2, :cond_0

    shl-int p1, v1, p1

    or-int/2addr p1, v0

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    goto :goto_0

    .line 121
    :cond_0
    shl-int p1, v1, p1

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    .line 122
    :goto_0
    return-void
.end method

.method public setAutoReplaceMissing(Z)V
    .locals 0

    .line 199
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    return-void
.end method

.method public setAutoRespawnDead(Z)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    return-void
.end method

.method public setAutoTeleport(Z)V
    .locals 0

    .line 166
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    return-void
.end method

.method public setAutoTeleportDist(F)V
    .locals 2

    .line 168
    const/high16 v0, 0x41a00000    # 20.0f

    const/high16 v1, 0x43160000    # 150.0f

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clampF(FFF)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    return-void
.end method

.method public setBlipColor(I)V
    .locals 2

    .line 182
    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    return-void
.end method

.method public setBlipEnabled(Z)V
    .locals 0

    .line 180
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    return-void
.end method

.method public setCombatAbility(I)V
    .locals 2

    .line 140
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    return-void
.end method

.method public setCombatMovement(I)V
    .locals 2

    .line 144
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    return-void
.end method

.method public setCombatRange(I)V
    .locals 2

    .line 142
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    return-void
.end method

.method public setCustomModel(Ljava/lang/String;Z)V
    .locals 0

    .line 89
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 90
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->customModel:Ljava/lang/String;

    .line 91
    if-eqz p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    .line 92
    return-void
.end method

.method public setFightPolice(Z)V
    .locals 0

    .line 148
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    return-void
.end method

.method public setFollowDistance(F)V
    .locals 2

    .line 162
    const/high16 v0, 0x40000000    # 2.0f

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clampF(FFF)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    return-void
.end method

.method public setFollowSpeed(I)V
    .locals 2

    .line 164
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    return-void
.end method

.method public setFormation(I)V
    .locals 2

    .line 160
    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    return-void
.end method

.method public setFriendlyFire(Z)V
    .locals 0

    .line 156
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    return-void
.end method

.method public setHealth(I)V
    .locals 2

    .line 128
    const/16 v0, 0x64

    const/16 v1, 0x7d0

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    return-void
.end method

.method public setInfiniteAmmo(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    return-void
.end method

.method public setInvincible(Z)V
    .locals 0

    .line 132
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    return-void
.end method

.method public setLabelEnabled(Z)V
    .locals 0

    .line 184
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    return-void
.end method

.method public setLabelText(Ljava/lang/String;)V
    .locals 1

    .line 187
    const/16 v0, 0x1c

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeTextInput(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 188
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Bodyguard"

    :cond_0
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    .line 189
    return-void
.end method

.method public setPedAttitude(I)V
    .locals 2

    .line 154
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    return-void
.end method

.method public setPoliceAttitude(I)V
    .locals 2

    .line 152
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    return-void
.end method

.method public setPresetModel(Ljava/lang/String;)V
    .locals 1

    .line 82
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 83
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "s_m_m_security_01"

    :cond_0
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->presetModel:Ljava/lang/String;

    .line 84
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->useCustomModel:Z

    .line 85
    return-void
.end method

.method public setRandomOutfit(Z)V
    .locals 0

    .line 191
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    return-void
.end method

.method public setRandomWeapon(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    return-void
.end method

.method public setRespawnDelaySec(I)V
    .locals 2

    .line 197
    const/4 v0, 0x2

    const/16 v1, 0x1e

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    return-void
.end method

.method public setSeatPref(I)V
    .locals 2

    .line 174
    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    return-void
.end method

.method public setShootRate(I)V
    .locals 2

    .line 146
    const/16 v0, 0xa

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    return-void
.end method

.method public setSpawnCount(I)V
    .locals 2

    .line 78
    const/4 v0, 0x1

    const/4 v1, 0x7

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->spawnCount:I

    return-void
.end method

.method public setVehicleMode(I)V
    .locals 2

    .line 172
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    return-void
.end method

.method public setWeaponId(Ljava/lang/String;)V
    .locals 1

    .line 107
    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeModelInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "unarmed"

    :cond_0
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    .line 109
    return-void
.end method

.method public setWeaponTint(I)V
    .locals 2

    .line 124
    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p1, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    return-void
.end method

.method public toNativeKvString()Ljava/lang/String;
    .locals 5

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x180

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 256
    const-string v1, "wpn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    const-string v1, ";ammo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->ammo:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 258
    const-string v1, ";infAmmo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->infiniteAmmo:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 259
    const-string v1, ";randWpn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomWeapon:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 260
    const-string v1, ";attach="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->attachMask:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 261
    const-string v1, ";tint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->weaponTint:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 262
    const-string v1, ";hp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->health:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 263
    const-string v1, ";armor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->armor:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 264
    const-string v1, ";invinc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->invincible:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 265
    const-string v1, ";noRag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->antiRagdoll:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 266
    const-string v1, ";acc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->accuracy:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 267
    const-string v1, ";cAbil="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatAbility:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    const-string v1, ";cRng="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatRange:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 269
    const-string v1, ";cMov="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->combatMovement:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    const-string v1, ";sRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->shootRate:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 271
    const-string v1, ";fCops="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->fightPolice:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 272
    const-string v1, ";polAtt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->policeAttitude:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 273
    const-string v1, ";pedAtt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->pedAttitude:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 274
    const-string v1, ";ff="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->friendlyFire:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 275
    const-string v1, ";form="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->formation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 276
    const-string v1, ";fDist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followDistance:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.1f"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    const-string v1, ";fSpd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->followSpeed:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 278
    const-string v1, ";autoTp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleport:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    const-string v1, ";tpDist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v3, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoTeleportDist:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    const-string v1, ";vehMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->vehicleMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 281
    const-string v1, ";seat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->seatPref:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 282
    const-string v1, ";driveby="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->allowDriveby:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 283
    const-string v1, ";blip="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 284
    const-string v1, ";blipCol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->blipColor:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 285
    const-string v1, ";lbl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 286
    const-string v1, ";lblTxt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->labelText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    const-string v1, ";randOut="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->randomOutfit:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 288
    const-string v1, ";autoRsp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoRespawnDead:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 289
    const-string v1, ";rspDel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->respawnDelaySec:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 290
    const-string v1, ";autoRep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/d4trainer/bodyguard/BodyguardConfig;->autoReplaceMissing:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 291
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
