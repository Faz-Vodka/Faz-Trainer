.class public final Lcom/d4trainer/bodyguard/BodyguardProfileStore;
.super Ljava/lang/Object;
.source "BodyguardProfileStore.java"


# static fields
.field private static final PREF_PROFILES_KEY:Ljava/lang/String; = "d4t_bodyguard_profiles_v1"


# instance fields
.field private final builtInProfiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/bodyguard/BodyguardProfile;",
            ">;"
        }
    .end annotation
.end field

.field private final customProfiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/bodyguard/BodyguardProfile;",
            ">;"
        }
    .end annotation
.end field

.field private nextCustomSeq:I

.field private final settings:Lf/a;


# direct methods
.method public constructor <init>(Lf/a;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    .line 19
    const/4 v0, 0x1

    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I

    .line 22
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    .line 23
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->initBuiltIns()V

    .line 24
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->loadCustomProfiles()V

    .line 25
    return-void
.end method

.method private initBuiltIns()V
    .locals 12

    .line 28
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 31
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 32
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 33
    const-string v2, "s_m_m_highsec_01"

    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPresetModel(Ljava/lang/String;)V

    .line 34
    const-string v2, "weapon_combatpistol"

    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    .line 35
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInfiniteAmmo(Z)V

    .line 36
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 37
    const/4 v4, 0x2

    invoke-virtual {v0, v4, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 38
    const/16 v5, 0x12c

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setHealth(I)V

    .line 39
    const/16 v6, 0x64

    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setArmor(I)V

    .line 40
    const/16 v7, 0x50

    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAccuracy(I)V

    .line 41
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatAbility(I)V

    .line 42
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatRange(I)V

    .line 43
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatMovement(I)V

    .line 44
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFormation(I)V

    .line 45
    const/high16 v7, 0x40400000    # 3.0f

    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowDistance(F)V

    .line 46
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowSpeed(I)V

    .line 47
    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setVehicleMode(I)V

    .line 48
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipEnabled(Z)V

    .line 49
    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    .line 50
    const-string v7, "Security"

    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    .line 51
    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardProfile;

    const-string v9, "builtin_security"

    const-string v10, "Security Detail"

    invoke-direct {v8, v9, v10, v2, v0}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 55
    const/4 v7, 0x4

    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 56
    const-string v8, "s_m_y_swat_01"

    invoke-virtual {v0, v8}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPresetModel(Ljava/lang/String;)V

    .line 57
    const-string v8, "weapon_carbinerifle"

    invoke-virtual {v0, v8}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInfiniteAmmo(Z)V

    .line 59
    invoke-virtual {v0, v2, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 60
    invoke-virtual {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 61
    invoke-virtual {v0, v7, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 62
    const/16 v8, 0x1c2

    invoke-virtual {v0, v8}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setHealth(I)V

    .line 63
    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setArmor(I)V

    .line 64
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAntiRagdoll(Z)V

    .line 65
    const/16 v9, 0x55

    invoke-virtual {v0, v9}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAccuracy(I)V

    .line 66
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatAbility(I)V

    .line 67
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatRange(I)V

    .line 68
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatMovement(I)V

    .line 69
    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setShootRate(I)V

    .line 70
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFormation(I)V

    .line 71
    const/high16 v5, 0x40600000    # 3.5f

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowDistance(F)V

    .line 72
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowSpeed(I)V

    .line 73
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setVehicleMode(I)V

    .line 74
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAllowDriveby(Z)V

    .line 75
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipEnabled(Z)V

    .line 76
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    .line 77
    const-string v5, "SWAT"

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    .line 78
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardProfile;

    const-string v10, "builtin_swat"

    const-string v11, "SWAT Squad"

    invoke-direct {v9, v10, v11, v2, v0}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 82
    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 83
    const-string v9, "s_m_y_marine_03"

    invoke-virtual {v0, v9}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPresetModel(Ljava/lang/String;)V

    .line 84
    const-string v9, "weapon_combatmg"

    invoke-virtual {v0, v9}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInfiniteAmmo(Z)V

    .line 86
    invoke-virtual {v0, v2, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 87
    invoke-virtual {v0, v7, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAttachment(IZ)V

    .line 88
    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponTint(I)V

    .line 89
    const/16 v9, 0x258

    invoke-virtual {v0, v9}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setHealth(I)V

    .line 90
    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setArmor(I)V

    .line 91
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAntiRagdoll(Z)V

    .line 92
    const/16 v6, 0x5a

    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAccuracy(I)V

    .line 93
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatAbility(I)V

    .line 94
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatRange(I)V

    .line 95
    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatMovement(I)V

    .line 96
    invoke-virtual {v0, v8}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setShootRate(I)V

    .line 97
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFightPolice(Z)V

    .line 98
    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFormation(I)V

    .line 99
    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowDistance(F)V

    .line 100
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFollowSpeed(I)V

    .line 101
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setVehicleMode(I)V

    .line 102
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipEnabled(Z)V

    .line 103
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    .line 104
    const-string v6, "Army"

    invoke-virtual {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAutoRespawnDead(Z)V

    .line 106
    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRespawnDelaySec(I)V

    .line 107
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    new-instance v6, Lcom/d4trainer/bodyguard/BodyguardProfile;

    const-string v8, "builtin_army"

    const-string v9, "Army Escort"

    invoke-direct {v6, v8, v9, v2, v0}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;-><init>()V

    .line 111
    invoke-virtual {v0, v7}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setSpawnCount(I)V

    .line 112
    const-string v5, "g_m_y_famfor_01"

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setPresetModel(Ljava/lang/String;)V

    .line 113
    const-string v5, "weapon_microsmg"

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setWeaponId(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRandomWeapon(Z)V

    .line 115
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setInfiniteAmmo(Z)V

    .line 116
    const/16 v5, 0xfa

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setHealth(I)V

    .line 117
    const/16 v5, 0x32

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setArmor(I)V

    .line 118
    const/16 v5, 0x46

    invoke-virtual {v0, v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAccuracy(I)V

    .line 119
    invoke-virtual {v0, v4}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setCombatMovement(I)V

    .line 120
    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setFormation(I)V

    .line 121
    invoke-virtual {v0, v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setVehicleMode(I)V

    .line 122
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setAllowDriveby(Z)V

    .line 123
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipEnabled(Z)V

    .line 124
    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setBlipColor(I)V

    .line 125
    invoke-virtual {v0, v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setRandomOutfit(Z)V

    .line 126
    const-string v1, "Homie"

    invoke-virtual {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->setLabelText(Ljava/lang/String;)V

    .line 127
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    new-instance v3, Lcom/d4trainer/bodyguard/BodyguardProfile;

    const-string v4, "builtin_gang"

    const-string v5, "Street Crew"

    invoke-direct {v3, v4, v5, v2, v0}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    return-void
.end method

.method private loadCustomProfiles()V
    .locals 8

    .line 192
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 193
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    if-nez v0, :cond_0

    return-void

    .line 195
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    const-string v1, "d4t_bodyguard_profiles_v1"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 197
    :cond_1
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 198
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_6

    .line 199
    aget-object v3, v0, v2

    .line 200
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 201
    :cond_2
    const/16 v4, 0x7c

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 202
    if-gtz v5, :cond_3

    goto :goto_1

    .line 203
    :cond_3
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 204
    if-gt v4, v6, :cond_4

    goto :goto_1

    .line 205
    :cond_4
    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 206
    invoke-virtual {v3, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 207
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 208
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 209
    invoke-static {v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->deserialize(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v3

    .line 210
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardProfile;

    invoke-direct {v7, v5, v6, v1, v3}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    iget v3, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 215
    :cond_6
    goto :goto_3

    .line 196
    :cond_7
    :goto_2
    return-void

    .line 214
    :catchall_0
    move-exception v0

    .line 216
    :goto_3
    return-void
.end method

.method private persist()V
    .locals 6

    .line 219
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_2

    .line 221
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 223
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardProfile;

    .line 224
    if-lez v1, :cond_1

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 225
    :cond_1
    iget-object v3, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x7c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->serializeCompact()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 227
    :cond_2
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->settings:Lf/a;

    iget-object v1, v1, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "d4t_bodyguard_profiles_v1"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    goto :goto_1

    .line 228
    :catchall_0
    move-exception v0

    .line 230
    :goto_1
    return-void

    .line 219
    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public delete(Ljava/lang/String;)Z
    .locals 3

    .line 181
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 182
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 183
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 184
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->persist()V

    .line 185
    const/4 p1, 0x1

    return p1

    .line 181
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 188
    :cond_1
    return v0
.end method

.method public duplicate(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardProfile;
    .locals 2

    .line 175
    invoke-virtual {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->findById(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardProfile;

    move-result-object p1

    .line 176
    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 177
    :cond_0
    iget-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Copy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/d4trainer/bodyguard/BodyguardProfile;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {p0, v0, p1}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->saveNew(Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardConfig;)Lcom/d4trainer/bodyguard/BodyguardProfile;

    move-result-object p1

    return-object p1
.end method

.method public findById(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardProfile;
    .locals 4

    .line 138
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 139
    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 140
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object v3, v3, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/bodyguard/BodyguardProfile;

    return-object p1

    .line 139
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 142
    :cond_2
    nop

    :goto_1
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 143
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardProfile;

    iget-object v2, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/bodyguard/BodyguardProfile;

    return-object p1

    .line 142
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 145
    :cond_4
    return-object v0
.end method

.method public getAllProfiles()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardProfile;",
            ">;"
        }
    .end annotation

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 132
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->builtInProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 133
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 134
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 161
    const/16 v0, 0x1c

    invoke-static {p2, v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeTextInput(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 162
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 163
    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 164
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardProfile;

    .line 165
    iget-object v3, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 166
    iput-object p2, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    .line 167
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->persist()V

    .line 168
    const/4 p1, 0x1

    return p1

    .line 163
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 171
    :cond_2
    return v1
.end method

.method public saveNew(Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardConfig;)Lcom/d4trainer/bodyguard/BodyguardProfile;
    .locals 5

    .line 149
    const/16 v0, 0x1c

    invoke-static {p1, v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->sanitizeTextInput(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    iget p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Profile "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 153
    :cond_0
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->nextCustomSeq:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0xffff

    and-long/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "custom_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardProfile;

    const/4 v2, 0x0

    invoke-virtual {p2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->copy()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object p2

    invoke-direct {v1, v0, p1, v2, p2}, Lcom/d4trainer/bodyguard/BodyguardProfile;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardConfig;)V

    .line 155
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->customProfiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    invoke-direct {p0}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->persist()V

    .line 157
    return-object v1
.end method
