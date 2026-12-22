.class public final Lcom/d4trainer/bodyguard/BodyguardEntry;
.super Ljava/lang/Object;
.source "BodyguardEntry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardEntry$State;
    }
.end annotation


# static fields
.field public static final OVR_ACCURACY:I = 0x400

.field public static final OVR_AMMO:I = 0x4

.field public static final OVR_ANTIRAGDOLL:I = 0x200

.field public static final OVR_ARMOR:I = 0x80

.field public static final OVR_ATTACH:I = 0x10

.field public static final OVR_BLIP:I = 0x80000

.field public static final OVR_COMBAT_ABILITY:I = 0x800

.field public static final OVR_COMBAT_MOVEMENT:I = 0x2000

.field public static final OVR_COMBAT_RANGE:I = 0x1000

.field public static final OVR_DRIVEBY:I = 0x40000

.field public static final OVR_FOLLOW_DIST:I = 0x10000

.field public static final OVR_FOLLOW_SPEED:I = 0x20000

.field public static final OVR_FORMATION:I = 0x8000

.field public static final OVR_HEALTH:I = 0x40

.field public static final OVR_INF_AMMO:I = 0x8

.field public static final OVR_INVINCIBLE:I = 0x100

.field public static final OVR_LABEL:I = 0x100000

.field public static final OVR_MODEL:I = 0x1

.field public static final OVR_OUTFIT:I = 0x200000

.field public static final OVR_SHOOT_RATE:I = 0x4000

.field public static final OVR_TINT:I = 0x20

.field public static final OVR_WEAPON:I = 0x2


# instance fields
.field public final armor:I

.field public final health:I

.field public final id:I

.field public final labelText:Ljava/lang/String;

.field public final maxHealth:I

.field public final modelName:Ljava/lang/String;

.field public final overrideMask:I

.field public final pedHandle:I

.field public final state:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

.field public final weaponName:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Lcom/d4trainer/bodyguard/BodyguardEntry$State;)V
    .locals 11

    .line 49
    const/4 v8, 0x0

    const-string v9, ""

    const-string v4, ""

    const/4 v5, 0x0

    const/16 v6, 0xfa

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v10, p4

    invoke-direct/range {v0 .. v10}, Lcom/d4trainer/bodyguard/BodyguardEntry;-><init>(IILjava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Lcom/d4trainer/bodyguard/BodyguardEntry$State;)V

    .line 50
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Lcom/d4trainer/bodyguard/BodyguardEntry$State;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    .line 56
    iput p2, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->pedHandle:I

    .line 57
    const-string p1, ""

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p1

    :goto_0
    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->modelName:Ljava/lang/String;

    .line 58
    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move-object p4, p1

    :goto_1
    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->weaponName:Ljava/lang/String;

    .line 59
    iput p5, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->health:I

    .line 60
    iput p6, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->maxHealth:I

    .line 61
    iput p7, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->armor:I

    .line 62
    iput p8, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->overrideMask:I

    .line 63
    if-eqz p9, :cond_2

    goto :goto_2

    :cond_2
    move-object p9, p1

    :goto_2
    iput-object p9, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->labelText:Ljava/lang/String;

    .line 64
    if-eqz p10, :cond_3

    goto :goto_3

    :cond_3
    sget-object p10, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->MISSING:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    :goto_3
    iput-object p10, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->state:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    .line 65
    return-void
.end method

.method public static parseState(Ljava/lang/String;)Lcom/d4trainer/bodyguard/BodyguardEntry$State;
    .locals 1

    .line 80
    const-string v0, "ALIVE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->ALIVE:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-object p0

    .line 83
    :cond_0
    const-string v0, "DEAD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 84
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->DEAD:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-object p0

    .line 86
    :cond_1
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->MISSING:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    return-object p0
.end method


# virtual methods
.method public getDisplayLabel()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->modelName:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findLabelForModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasAnyOverride()Z
    .locals 1

    .line 76
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->overrideMask:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasOverride(I)Z
    .locals 1

    .line 72
    iget v0, p0, Lcom/d4trainer/bodyguard/BodyguardEntry;->overrideMask:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
