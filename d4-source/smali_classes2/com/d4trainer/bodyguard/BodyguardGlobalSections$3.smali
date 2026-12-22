.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildCombatSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

.field final synthetic val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$host:Lc/v;

.field final synthetic val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardManager;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 25

    .line 246
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 247
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAccuracy()I

    move-result v9

    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$1;

    invoke-direct {v12, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 246
    const-string v5, "Accuracy"

    const/4 v6, 0x0

    const/16 v7, 0x64

    const/4 v8, 0x5

    const-string v10, "%"

    const/4 v11, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v12}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 259
    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v15, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    sget-object v18, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_ABILITIES:[Ljava/lang/String;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 260
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatAbility()I

    move-result v19

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;

    invoke-direct {v2, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 259
    const-string v17, "Combat Ability"

    const/16 v20, 0x0

    move-object/from16 v14, p1

    move-object/from16 v16, v1

    move-object/from16 v21, v2

    invoke-static/range {v13 .. v21}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 271
    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v15, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    sget-object v18, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_RANGES:[Ljava/lang/String;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 272
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatRange()I

    move-result v19

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$3;

    invoke-direct {v2, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 271
    const-string v17, "Combat Range"

    move-object/from16 v16, v1

    move-object/from16 v21, v2

    invoke-static/range {v13 .. v21}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 283
    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v15, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    sget-object v18, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_MOVEMENTS:[Ljava/lang/String;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 284
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatMovement()I

    move-result v19

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$4;

    invoke-direct {v2, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 283
    const-string v17, "Combat Movement"

    move-object/from16 v16, v1

    move-object/from16 v21, v2

    invoke-static/range {v13 .. v21}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 295
    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v15, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 296
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getShootRate()I

    move-result v21

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$5;

    invoke-direct {v2, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$5;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 295
    const-string v17, "Shoot Rate"

    const/16 v18, 0xa

    const/16 v19, 0x3e8

    const/16 v20, 0xa

    const-string v22, ""

    const/16 v23, 0x0

    move-object/from16 v16, v1

    move-object/from16 v24, v2

    invoke-static/range {v13 .. v24}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 308
    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$host:Lc/v;

    iget-object v15, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$ctx:Landroid/content/Context;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$theme:Lg/a;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 309
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isFightPolice()Z

    move-result v18

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$6;

    invoke-direct {v2, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3$6;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$3;)V

    .line 308
    const-string v17, "Fight Police"

    const/16 v19, 0x0

    move-object/from16 v16, v1

    move-object/from16 v20, v2

    invoke-static/range {v13 .. v20}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 319
    return-void
.end method
