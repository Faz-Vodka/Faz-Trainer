.class final Lcom/d4trainer/bodyguard/BodyguardGlobalSections;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;
    }
.end annotation


# static fields
.field private static final expAppearance:[Z

.field private static final expAutoRespawn:[Z

.field private static final expCombat:[Z

.field private static final expFormation:[Z

.field private static final expPhysical:[Z

.field private static final expProfiles:[Z

.field private static final expRelations:[Z

.field private static final expVehicles:[Z

.field private static final expWeapons:[Z

.field private static renamingProfileId:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetrenamingProfileId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->renamingProfileId:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputrenamingProfileId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->renamingProfileId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smpopulateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->populateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 31
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expWeapons:[Z

    .line 32
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expPhysical:[Z

    .line 33
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expCombat:[Z

    .line 34
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expRelations:[Z

    .line 35
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expFormation:[Z

    .line 36
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expVehicles:[Z

    .line 37
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expAppearance:[Z

    .line 38
    new-array v1, v0, [Z

    aput-boolean v2, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expAutoRespawn:[Z

    .line 39
    new-array v0, v0, [Z

    aput-boolean v2, v0, v2

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expProfiles:[Z

    .line 41
    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->renamingProfileId:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method private static addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 60
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 61
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 62
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    return-void
.end method

.method static buildAll(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 0

    .line 48
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildWeaponsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 49
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildPhysicalSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 50
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildCombatSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 51
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildRelationshipsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 52
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildFormationSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 53
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildVehiclesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 54
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildAppearanceSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 55
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildAutoRespawnSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 56
    invoke-static/range {p0 .. p5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildProfilesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 57
    return-void
.end method

.method private static buildAppearanceSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 526
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 527
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expAppearance:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "APPEARANCE"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 620
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 621
    return-void
.end method

.method private static buildAutoRespawnSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 630
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 631
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expAutoRespawn:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "AUTO-RESPAWN & RECOVERY"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 675
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 676
    return-void
.end method

.method private static buildCombatSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 240
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 241
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expCombat:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move-object/from16 v6, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    const-string v8, "COMBAT"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 322
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 323
    return-void
.end method

.method private static buildFormationSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 388
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 389
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expFormation:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "FORMATION & FOLLOW"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 458
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 459
    return-void
.end method

.method private static buildPhysicalSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 172
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 173
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expPhysical:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$2;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move-object/from16 v6, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$2;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    const-string v8, "PHYSICAL"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 230
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 231
    return-void
.end method

.method private static buildProfilesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 12

    .line 685
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getProfileStore()Lcom/d4trainer/bodyguard/BodyguardProfileStore;

    move-result-object v5

    .line 686
    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expProfiles:[Z

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;

    move-object v3, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    move-object/from16 v4, p5

    move-object v0, v11

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$9;-><init>(Landroid/content/Context;Lg/a;Lc/v;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v9, "PROFILES"

    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    invoke-static/range {v6 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 735
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    move-object/from16 p2, p4

    invoke-static {p1, p2, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 736
    return-void
.end method

.method private static buildRelationshipsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 332
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 333
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expRelations:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;

    move-object v3, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;-><init>(Landroid/content/Context;Lg/a;Lc/v;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "RELATIONSHIPS"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 378
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 379
    return-void
.end method

.method private static buildVehiclesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 468
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 469
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expVehicles:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "VEHICLES"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 516
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 517
    return-void
.end method

.method private static buildWeaponsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 11

    .line 72
    invoke-virtual {p3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v4

    .line 73
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->expWeapons:[Z

    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object/from16 v5, p5

    move-object v0, v10

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    const-string v8, "WEAPONS"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v5 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 162
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-static {p1, p4, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->addCardSpacing(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    .line 163
    return-void
.end method

.method private static populateProfileRows(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 21

    .line 744
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-virtual/range {p5 .. p5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 745
    invoke-virtual/range {p4 .. p4}, Lcom/d4trainer/bodyguard/BodyguardProfileStore;->getAllProfiles()Ljava/util/List;

    move-result-object v10

    .line 746
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v5, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    .line 747
    invoke-virtual {v6}, Lg/a;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x222018

    goto :goto_0

    :cond_0
    const v0, -0xd4d0c8

    :goto_0
    move v12, v0

    .line 749
    const/4 v13, 0x0

    move v14, v13

    :goto_1
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge v14, v0, :cond_d

    .line 750
    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/d4trainer/bodyguard/BodyguardProfile;

    .line 751
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 752
    const/4 v0, 0x1

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 753
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 754
    invoke-virtual {v6}, Lg/a;->i()Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, -0x1d1710

    goto :goto_2

    :cond_1
    const v3, -0xdcd4c5

    :goto_2
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 755
    iget v3, v6, Lg/a;->w:I

    add-int/lit8 v3, v3, -0x3

    const/4 v4, 0x4

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v5, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 756
    iget-object v3, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->id:Ljava/lang/String;

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->renamingProfileId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    .line 757
    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v16, :cond_2

    const v4, 0x3fe66666    # 1.8f

    goto :goto_3

    :cond_2
    move v4, v3

    :goto_3
    invoke-static {v5, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    if-eqz v16, :cond_3

    iget v7, v6, Lg/a;->n:I

    goto :goto_4

    :cond_3
    iget v7, v6, Lg/a;->q:I

    :goto_4
    invoke-virtual {v1, v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 758
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 759
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v5, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 760
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v5, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    .line 761
    invoke-virtual {v15, v1, v7, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 764
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 765
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 766
    const/16 v7, 0x10

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 768
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 769
    iget-object v8, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 770
    iget v8, v6, Lg/a;->i:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 771
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 772
    sget-object v8, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 775
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v13, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 778
    iget-boolean v8, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->builtIn:Z

    if-eqz v8, :cond_4

    const-string v8, "PRESET"

    goto :goto_5

    :cond_4
    const-string v8, "CUSTOM"

    :goto_5
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 779
    iget-boolean v8, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->builtIn:Z

    if-eqz v8, :cond_5

    iget v8, v6, Lg/a;->n:I

    goto :goto_6

    :cond_5
    iget v8, v6, Lg/a;->v:I

    :goto_6
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 780
    const/high16 v8, 0x41180000    # 9.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 781
    sget-object v8, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 782
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 784
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 787
    iget-object v1, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->config:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 788
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 789
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result v3

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveDisplayLabel()Ljava/lang/String;

    move-result-object v13

    .line 790
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isRandomWeapon()Z

    move-result v18

    if-eqz v18, :cond_6

    const-string v18, "Random Wpn"

    goto :goto_7

    :cond_6
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getWeaponId()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findWeaponLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    :goto_7
    move-object/from16 v4, v18

    .line 791
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getHealth()I

    move-result v1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "x "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u2022 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " HP"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 789
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 792
    iget v1, v6, Lg/a;->v:I

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 793
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 796
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 797
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v5, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 798
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v5, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 799
    invoke-virtual {v15, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 803
    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 805
    iget v0, v6, Lg/a;->n:I

    iget v1, v6, Lg/a;->n:I

    .line 806
    const-wide/high16 v3, 0x4012000000000000L    # 4.5

    const/4 v7, -0x1

    invoke-static {v7, v1, v3, v4}, La/i;->L(IID)I

    move-result v1

    .line 805
    const-string v8, "LOAD"

    invoke-static {v5, v6, v8, v0, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 807
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;

    move-object/from16 v8, p0

    move-object/from16 v3, p7

    move v4, v7

    move-object/from16 v7, p3

    invoke-direct {v1, v8, v3, v7, v2}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$10;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardProfile;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 818
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v17, v2

    const/4 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 819
    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 820
    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 822
    const-string v0, "DUP"

    iget v1, v6, Lg/a;->i:I

    invoke-static {v5, v6, v0, v12, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 824
    move-object v1, v0

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$11;

    move-object v2, v3

    move-object/from16 v20, v10

    move/from16 v19, v12

    move-object/from16 v18, v15

    move-object/from16 v4, v17

    move-object/from16 v3, p4

    move-object v10, v1

    move-object v1, v8

    move v12, v9

    move/from16 v17, v14

    const-wide/high16 v14, 0x4012000000000000L    # 4.5

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$11;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Lcom/d4trainer/bodyguard/BodyguardProfile;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    move-object v2, v4

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 837
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3f59999a    # 0.85f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 838
    iget-boolean v1, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->builtIn:Z

    if-nez v1, :cond_7

    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 839
    :cond_7
    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    iget-boolean v0, v2, Lcom/d4trainer/bodyguard/BodyguardProfile;->builtIn:Z

    if-nez v0, :cond_b

    .line 842
    nop

    .line 843
    if-eqz v16, :cond_8

    const-string v0, "APPLY"

    goto :goto_8

    :cond_8
    const-string v0, "REN"

    .line 844
    :goto_8
    if-eqz v16, :cond_9

    iget v1, v6, Lg/a;->o:I

    goto :goto_9

    :cond_9
    move/from16 v1, v19

    .line 845
    :goto_9
    if-eqz v16, :cond_a

    iget v3, v6, Lg/a;->o:I

    const/4 v4, -0x1

    invoke-static {v4, v3, v14, v15}, La/i;->L(IID)I

    move-result v3

    goto :goto_a

    :cond_a
    iget v3, v6, Lg/a;->i:I

    .line 842
    :goto_a
    invoke-static {v5, v6, v0, v1, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 846
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$12;

    move-object/from16 v1, p0

    move-object/from16 v8, p3

    move-object/from16 v4, p4

    move-object/from16 v9, p5

    move-object v3, v2

    move-object v7, v6

    move-object/from16 v2, p6

    move-object v6, v5

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v9}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$12;-><init>(Lc/v;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardProfile;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;)V

    move-object v2, v3

    move-object v5, v6

    move-object v6, v7

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 867
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3f666666    # 0.9f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 868
    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 869
    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    const-string v0, "DEL"

    const v1, -0x23d9da

    const/4 v4, -0x1

    invoke-static {v5, v6, v0, v1, v4}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 873
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;

    move-object/from16 v1, p0

    move-object/from16 v7, p3

    move-object/from16 v4, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v3, p7

    invoke-direct/range {v0 .. v9}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$13;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardProfile;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardProfileStore;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 885
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3f4ccccd    # 0.8f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    .line 841
    :cond_b
    const/4 v3, 0x0

    .line 888
    :goto_b
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v1, v18

    invoke-virtual {v1, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 890
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 891
    if-lez v17, :cond_c

    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 892
    :cond_c
    move-object/from16 v8, p5

    invoke-virtual {v8, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 749
    add-int/lit8 v14, v17, 0x1

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move v13, v3

    move/from16 v12, v19

    move-object/from16 v10, v20

    goto/16 :goto_1

    .line 894
    :cond_d
    return-void
.end method
