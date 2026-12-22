.class final Lcom/d4trainer/bodyguard/BodyguardInspectorView;
.super Ljava/lang/Object;
.source "BodyguardInspectorView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method static buildAttachmentChips(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[ILjava/lang/Runnable;)V
    .locals 18

    .line 530
    move-object/from16 v4, p2

    sget-object v8, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ATTACHMENT_LABELS:[Ljava/lang/String;

    .line 531
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v4, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    .line 532
    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x2

    filled-new-array {v10, v11, v12}, [I

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x4

    filled-new-array {v1, v2}, [I

    move-result-object v1

    filled-new-array {v0, v1}, [[I

    move-result-object v13

    .line 533
    move v14, v10

    :goto_0
    if-ge v14, v12, :cond_3

    .line 534
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    aget-object v0, v13, v14

    .line 537
    move v1, v10

    :goto_1
    array-length v2, v0

    const/4 v3, -0x2

    if-ge v1, v2, :cond_2

    .line 538
    move v2, v3

    aget v3, v0, v1

    .line 539
    aget v5, p4, v10

    shl-int v6, v11, v3

    and-int/2addr v5, v6

    if-eqz v5, :cond_0

    move v5, v11

    goto :goto_2

    :cond_0
    move v5, v10

    .line 540
    :goto_2
    aget-object v6, v8, v3

    move-object/from16 v7, p3

    invoke-static {v4, v7, v6, v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeChipBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 541
    move-object v5, v0

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;

    move v12, v1

    move-object/from16 v17, v8

    move/from16 v16, v11

    move-object/from16 v1, p0

    move v8, v2

    move-object v11, v5

    move-object v5, v7

    move-object/from16 v2, p4

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$31;-><init>(Lc/v;[IILandroid/content/Context;Lg/a;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 552
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v10, v8, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 553
    array-length v1, v11

    add-int/lit8 v1, v1, -0x1

    if-ge v12, v1, :cond_1

    iput v9, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 554
    :cond_1
    invoke-virtual {v15, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    add-int/lit8 v1, v12, 0x1

    move-object v0, v11

    move/from16 v11, v16

    move-object/from16 v8, v17

    const/4 v12, 0x2

    goto :goto_1

    .line 556
    :cond_2
    move-object/from16 v17, v8

    move/from16 v16, v11

    move v8, v3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 557
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v4, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 558
    move-object/from16 v1, p1

    invoke-virtual {v1, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v8, v17

    const/4 v12, 0x2

    goto :goto_0

    .line 560
    :cond_3
    return-void
.end method

.method private static getOrDefault(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 567
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 568
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    move-object p2, p0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const-string p2, ""

    :goto_0
    return-object p2
.end method

.method private static hasBit(II)Z
    .locals 0

    .line 563
    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static parseBool(Ljava/lang/String;Z)Z
    .locals 1

    .line 587
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 588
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

    .line 589
    :cond_1
    return p1

    .line 588
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0

    .line 587
    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static parseFloat(Ljava/lang/String;F)F
    .locals 1

    .line 577
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 578
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return p1

    .line 577
    :cond_1
    :goto_0
    return p1
.end method

.method private static parseHex(Ljava/lang/String;I)I
    .locals 1

    .line 582
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 583
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    long-to-int p0, p0

    return p0

    :catch_0
    move-exception p0

    return p1

    .line 582
    :cond_1
    :goto_0
    return p1
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 1

    .line 572
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 573
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return p1

    .line 572
    :cond_1
    :goto_0
    return p1
.end method

.method static render(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardEntry;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V
    .locals 44

    .line 38
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v2, p3

    move-object/from16 v12, p4

    move-object/from16 v1, p5

    move-object/from16 v3, p6

    invoke-virtual {v12}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 39
    const/16 v13, 0x8

    if-nez v1, :cond_0

    .line 40
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 41
    return-void

    .line 43
    :cond_0
    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 45
    iget v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    .line 46
    invoke-virtual {v2, v4}, Lcom/d4trainer/bodyguard/BodyguardManager;->inspectSlot(I)Ljava/util/Map;

    move-result-object v5

    .line 47
    const-string v8, "mask"

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iget v9, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->overrideMask:I

    invoke-static {v8, v9}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseHex(Ljava/lang/String;I)I

    move-result v15

    .line 48
    invoke-static {v15}, Ljava/lang/Integer;->bitCount(I)I

    move-result v8

    .line 50
    const-string v9, "model"

    iget-object v10, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->modelName:Ljava/lang/String;

    invoke-static {v5, v9, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->getOrDefault(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 51
    const-string v10, "wpn"

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->weaponName:Ljava/lang/String;

    invoke-static {v5, v10, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->getOrDefault(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 52
    const-string v1, "ammo"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAmmo()I

    move-result v11

    invoke-static {v1, v11}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v11

    .line 53
    const-string v1, "infAmmo"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isInfiniteAmmo()Z

    move-result v13

    invoke-static {v1, v13}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v13

    .line 54
    const-string v1, "attach"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v16

    move/from16 v17, v14

    invoke-virtual/range {v16 .. v16}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAttachMask()I

    move-result v14

    invoke-static {v1, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v14

    .line 55
    const-string v1, "tint"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v16

    move-object/from16 p5, v10

    invoke-virtual/range {v16 .. v16}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getWeaponTint()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v16

    .line 56
    const-string v1, "hp"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getHealth()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v18

    .line 57
    const-string v1, "armor"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getArmor()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v19

    .line 58
    const-string v1, "invinc"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isInvincible()Z

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v20

    .line 59
    const-string v1, "noRag"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAntiRagdoll()Z

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v21

    .line 60
    const-string v1, "acc"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAccuracy()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v22

    .line 61
    const-string v1, "cAbil"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatAbility()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v23

    .line 62
    const-string v1, "cRng"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatRange()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v24

    .line 63
    const-string v1, "cMov"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCombatMovement()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v25

    .line 64
    const-string v1, "sRate"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getShootRate()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v26

    .line 65
    const-string v1, "form"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFormation()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v27

    .line 66
    const-string v1, "fDist"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFollowDistance()F

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v28

    .line 67
    const-string v1, "fSpd"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFollowSpeed()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v29

    .line 68
    const-string v1, "driveby"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAllowDriveby()Z

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v30

    .line 69
    const-string v1, "blip"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isBlipEnabled()Z

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v10, 0x1

    move/from16 v31, v13

    new-array v13, v10, [Z

    aput-boolean v1, v13, v17

    .line 70
    const-string v1, "blipCol"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getBlipColor()I

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseInt(Ljava/lang/String;I)I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v32

    .line 71
    const-string v1, "lbl"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isLabelEnabled()Z

    move-result v10

    invoke-static {v1, v10}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v1

    move-object/from16 v34, v13

    const/4 v10, 0x1

    new-array v13, v10, [Z

    aput-boolean v1, v13, v17

    .line 72
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getLabelText()Ljava/lang/String;

    move-result-object v1

    const-string v10, "lblTxt"

    invoke-static {v5, v10, v1}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->getOrDefault(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 73
    const-string v1, "randOut"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isRandomOutfit()Z

    move-result v5

    invoke-static {v1, v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->parseBool(Ljava/lang/String;Z)Z

    move-result v35

    .line 75
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 78
    invoke-virtual {v7}, Lg/a;->i()Z

    move-result v36

    if-eqz v36, :cond_1

    const v36, -0x191410

    goto :goto_0

    :cond_1
    const v36, -0xe1dccc

    :goto_0
    move-object/from16 v37, v10

    move/from16 v10, v36

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 79
    iget v10, v7, Lg/a;->w:I

    move/from16 v36, v10

    const/16 v38, 0x2

    add-int/lit8 v10, v36, -0x2

    move/from16 v36, v11

    const/4 v11, 0x6

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v10, v10

    invoke-static {v6, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 80
    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-static {v6, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    iget v11, v7, Lg/a;->n:I

    invoke-virtual {v5, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 81
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 82
    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v6, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    .line 83
    invoke-virtual {v1, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 86
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    move/from16 v10, v17

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 90
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-static {v9}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findLabelForModel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v39, v13

    const-string v13, "INSPECT #"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u2022 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget v10, v7, Lg/a;->n:I

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 97
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v40, v14

    const/4 v14, 0x0

    invoke-direct {v10, v14, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 100
    if-lez v8, :cond_2

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " OVR"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    :cond_2
    const-string v11, "GLOBAL"

    :goto_1
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    const-wide/high16 v13, 0x4012000000000000L    # 4.5

    const/4 v11, -0x1

    if-lez v8, :cond_3

    iget v12, v7, Lg/a;->n:I

    invoke-static {v11, v12, v13, v14}, La/i;->L(IID)I

    move-result v12

    goto :goto_2

    :cond_3
    iget v12, v7, Lg/a;->v:I

    :goto_2
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 103
    sget-object v12, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 104
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    .line 105
    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v6, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    .line 106
    invoke-virtual {v10, v13, v14, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 107
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 108
    if-lez v8, :cond_4

    iget v8, v7, Lg/a;->n:I

    goto :goto_3

    :cond_4
    invoke-virtual {v7}, Lg/a;->i()Z

    move-result v8

    if-eqz v8, :cond_5

    const v8, -0x282422

    goto :goto_3

    :cond_5
    const v8, -0xcfccc5

    :goto_3
    invoke-virtual {v13, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 109
    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v13, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 110
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 111
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v8, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 115
    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v6, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    .line 122
    iget v8, v7, Lg/a;->o:I

    iget v10, v7, Lg/a;->o:I

    .line 123
    move/from16 v41, v13

    const-wide/high16 v12, 0x4012000000000000L    # 4.5

    invoke-static {v11, v10, v12, v13}, La/i;->L(IID)I

    move-result v10

    .line 122
    const-string v12, "HEAL"

    invoke-static {v6, v7, v12, v8, v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 124
    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardInspectorView$1;

    invoke-direct {v10, v0, v3, v2, v4}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$1;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v12, 0x3f666666    # 0.9f

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v10, v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 135
    move/from16 v12, v41

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 136
    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    invoke-virtual {v7}, Lg/a;->i()Z

    move-result v8

    if-eqz v8, :cond_6

    const v8, -0x222018

    goto :goto_4

    :cond_6
    const v8, -0xd4d0c8

    .line 139
    :goto_4
    const-string v10, "REVERT GLOBAL"

    iget v13, v7, Lg/a;->i:I

    invoke-static {v6, v7, v10, v8, v13}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 141
    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;

    invoke-direct {v10, v0, v3, v2, v4}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$2;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v13, 0x3faccccd    # 1.35f

    const/4 v11, 0x0

    const/4 v14, -0x2

    invoke-direct {v10, v11, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 152
    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 153
    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const-string v8, "DISMISS"

    const v10, -0x23d9da

    const/4 v11, -0x1

    invoke-static {v6, v7, v8, v10, v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 157
    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardInspectorView$3;

    invoke-direct {v10, v0, v3, v2, v4}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$3;-><init>(Lc/v;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v11, 0x3f733333    # 0.95f

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v10, v14, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 170
    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v6, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 171
    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getPresets()Ljava/util/List;

    move-result-object v2

    .line 175
    invoke-static {v9}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findPresetIndex(Ljava/lang/String;)I

    move-result v5

    .line 176
    if-gez v5, :cond_7

    const/4 v8, 0x0

    goto :goto_5

    :cond_7
    move v8, v5

    .line 177
    :goto_5
    nop

    .line 178
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getPresetLabels()[Ljava/lang/String;

    move-result-object v10

    .line 179
    const/4 v5, 0x1

    invoke-static {v15, v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v11

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;

    move-object/from16 v5, p0

    move-object v14, v1

    move-object v1, v3

    move-object/from16 v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Ljava/util/List;Lcom/d4trainer/bodyguard/BodyguardManager;ILc/v;)V

    .line 177
    move/from16 v33, v4

    const-string v4, "Model Preset"

    move-object v2, v6

    move-object v3, v7

    move v6, v8

    move-object v5, v10

    move v7, v11

    move-object v1, v14

    move-object/from16 v10, p6

    move-object v8, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 191
    move-object v6, v2

    move-object v7, v3

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 192
    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    const-string v1, "Custom ped model / hash..."

    invoke-static {v6, v7, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 194
    invoke-virtual {v2, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 195
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$5;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    invoke-interface {v10, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->registerInput(Landroid/widget/EditText;)V

    .line 202
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v11, 0x0

    invoke-direct {v1, v11, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget v1, v7, Lg/a;->n:I

    iget v3, v7, Lg/a;->n:I

    .line 205
    const-wide/high16 v4, 0x4012000000000000L    # 4.5

    const/4 v11, -0x1

    invoke-static {v11, v3, v4, v5}, La/i;->L(IID)I

    move-result v3

    .line 204
    const-string v4, "SWAP"

    invoke-static {v6, v7, v4, v1, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 206
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;

    move-object/from16 v1, p0

    move-object/from16 v4, p3

    move-object v3, v10

    move/from16 v5, v33

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$6;-><init>(Lc/v;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;I)V

    move-object v2, v0

    move-object v0, v3

    move-object v10, v4

    move v1, v5

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 223
    iput v12, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 224
    invoke-virtual {v8, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 226
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v6, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 227
    invoke-virtual {v14, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    const-string v2, "Model swap respawns this slot in-place while preserving overrides."

    invoke-static {v14, v6, v7, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 233
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getWeapons()Ljava/util/List;

    move-result-object v2

    .line 234
    nop

    .line 235
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getWeaponLabels()[Ljava/lang/String;

    move-result-object v5

    invoke-static/range {p5 .. p5}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findWeaponIndex(Ljava/lang/String;)I

    move-result v3

    .line 236
    move/from16 v4, v38

    invoke-static {v15, v4}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v4

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$7;

    invoke-direct {v8, v0, v10, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$7;-><init>(Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;Lcom/d4trainer/bodyguard/BodyguardManager;ILjava/util/List;)V

    .line 234
    move v7, v4

    const-string v4, "Weapon"

    move v9, v1

    move-object v2, v6

    move-object v1, v14

    move-object v14, v0

    move v6, v3

    move-object/from16 v0, p0

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 246
    nop

    .line 247
    const/4 v0, 0x4

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v0

    move/from16 v41, v11

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$8;

    invoke-direct {v11, v10, v9, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$8;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 246
    const/4 v5, 0x0

    const/16 v6, 0x270f

    const/16 v7, 0x64

    const-string v4, "Ammo"

    move v3, v9

    const-string v9, ""

    move-object/from16 v2, p1

    move-object v13, v10

    move/from16 v41, v12

    move/from16 v8, v36

    move-object/from16 v42, v37

    move v10, v0

    move v12, v3

    move-object/from16 v0, p0

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 258
    nop

    .line 259
    const/16 v0, 0x8

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$9;

    invoke-direct {v7, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$9;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 258
    const-string v4, "Infinite Ammo"

    move-object/from16 v0, p0

    move/from16 v5, v31

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 269
    nop

    .line 270
    const/16 v0, 0x10

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v0

    .line 269
    const-string v4, "Attachments"

    invoke-static {v2, v3, v4, v0}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 271
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v9, -0x1

    invoke-direct {v4, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 272
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 273
    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;

    move-object/from16 v4, v40

    invoke-direct {v5, v13, v12, v4, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$10;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;I[ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->buildAttachmentChips(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[ILjava/lang/Runnable;)V

    .line 283
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPON_TINTS:[Ljava/lang/String;

    .line 285
    const/16 v0, 0x20

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$11;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$11;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 283
    const-string v4, "Weapon Tint"

    move-object/from16 v0, p0

    move/from16 v6, v16

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 295
    nop

    .line 296
    const/16 v0, 0x40

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v10

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$12;

    invoke-direct {v11, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$12;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 295
    const/16 v5, 0x64

    const/16 v6, 0x7d0

    const/16 v7, 0x32

    const-string v4, "Health"

    move/from16 v43, v9

    const-string v9, " HP"

    move-object/from16 v0, p0

    move/from16 v8, v18

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 307
    nop

    .line 308
    const/16 v0, 0x80

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v10

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$13;

    invoke-direct {v11, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$13;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 307
    const/4 v5, 0x0

    const/16 v6, 0x64

    const/16 v7, 0xa

    const-string v4, "Armor"

    const-string v9, ""

    move-object/from16 v0, p0

    move/from16 v8, v19

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 319
    nop

    .line 320
    const/16 v0, 0x100

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$14;

    invoke-direct {v7, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$14;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 319
    const-string v4, "Invincible"

    move-object/from16 v0, p0

    move/from16 v5, v20

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 329
    nop

    .line 330
    const/16 v0, 0x200

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$15;

    invoke-direct {v7, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$15;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 329
    const-string v4, "Anti-Ragdoll"

    move-object/from16 v0, p0

    move/from16 v5, v21

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 340
    nop

    .line 341
    const/16 v0, 0x400

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v10

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$16;

    invoke-direct {v11, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$16;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 340
    const/4 v5, 0x0

    const/16 v6, 0x64

    const/4 v7, 0x5

    const-string v4, "Accuracy"

    const-string v9, "%"

    move-object/from16 v0, p0

    move/from16 v8, v22

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 352
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_ABILITIES:[Ljava/lang/String;

    .line 354
    const/16 v0, 0x800

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$17;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$17;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 352
    const-string v4, "Combat Ability"

    move-object/from16 v0, p0

    move/from16 v6, v23

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 363
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_RANGES:[Ljava/lang/String;

    .line 365
    const/16 v0, 0x1000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$18;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$18;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 363
    const-string v4, "Combat Range"

    move-object/from16 v0, p0

    move/from16 v6, v24

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 374
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->COMBAT_MOVEMENTS:[Ljava/lang/String;

    .line 376
    const/16 v0, 0x2000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$19;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$19;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 374
    const-string v4, "Combat Movement"

    move-object/from16 v0, p0

    move/from16 v6, v25

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 385
    nop

    .line 386
    const/16 v0, 0x4000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v10

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$20;

    invoke-direct {v11, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$20;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 385
    const/16 v5, 0xa

    const/16 v6, 0x3e8

    const/16 v7, 0xa

    const-string v4, "Shoot Rate"

    const-string v9, ""

    move-object/from16 v0, p0

    move/from16 v8, v26

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 398
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FORMATIONS:[Ljava/lang/String;

    .line 400
    const v0, 0x8000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$21;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$21;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 398
    const-string v4, "Formation"

    move-object/from16 v0, p0

    move/from16 v6, v27

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 409
    nop

    .line 410
    const/high16 v0, 0x10000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v10

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;

    invoke-direct {v11, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$22;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 409
    const/4 v5, 0x2

    const/16 v6, 0xf

    const/4 v7, 0x1

    const-string v4, "Follow Distance"

    const-string v9, " m"

    move-object/from16 v0, p0

    move/from16 v8, v28

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 421
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FOLLOW_SPEEDS:[Ljava/lang/String;

    .line 423
    const/high16 v0, 0x20000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v7

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardInspectorView$23;

    invoke-direct {v8, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$23;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 421
    const-string v4, "Follow Speed"

    move-object/from16 v0, p0

    move/from16 v6, v29

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 432
    nop

    .line 433
    const/high16 v0, 0x40000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$24;

    invoke-direct {v7, v13, v12, v14}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$24;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 432
    const-string v4, "Allow Drive-By"

    move-object/from16 v0, p0

    move/from16 v5, v30

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 443
    move-object v6, v1

    const/16 v17, 0x0

    aget-boolean v7, v34, v17

    .line 444
    const/high16 v0, 0x80000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v8

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$25;

    move v3, v12

    move-object v2, v13

    move-object v5, v14

    move-object/from16 v4, v32

    move-object/from16 v1, v34

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$25;-><init>([ZLcom/d4trainer/bodyguard/BodyguardManager;I[ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 443
    move v9, v3

    move-object v10, v4

    const-string v4, "Map Blip"

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v1, v6

    move v5, v7

    move v6, v8

    move-object v7, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 454
    move-object v14, v1

    sget-object v6, Lcom/d4trainer/bodyguard/BodyguardCatalog;->BLIP_COLORS:[Ljava/lang/String;

    move-object v7, v6

    aget v6, v10, v17

    .line 456
    const/high16 v0, 0x80000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v8

    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;

    move-object/from16 v2, p3

    move-object/from16 v5, p6

    move v3, v9

    move-object v1, v10

    move-object/from16 v4, v34

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$26;-><init>([ILcom/d4trainer/bodyguard/BodyguardManager;I[ZLcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 454
    move-object v10, v2

    move v12, v3

    move-object v9, v5

    const-string v4, "Blip Color"

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v5, v7

    move v7, v8

    move-object v1, v14

    move-object v8, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 466
    aget-boolean v5, v39, v17

    .line 467
    const/high16 v0, 0x100000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;

    move-object/from16 v8, v39

    invoke-direct {v7, v8, v10, v12, v9}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$27;-><init>([ZLcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 466
    const-string v4, "Overhead Label"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 477
    move-object v7, v2

    move-object v11, v3

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 478
    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 479
    const-string v1, "Custom overhead label..."

    invoke-static {v7, v11, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 480
    move-object/from16 v1, v42

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 481
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardInspectorView$28;

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$28;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    invoke-interface {v9, v2}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;->registerInput(Landroid/widget/EditText;)V

    .line 488
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-direct {v1, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    iget v1, v11, Lg/a;->n:I

    iget v3, v11, Lg/a;->n:I

    .line 491
    const-wide/high16 v4, 0x4012000000000000L    # 4.5

    const/4 v6, -0x1

    invoke-static {v6, v3, v4, v5}, La/i;->L(IID)I

    move-result v3

    .line 490
    const-string v4, "SET"

    invoke-static {v7, v11, v4, v1, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 492
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;

    move-object v4, v8

    move-object v3, v9

    move-object v5, v10

    move-object v8, v1

    move v9, v6

    move v6, v12

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$29;-><init>(Lc/v;Landroid/widget/EditText;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;[ZLcom/d4trainer/bodyguard/BodyguardManager;I)V

    move-object v2, v5

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 506
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 507
    move/from16 v1, v41

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 508
    invoke-virtual {v13, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 510
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 511
    invoke-virtual {v14, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    nop

    .line 514
    const/high16 v0, 0x200000

    invoke-static {v15, v0}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->hasBit(II)Z

    move-result v6

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardInspectorView$30;

    invoke-direct {v7, v2, v12, v3}, Lcom/d4trainer/bodyguard/BodyguardInspectorView$30;-><init>(Lcom/d4trainer/bodyguard/BodyguardManager;ILcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 513
    const-string v4, "Random Outfit"

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v3, v11

    move-object v1, v14

    move/from16 v5, v35

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 523
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 524
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 525
    move-object/from16 v12, p4

    invoke-virtual {v12, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    return-void
.end method
